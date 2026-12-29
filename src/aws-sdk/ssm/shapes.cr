require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SSM
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The requester doesn't have permissions to perform the requested
  # operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AccessRequestStatus, AccessRequestStatus,
    {Approved, "Approved", ""},
    {Rejected, "Rejected", ""},
    {Revoked, "Revoked", ""},
    {Expired, "Expired", ""},
    {Pending, "Pending", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::AccessType, AccessType,
    {Standard, "Standard", ""},
    {Justintime, "JustInTime", ""},
  )

  # Information includes the Amazon Web Services account ID where the
  # current document is shared and the version shared with that account.
  class AccountSharingInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID where the current document is
    # shared.
    member account_id : ::String, "AccountId"

    # The version of the current document shared with the account.
    member shared_document_version : ::String, "SharedDocumentVersion"

    define_shape_methods
  end

  # An activation registers one or more on-premises servers or virtual
  # machines (VMs) with Amazon Web Services so that you can configure those
  # servers or VMs using Run Command. A server or VM that has been
  # registered with Amazon Web Services Systems Manager is called a managed
  # node.
  class Activation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID created by Systems Manager when you submitted the activation.
    member activation_id : ::String, "ActivationId"

    # A user defined description of the activation.
    member description : ::String, "Description"

    # A name for the managed node when it is created.
    member default_instance_name : ::String, "DefaultInstanceName"

    # The Identity and Access Management (IAM) role to assign to the managed
    # node.
    member iam_role : ::String, "IamRole"

    # The maximum number of managed nodes that can be registered using this
    # activation.
    member registration_limit : ::Int32, "RegistrationLimit"

    # The number of managed nodes already registered with this activation.
    member registrations_count : ::Int32, "RegistrationsCount"

    # The date when this activation can no longer be used to register
    # managed nodes.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    # Whether or not the activation is expired.
    member expired : ::Bool, "Expired", default: false

    # The date the activation was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # Tags assigned to the activation.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    define_shape_methods
  end

  class AddTagsToResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of resource you are tagging.
    #
    # **Note:**
    #
    # The `ManagedInstance` type for this API operation is for on-premises
    # managed nodes. You must specify the name of the managed node in the
    # following format: `mi-ID_number`. For example, `mi-1a2b3c4d5e6f`.
    member resource_type : (AWS::SSM::ResourceTypeForTagging | ::String), "ResourceType", converter: AWS::SSM::Converters::ResourceTypeForTagging, required: true

    # **Required.**
    # The resource ID you want to tag.
    #
    # Use the ID of the resource. Here are some examples:
    #
    # `MaintenanceWindow`: `mw-012345abcde`
    #
    # `PatchBaseline`: `pb-012345abcde`
    #
    # `Automation`: `example-c160-4567-8519-012345abcde`
    #
    # `OpsMetadata` object: `ResourceID` for tagging is created from the
    # Amazon Resource Name (ARN) for the object. Specifically, `ResourceID`
    # is created from the strings that come after the word `opsmetadata` in
    # the ARN. For example, an OpsMetadata object with an ARN of
    # `arn:aws:ssm:us-east-2:1234567890:opsmetadata/aws/ssm/MyGroup/appmanager`
    # has a `ResourceID` of either `aws/ssm/MyGroup/appmanager` or
    # `/aws/ssm/MyGroup/appmanager`.
    #
    # For the `Document` and `Parameter` values, use the name of the
    # resource. If you're tagging a shared document, you must use the full
    # ARN of the document.
    #
    # `ManagedInstance`: `mi-012345abcde`
    #
    # **Note:**
    #
    # The `ManagedInstance` type for this API operation is only for
    # on-premises managed nodes. You must specify the name of the managed
    # node in the following format: `mi-ID_number`. For example,
    # `mi-1a2b3c4d5e6f`.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # One or more tags. The value parameter is required.
    #
    # **Important:**
    #
    # Don't enter personally identifiable information in this field.
    member tags : ::Array(AWS::SSM::Tag), "Tags", required: true

    define_shape_methods
  end

  class AddTagsToResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A CloudWatch alarm you apply to an automation or command.
  class Alarm
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your CloudWatch alarm.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # The details for the CloudWatch alarm you want to apply to an automation
  # or command.
  class AlarmConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the CloudWatch alarm specified in the configuration.
    member alarms : ::Array(AWS::SSM::Alarm), "Alarms", required: true

    # When this value is *true*, your automation or command continues to run
    # in cases where we can’t retrieve alarm status information from
    # CloudWatch. In cases where we successfully retrieve an alarm status of
    # OK or INSUFFICIENT_DATA, the automation or command continues to run,
    # regardless of this value. Default is *false*.
    member ignore_poll_alarm_failure : ::Bool, "IgnorePollAlarmFailure", default: false

    define_shape_methods
  end

  # The details about the state of your CloudWatch alarm.
  class AlarmStateInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your CloudWatch alarm.
    member name : ::String, "Name", required: true

    # **Required.**
    # The state of your CloudWatch alarm.
    member state : (AWS::SSM::ExternalAlarmState | ::String), "State", converter: AWS::SSM::Converters::ExternalAlarmState, required: true

    define_shape_methods
  end

  struct AlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Error returned if an attempt is made to register a patch group with a
  # patch baseline that is already registered with a different patch
  # baseline.
  class AlreadyExistsException < ServiceError
    json_error AlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  class AssociateOpsItemRelatedItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the OpsItem to which you want to associate a resource as a
    # related item.
    member ops_item_id : ::String, "OpsItemId", required: true

    # **Required.**
    # The type of association that you want to create between an OpsItem and
    # a resource. OpsCenter supports `IsParentOf` and `RelatesTo`
    # association types.
    member association_type : ::String, "AssociationType", required: true

    # **Required.**
    # The type of resource that you want to associate with an OpsItem.
    # OpsCenter supports the following types:
    #
    # `AWS::SSMIncidents::IncidentRecord`: an Incident Manager incident.
    #
    # `AWS::SSM::Document`: a Systems Manager (SSM) document.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Web Services resource
    # that you want to associate with the OpsItem.
    member resource_uri : ::String, "ResourceUri", required: true

    define_shape_methods
  end

  class AssociateOpsItemRelatedItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association ID.
    member association_id : ::String, "AssociationId"

    define_shape_methods
  end

  struct AssociatedInstancesPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # You must disassociate a document from all managed nodes before you can
  # delete it.
  class AssociatedInstances < ServiceError
    json_error AssociatedInstancesPayload
  end

  # Describes an association of a Amazon Web Services Systems Manager
  # document (SSM document) and a managed node.
  class Association
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the SSM document.
    member name : ::String, "Name"

    # The managed node ID.
    member instance_id : ::String, "InstanceId"

    # The ID created by the system when you create an association. An
    # association is a binding between a document and a set of targets with
    # a schedule.
    member association_id : ::String, "AssociationId"

    # The association version.
    member association_version : ::String, "AssociationVersion"

    # The version of the document used in the association. If you change a
    # document version for a State Manager association, Systems Manager
    # immediately runs the association unless you previously specifed the
    # `apply-only-at-cron-interval` parameter.
    #
    # **Important:**
    #
    # State Manager doesn't support running associations that use a new
    # version of a document if that document is shared from another account.
    # State Manager always runs the `default` version of a document if
    # shared from another account, even though the Systems Manager console
    # shows that a new version was processed. If you want to run an
    # association using a new version of a document shared form another
    # account, you must set the document version to `default`.
    member document_version : ::String, "DocumentVersion"

    # The managed nodes targeted by the request to create an association.
    # You can target all managed nodes in an Amazon Web Services account by
    # specifying the `InstanceIds` key with a value of `*`.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The date on which the association was last run.
    member last_execution_date : ::Time, "LastExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # Information about the association.
    member overview : AWS::SSM::AssociationOverview, "Overview"

    # A cron expression that specifies a schedule when the association runs.
    # The schedule runs in Coordinated Universal Time (UTC).
    member schedule_expression : ::String, "ScheduleExpression"

    # The association name.
    member association_name : ::String, "AssociationName"

    # Number of days to wait after the scheduled day to run an association.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # The number of hours that an association can run on specified targets.
    # After the resulting cutoff time passes, associations that are
    # currently running are cancelled, and no pending executions are started
    # on remaining targets.
    member duration : ::Int32, "Duration"

    # A key-value mapping of document parameters to target resources. Both
    # Targets and TargetMaps can't be specified together.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    define_shape_methods
  end

  struct AssociationAlreadyExistsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The specified association already exists.
  class AssociationAlreadyExists < ServiceError
    json_error AssociationAlreadyExistsPayload
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AssociationComplianceSeverity, AssociationComplianceSeverity,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {Unspecified, "UNSPECIFIED", ""},
  )

  # Describes the parameters for a document.
  class AssociationDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the SSM document.
    member name : ::String, "Name"

    # The managed node ID.
    member instance_id : ::String, "InstanceId"

    # The association version.
    member association_version : ::String, "AssociationVersion"

    # The date when the association was made.
    member date : ::Time, "Date", converter: AWS::JSON::EpochSecondsConverter

    # The date when the association was last updated.
    member last_update_association_date : ::Time, "LastUpdateAssociationDate", converter: AWS::JSON::EpochSecondsConverter

    # The association status.
    member status : AWS::SSM::AssociationStatus, "Status"

    # Information about the association.
    member overview : AWS::SSM::AssociationOverview, "Overview"

    # The document version.
    member document_version : ::String, "DocumentVersion"

    # Choose the parameter that will define how your automation will branch
    # out. This target is required for associations that use an Automation
    # runbook and target resources by using rate controls. Automation is a
    # tool in Amazon Web Services Systems Manager.
    member automation_target_parameter_name : ::String, "AutomationTargetParameterName"

    # A description of the parameters for a document.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # The association ID.
    member association_id : ::String, "AssociationId"

    # The managed nodes targeted by the request.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # A cron expression that specifies a schedule when the association runs.
    member schedule_expression : ::String, "ScheduleExpression"

    # An S3 bucket where you want to store the output details of the
    # request.
    member output_location : AWS::SSM::InstanceAssociationOutputLocation, "OutputLocation"

    # The date on which the association was last run.
    member last_execution_date : ::Time, "LastExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # The last date on which the association was successfully run.
    member last_successful_execution_date : ::Time, "LastSuccessfulExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # The association name.
    member association_name : ::String, "AssociationName"

    # The number of errors that are allowed before the system stops sending
    # requests to run the association on additional targets. You can specify
    # either an absolute number of errors, for example 10, or a percentage
    # of the target set, for example 10%. If you specify 3, for example, the
    # system stops sending requests when the fourth error is received. If
    # you specify 0, then the system stops sending requests after the first
    # error is returned. If you run an association on 50 managed nodes and
    # set `MaxError` to 10%, then the system stops sending the request when
    # the sixth error is received.
    #
    # Executions that are already running an association when `MaxErrors` is
    # reached are allowed to complete, but some of these executions may fail
    # as well. If you need to ensure that there won't be more than
    # max-errors failed executions, set `MaxConcurrency` to 1 so that
    # executions proceed one at a time.
    member max_errors : ::String, "MaxErrors"

    # The maximum number of targets allowed to run the association at the
    # same time. You can specify a number, for example 10, or a percentage
    # of the target set, for example 10%. The default value is 100%, which
    # means all targets run the association at the same time.
    #
    # If a new managed node starts and attempts to run an association while
    # Systems Manager is running `MaxConcurrency` associations, the
    # association is allowed to run. During the next association interval,
    # the new managed node will process its association within the limit
    # specified for `MaxConcurrency`.
    member max_concurrency : ::String, "MaxConcurrency"

    # The severity level that is assigned to the association.
    member compliance_severity : (AWS::SSM::AssociationComplianceSeverity | ::String), "ComplianceSeverity", converter: AWS::SSM::Converters::AssociationComplianceSeverity

    # The mode for generating association compliance. You can specify `AUTO`
    # or `MANUAL`. In `AUTO` mode, the system uses the status of the
    # association execution to determine the compliance status. If the
    # association execution runs successfully, then the association is
    # `COMPLIANT`. If the association execution doesn't run successfully,
    # the association is `NON-COMPLIANT`.
    #
    # In `MANUAL` mode, you must specify the `AssociationId` as a parameter
    # for the PutComplianceItems API operation. In this case, compliance
    # data isn't managed by State Manager, a tool in Amazon Web Services
    # Systems Manager. It is managed by your direct call to the
    # PutComplianceItems API operation.
    #
    # By default, all associations use `AUTO` mode.
    member sync_compliance : (AWS::SSM::AssociationSyncCompliance | ::String), "SyncCompliance", converter: AWS::SSM::Converters::AssociationSyncCompliance

    # By default, when you create a new associations, the system runs it
    # immediately after it is created and then according to the schedule you
    # specified. Specify this option if you don't want an association to run
    # immediately after you create it. This parameter isn't supported for
    # rate expressions.
    member apply_only_at_cron_interval : ::Bool, "ApplyOnlyAtCronInterval", default: false

    # The names or Amazon Resource Names (ARNs) of the Change Calendar type
    # documents your associations are gated under. The associations only run
    # when that change calendar is open. For more information, see [Amazon
    # Web Services Systems Manager Change
    # Calendar](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-change-calendar)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member calendar_names : ::Array(::String), "CalendarNames"

    # The combination of Amazon Web Services Regions and Amazon Web Services
    # accounts where you want to run the association.
    member target_locations : ::Array(AWS::SSM::TargetLocation), "TargetLocations"

    # Number of days to wait after the scheduled day to run an association.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # The number of hours that an association can run on specified targets.
    # After the resulting cutoff time passes, associations that are
    # currently running are cancelled, and no pending executions are started
    # on remaining targets.
    member duration : ::Int32, "Duration"

    # A key-value mapping of document parameters to target resources. Both
    # Targets and TargetMaps can't be specified together.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    # The CloudWatch alarm that was invoked during the association.
    member triggered_alarms : ::Array(AWS::SSM::AlarmStateInformation), "TriggeredAlarms"

    # A role used by association to take actions on your behalf. State
    # Manager will assume this role and call required APIs when dispatching
    # configurations to nodes. If not specified, [service-linked role for
    # Systems
    # Manager](https://docs.aws.amazon.com/systems-manager/latest/userguide/using-service-linked-roles.html)
    # will be used by default.
    member association_dispatch_assume_role : ::String, "AssociationDispatchAssumeRole"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", association_version="
      @association_version.inspect(io)
      io << ", date="
      @date.inspect(io)
      io << ", last_update_association_date="
      @last_update_association_date.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", overview="
      @overview.inspect(io)
      io << ", document_version="
      @document_version.inspect(io)
      io << ", automation_target_parameter_name="
      @automation_target_parameter_name.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", association_id="
      @association_id.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", schedule_expression="
      @schedule_expression.inspect(io)
      io << ", output_location="
      @output_location.inspect(io)
      io << ", last_execution_date="
      @last_execution_date.inspect(io)
      io << ", last_successful_execution_date="
      @last_successful_execution_date.inspect(io)
      io << ", association_name="
      @association_name.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", compliance_severity="
      @compliance_severity.inspect(io)
      io << ", sync_compliance="
      @sync_compliance.inspect(io)
      io << ", apply_only_at_cron_interval="
      @apply_only_at_cron_interval.inspect(io)
      io << ", calendar_names="
      @calendar_names.inspect(io)
      io << ", target_locations="
      @target_locations.inspect(io)
      io << ", schedule_offset="
      @schedule_offset.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", target_maps="
      @target_maps.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ", triggered_alarms="
      @triggered_alarms.inspect(io)
      io << ", association_dispatch_assume_role="
      @association_dispatch_assume_role.inspect(io)
      io << ">"
    end
  end

  struct AssociationDoesNotExistPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified association doesn't exist.
  class AssociationDoesNotExist < ServiceError
    json_error AssociationDoesNotExistPayload, message: message, message_key: "Message"
  end

  # Includes information about the specified association.
  class AssociationExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association ID.
    member association_id : ::String, "AssociationId"

    # The association version.
    member association_version : ::String, "AssociationVersion"

    # The execution ID for the association.
    member execution_id : ::String, "ExecutionId"

    # The status of the association execution.
    member status : ::String, "Status"

    # Detailed status information about the execution.
    member detailed_status : ::String, "DetailedStatus"

    # The time the execution started.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The date of the last execution.
    member last_execution_date : ::Time, "LastExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # An aggregate status of the resources in the execution based on the
    # status type.
    member resource_count_by_status : ::String, "ResourceCountByStatus"

    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    # The CloudWatch alarms that were invoked by the association.
    member triggered_alarms : ::Array(AWS::SSM::AlarmStateInformation), "TriggeredAlarms"

    define_shape_methods
  end

  struct AssociationExecutionDoesNotExistPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified execution ID doesn't exist. Verify the ID number and try
  # again.
  class AssociationExecutionDoesNotExist < ServiceError
    json_error AssociationExecutionDoesNotExistPayload, message: message, message_key: "Message"
  end

  # Filters used in the request.
  class AssociationExecutionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key value used in the request.
    member key : (AWS::SSM::AssociationExecutionFilterKey | ::String), "Key", converter: AWS::SSM::Converters::AssociationExecutionFilterKey, required: true

    # **Required.**
    # The value specified for the key.
    member value : ::String, "Value", required: true

    # **Required.**
    # The filter type specified in the request.
    member type_ : (AWS::SSM::AssociationFilterOperatorType | ::String), "Type", converter: AWS::SSM::Converters::AssociationFilterOperatorType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AssociationExecutionFilterKey, AssociationExecutionFilterKey,
    {ExecutionId, "ExecutionId", ""},
    {Status, "Status", ""},
    {CreatedTime, "CreatedTime", ""},
  )

  # Includes information about the specified association execution.
  class AssociationExecutionTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association ID.
    member association_id : ::String, "AssociationId"

    # The association version.
    member association_version : ::String, "AssociationVersion"

    # The execution ID.
    member execution_id : ::String, "ExecutionId"

    # The resource ID, for example, the managed node ID where the
    # association ran.
    member resource_id : ::String, "ResourceId"

    # The resource type, for example, EC2.
    member resource_type : ::String, "ResourceType"

    # The association execution status.
    member status : ::String, "Status"

    # Detailed information about the execution status.
    member detailed_status : ::String, "DetailedStatus"

    # The date of the last execution.
    member last_execution_date : ::Time, "LastExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # The location where the association details are saved.
    member output_source : AWS::SSM::OutputSource, "OutputSource"

    define_shape_methods
  end

  # Filters for the association execution.
  class AssociationExecutionTargetsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key value used in the request.
    member key : (AWS::SSM::AssociationExecutionTargetsFilterKey | ::String), "Key", converter: AWS::SSM::Converters::AssociationExecutionTargetsFilterKey, required: true

    # **Required.**
    # The value specified for the key.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AssociationExecutionTargetsFilterKey, AssociationExecutionTargetsFilterKey,
    {Status, "Status", ""},
    {ResourceId, "ResourceId", ""},
    {ResourceType, "ResourceType", ""},
  )

  # Describes a filter.
  class AssociationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    #
    # **Note:**
    #
    # `InstanceId` has been deprecated.
    member key : (AWS::SSM::AssociationFilterKey | ::String), "key", converter: AWS::SSM::Converters::AssociationFilterKey, required: true

    # **Required.**
    # The filter value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AssociationFilterKey, AssociationFilterKey,
    {InstanceId, "InstanceId", ""},
    {Name, "Name", ""},
    {AssociationId, "AssociationId", ""},
    {Status, "AssociationStatusName", ""},
    {LastExecutedBefore, "LastExecutedBefore", ""},
    {LastExecutedAfter, "LastExecutedAfter", ""},
    {AssociationName, "AssociationName", ""},
    {ResourceGroupName, "ResourceGroupName", ""},
    {CloudConnectorId, "CloudConnectorId", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::AssociationFilterOperatorType, AssociationFilterOperatorType,
    {Equal, "EQUAL", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
  )

  struct AssociationLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # You can have at most 2,000 active associations.
  class AssociationLimitExceeded < ServiceError
    json_error AssociationLimitExceededPayload
  end

  # Information about the association.
  class AssociationOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the association. Status can be: Pending, Success, or
    # Failed.
    member status : ::String, "Status"

    # A detailed status of the association.
    member detailed_status : ::String, "DetailedStatus"

    # Returns the number of targets for the association status. For example,
    # if you created an association with two managed nodes, and one of them
    # was successful, this would return the count of managed nodes by
    # status.
    member association_status_aggregated_count : ::Hash(::String, ::Int32), "AssociationStatusAggregatedCount"

    define_shape_methods
  end

  # Describes an association status.
  class AssociationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date when the status changed.
    member date : ::Time, "Date", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status.
    member name : (AWS::SSM::AssociationStatusName | ::String), "Name", converter: AWS::SSM::Converters::AssociationStatusName, required: true

    # **Required.**
    # The reason for the status.
    member message : ::String, "Message", required: true

    # A user-defined string.
    member additional_info : ::String, "AdditionalInfo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AssociationStatusName, AssociationStatusName,
    {Pending, "Pending", ""},
    {Success, "Success", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::AssociationSyncCompliance, AssociationSyncCompliance,
    {Auto, "AUTO", ""},
    {Manual, "MANUAL", ""},
  )

  # Information about the association version.
  class AssociationVersionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID created by the system when the association was created.
    member association_id : ::String, "AssociationId"

    # The association version.
    member association_version : ::String, "AssociationVersion"

    # The date the association version was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The name specified when the association was created.
    member name : ::String, "Name"

    # The version of an Amazon Web Services Systems Manager document (SSM
    # document) used when the association version was created.
    member document_version : ::String, "DocumentVersion"

    # Parameters specified when the association version was created.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # The targets specified for the association when the association version
    # was created.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The cron or rate schedule specified for the association when the
    # association version was created.
    member schedule_expression : ::String, "ScheduleExpression"

    # The location in Amazon S3 specified for the association when the
    # association version was created.
    member output_location : AWS::SSM::InstanceAssociationOutputLocation, "OutputLocation"

    # The name specified for the association version when the association
    # version was created.
    member association_name : ::String, "AssociationName"

    # The number of errors that are allowed before the system stops sending
    # requests to run the association on additional targets. You can specify
    # either an absolute number of errors, for example 10, or a percentage
    # of the target set, for example 10%. If you specify 3, for example, the
    # system stops sending requests when the fourth error is received. If
    # you specify 0, then the system stops sending requests after the first
    # error is returned. If you run an association on 50 managed nodes and
    # set `MaxError` to 10%, then the system stops sending the request when
    # the sixth error is received.
    #
    # Executions that are already running an association when `MaxErrors` is
    # reached are allowed to complete, but some of these executions may fail
    # as well. If you need to ensure that there won't be more than
    # max-errors failed executions, set `MaxConcurrency` to 1 so that
    # executions proceed one at a time.
    member max_errors : ::String, "MaxErrors"

    # The maximum number of targets allowed to run the association at the
    # same time. You can specify a number, for example 10, or a percentage
    # of the target set, for example 10%. The default value is 100%, which
    # means all targets run the association at the same time.
    #
    # If a new managed node starts and attempts to run an association while
    # Systems Manager is running `MaxConcurrency` associations, the
    # association is allowed to run. During the next association interval,
    # the new managed node will process its association within the limit
    # specified for `MaxConcurrency`.
    member max_concurrency : ::String, "MaxConcurrency"

    # The severity level that is assigned to the association.
    member compliance_severity : (AWS::SSM::AssociationComplianceSeverity | ::String), "ComplianceSeverity", converter: AWS::SSM::Converters::AssociationComplianceSeverity

    # The mode for generating association compliance. You can specify `AUTO`
    # or `MANUAL`. In `AUTO` mode, the system uses the status of the
    # association execution to determine the compliance status. If the
    # association execution runs successfully, then the association is
    # `COMPLIANT`. If the association execution doesn't run successfully,
    # the association is `NON-COMPLIANT`.
    #
    # In `MANUAL` mode, you must specify the `AssociationId` as a parameter
    # for the PutComplianceItems API operation. In this case, compliance
    # data isn't managed by State Manager, a tool in Amazon Web Services
    # Systems Manager. It is managed by your direct call to the
    # PutComplianceItems API operation.
    #
    # By default, all associations use `AUTO` mode.
    member sync_compliance : (AWS::SSM::AssociationSyncCompliance | ::String), "SyncCompliance", converter: AWS::SSM::Converters::AssociationSyncCompliance

    # By default, when you create new associations, the system runs it
    # immediately after it is created and then according to the schedule you
    # specified. Specify this option if you don't want an association to run
    # immediately after you create it. This parameter isn't supported for
    # rate expressions.
    member apply_only_at_cron_interval : ::Bool, "ApplyOnlyAtCronInterval", default: false

    # The names or Amazon Resource Names (ARNs) of the Change Calendar type
    # documents your associations are gated under. The associations for this
    # version only run when that Change Calendar is open. For more
    # information, see [Amazon Web Services Systems Manager Change
    # Calendar](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-change-calendar)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member calendar_names : ::Array(::String), "CalendarNames"

    # The combination of Amazon Web Services Regions and Amazon Web Services
    # accounts where you wanted to run the association when this association
    # version was created.
    member target_locations : ::Array(AWS::SSM::TargetLocation), "TargetLocations"

    # Number of days to wait after the scheduled day to run an association.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # The number of hours that an association can run on specified targets.
    # After the resulting cutoff time passes, associations that are
    # currently running are cancelled, and no pending executions are started
    # on remaining targets.
    member duration : ::Int32, "Duration"

    # A key-value mapping of document parameters to target resources. Both
    # Targets and TargetMaps can't be specified together.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    # A role used by association to take actions on your behalf. State
    # Manager will assume this role and call required APIs when dispatching
    # configurations to nodes. If not specified, [service-linked role for
    # Systems
    # Manager](https://docs.aws.amazon.com/systems-manager/latest/userguide/using-service-linked-roles.html)
    # will be used by default.
    member association_dispatch_assume_role : ::String, "AssociationDispatchAssumeRole"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association_id="
      @association_id.inspect(io)
      io << ", association_version="
      @association_version.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", document_version="
      @document_version.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", targets="
      @targets.inspect(io)
      io << ", schedule_expression="
      @schedule_expression.inspect(io)
      io << ", output_location="
      @output_location.inspect(io)
      io << ", association_name="
      @association_name.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", compliance_severity="
      @compliance_severity.inspect(io)
      io << ", sync_compliance="
      @sync_compliance.inspect(io)
      io << ", apply_only_at_cron_interval="
      @apply_only_at_cron_interval.inspect(io)
      io << ", calendar_names="
      @calendar_names.inspect(io)
      io << ", target_locations="
      @target_locations.inspect(io)
      io << ", schedule_offset="
      @schedule_offset.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", target_maps="
      @target_maps.inspect(io)
      io << ", association_dispatch_assume_role="
      @association_dispatch_assume_role.inspect(io)
      io << ">"
    end
  end

  struct AssociationVersionLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have reached the maximum number versions allowed for an association.
  # Each association has a limit of 1,000 versions.
  class AssociationVersionLimitExceeded < ServiceError
    json_error AssociationVersionLimitExceededPayload, message: message, message_key: "Message"
  end

  # A structure that includes attributes that describe a document
  # attachment.
  class AttachmentContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of an attachment.
    member name : ::String, "Name"

    # The size of an attachment in bytes.
    member size : ::Int64, "Size", default: 0_i64

    # The cryptographic hash value of the document content.
    member hash : ::String, "Hash", accessor: hash_v

    # The hash algorithm used to calculate the hash value.
    member hash_type : (AWS::SSM::AttachmentHashType | ::String), "HashType", converter: AWS::SSM::Converters::AttachmentHashType

    # The URL location of the attachment content.
    member url : ::String, "Url"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AttachmentHashType, AttachmentHashType,
    {Sha256, "Sha256", ""},
  )

  # An attribute of an attachment, such as the attachment name.
  class AttachmentInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the attachment.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Identifying information about a document attachment, including the file
  # name and a key-value pair that identifies the location of an attachment
  # to a document.
  class AttachmentsSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of a key-value pair that identifies the location of an
    # attachment to a document.
    member key : (AWS::SSM::AttachmentsSourceKey | ::String), "Key", converter: AWS::SSM::Converters::AttachmentsSourceKey

    # The value of a key-value pair that identifies the location of an
    # attachment to a document. The format for **Value** depends on the type
    # of key you specify.
    #
    # - For the key *SourceUrl*, the value is an S3 bucket location. For
    #   example: `"Values": [ "s3://amzn-s3-demo-bucket/my-prefix" ]`
    # - For the key *S3FileUrl*, the value is a file in an S3 bucket. For
    #   example: `"Values": [
    #   "s3://amzn-s3-demo-bucket/my-prefix/my-file.py" ]`
    # - For the key *AttachmentReference*, the value is constructed from the
    #   name of another SSM document in your account, a version number of
    #   that document, and a file attached to that document version that you
    #   want to reuse. For example: `"Values": [
    #   "MyOtherDocument/3/my-other-file.py" ]` However, if the SSM document
    #   is shared with you from another account, the full SSM document ARN
    #   must be specified instead of the document name only. For example:
    #   `"Values": [
    #   "arn:aws:ssm:us-east-2:111122223333:document/OtherAccountDocument/3/their-file.py"
    #   ]`
    member values : ::Array(::String), "Values"

    # The name of the document attachment file.
    member name : ::String, "Name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AttachmentsSourceKey, AttachmentsSourceKey,
    {SourceUrl, "SourceUrl", ""},
    {S3FileUrl, "S3FileUrl", ""},
    {AttachmentReference, "AttachmentReference", ""},
  )

  struct AutomationDefinitionNotApprovedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Indicates that the Change Manager change template used in the change
  # request was rejected or is still in a pending state.
  class AutomationDefinitionNotApprovedException < ServiceError
    json_error AutomationDefinitionNotApprovedExceptionPayload, message: message, message_key: "Message"
  end

  struct AutomationDefinitionNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An Automation runbook with the specified name couldn't be found.
  class AutomationDefinitionNotFoundException < ServiceError
    json_error AutomationDefinitionNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct AutomationDefinitionVersionNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An Automation runbook with the specified name and version couldn't be
  # found.
  class AutomationDefinitionVersionNotFoundException < ServiceError
    json_error AutomationDefinitionVersionNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Detailed information about the current state of an individual Automation
  # execution.
  class AutomationExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The execution ID.
    member automation_execution_id : ::String, "AutomationExecutionId"

    # The name of the Automation runbook used during the execution.
    member document_name : ::String, "DocumentName"

    # The version of the document to use during execution.
    member document_version : ::String, "DocumentVersion"

    # The time the execution started.
    member execution_start_time : ::Time, "ExecutionStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the execution finished.
    member execution_end_time : ::Time, "ExecutionEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The execution status of the Automation.
    member automation_execution_status : (AWS::SSM::AutomationExecutionStatus | ::String), "AutomationExecutionStatus", converter: AWS::SSM::Converters::AutomationExecutionStatus

    # A list of details about the current state of all steps that comprise
    # an execution. An Automation runbook contains a list of steps that are
    # run in order.
    member step_executions : ::Array(AWS::SSM::StepExecution), "StepExecutions"

    # A boolean value that indicates if the response contains the full list
    # of the Automation step executions. If true, use the
    # DescribeAutomationStepExecutions API operation to get the full list of
    # step executions.
    member step_executions_truncated : ::Bool, "StepExecutionsTruncated", default: false

    # The key-value map of execution parameters, which were supplied when
    # calling StartAutomationExecution.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # The list of execution outputs as defined in the Automation runbook.
    member outputs : ::Hash(::String, ::Array(::String)), "Outputs"

    # A message describing why an execution has failed, if the status is set
    # to Failed.
    member failure_message : ::String, "FailureMessage"

    # A message that describes a non-critical issue that occurred during the
    # automation execution.
    member warning_message : ::String, "WarningMessage"

    # The automation execution mode.
    member mode : (AWS::SSM::ExecutionMode | ::String), "Mode", converter: AWS::SSM::Converters::ExecutionMode

    # The AutomationExecutionId of the parent automation.
    member parent_automation_execution_id : ::String, "ParentAutomationExecutionId"

    # The Amazon Resource Name (ARN) of the user who ran the automation.
    member executed_by : ::String, "ExecutedBy"

    # The name of the step that is currently running.
    member current_step_name : ::String, "CurrentStepName"

    # The action of the step that is currently running.
    member current_action : ::String, "CurrentAction"

    # The parameter name.
    member target_parameter_name : ::String, "TargetParameterName"

    # The specified targets.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The specified key-value mapping of document parameters to target
    # resources.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    # A list of resolved targets in the rate control execution.
    member resolved_targets : AWS::SSM::ResolvedTargets, "ResolvedTargets"

    # The `MaxConcurrency` value specified by the user when the execution
    # started.
    member max_concurrency : ::String, "MaxConcurrency"

    # The MaxErrors value specified by the user when the execution started.
    member max_errors : ::String, "MaxErrors"

    # The target of the execution.
    member target : ::String, "Target"

    # The combination of Amazon Web Services Regions and/or Amazon Web
    # Services accounts where you want to run the Automation.
    member target_locations : ::Array(AWS::SSM::TargetLocation), "TargetLocations"

    # An aggregate of step execution statuses displayed in the Amazon Web
    # Services Systems Manager console for a multi-Region and multi-account
    # Automation execution.
    member progress_counters : AWS::SSM::ProgressCounters, "ProgressCounters"

    # The details for the CloudWatch alarm applied to your automation.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    # The CloudWatch alarm that was invoked by the automation.
    member triggered_alarms : ::Array(AWS::SSM::AlarmStateInformation), "TriggeredAlarms"

    # A publicly accessible URL for a file that contains the
    # `TargetLocations` body. Currently, only files in presigned Amazon S3
    # buckets are supported
    member target_locations_url : ::String, "TargetLocationsURL"

    # The subtype of the Automation operation. Currently, the only supported
    # value is `ChangeRequest`.
    member automation_subtype : (AWS::SSM::AutomationSubtype | ::String), "AutomationSubtype", converter: AWS::SSM::Converters::AutomationSubtype

    # The date and time the Automation operation is scheduled to start.
    member scheduled_time : ::Time, "ScheduledTime", converter: AWS::JSON::EpochSecondsConverter

    # Information about the Automation runbooks that are run as part of a
    # runbook workflow.
    #
    # **Note:**
    #
    # The Automation runbooks specified for the runbook workflow can't run
    # until all required approvals for the change request have been
    # received.
    member runbooks : ::Array(AWS::SSM::Runbook), "Runbooks"

    # The ID of an OpsItem that is created to represent a Change Manager
    # change request.
    member ops_item_id : ::String, "OpsItemId"

    # The ID of a State Manager association used in the Automation
    # operation.
    member association_id : ::String, "AssociationId"

    # The name of the Change Manager change request.
    member change_request_name : ::String, "ChangeRequestName"

    # Variables defined for the automation.
    member variables : ::Hash(::String, ::Array(::String)), "Variables"

    # A summary of the child executions that a rate control execution
    # started for its targets. This field is returned only for rate control
    # executions.
    member targets_summary : AWS::SSM::TargetsSummary, "TargetsSummary"

    define_shape_methods
  end

  # A filter used to match specific automation executions. This is used to
  # limit the scope of Automation execution information returned.
  class AutomationExecutionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more keys to limit the results.
    member key : (AWS::SSM::AutomationExecutionFilterKey | ::String), "Key", converter: AWS::SSM::Converters::AutomationExecutionFilterKey, required: true

    # **Required.**
    # The values used to limit the execution information associated with the
    # filter's key.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AutomationExecutionFilterKey, AutomationExecutionFilterKey,
    {DocumentNamePrefix, "DocumentNamePrefix", ""},
    {ExecutionStatus, "ExecutionStatus", ""},
    {ExecutionId, "ExecutionId", ""},
    {ParentExecutionId, "ParentExecutionId", ""},
    {CurrentAction, "CurrentAction", ""},
    {StartTimeBefore, "StartTimeBefore", ""},
    {StartTimeAfter, "StartTimeAfter", ""},
    {AutomationType, "AutomationType", ""},
    {TagKey, "TagKey", ""},
    {TargetResourceGroup, "TargetResourceGroup", ""},
    {AutomationSubtype, "AutomationSubtype", ""},
    {OpsItemId, "OpsItemId", ""},
  )

  # Information about the optional inputs that can be specified for an
  # automation execution preview.
  class AutomationExecutionInputs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about parameters that can be specified for the preview
    # operation.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # The name of the parameter used as the target resource for the
    # rate-controlled execution. Required if you specify targets.
    member target_parameter_name : ::String, "TargetParameterName"

    # Information about the resources that would be included in the actual
    # runbook execution, if it were to be run. Both Targets and TargetMaps
    # can't be specified together.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # A key-value mapping of document parameters to target resources. Both
    # Targets and TargetMaps can't be specified together.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    # Information about the Amazon Web Services Regions and Amazon Web
    # Services accounts targeted by the Automation execution preview
    # operation.
    member target_locations : ::Array(AWS::SSM::TargetLocation), "TargetLocations"

    # A publicly accessible URL for a file that contains the
    # `TargetLocations` body. Currently, only files in presigned Amazon S3
    # buckets are supported.
    member target_locations_url : ::String, "TargetLocationsURL"

    define_shape_methods
  end

  struct AutomationExecutionLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of simultaneously running Automation executions exceeded the
  # allowable limit.
  class AutomationExecutionLimitExceededException < ServiceError
    json_error AutomationExecutionLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Details about a specific Automation execution.
  class AutomationExecutionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The execution ID.
    member automation_execution_id : ::String, "AutomationExecutionId"

    # The name of the Automation runbook used during execution.
    member document_name : ::String, "DocumentName"

    # The document version used during the execution.
    member document_version : ::String, "DocumentVersion"

    # The status of the execution.
    member automation_execution_status : (AWS::SSM::AutomationExecutionStatus | ::String), "AutomationExecutionStatus", converter: AWS::SSM::Converters::AutomationExecutionStatus

    # The time the execution started.
    member execution_start_time : ::Time, "ExecutionStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the execution finished. This isn't populated if the execution
    # is still in progress.
    member execution_end_time : ::Time, "ExecutionEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The IAM role ARN of the user who ran the automation.
    member executed_by : ::String, "ExecutedBy"

    # An S3 bucket where execution information is stored.
    member log_file : ::String, "LogFile"

    # The list of execution outputs as defined in the Automation runbook.
    member outputs : ::Hash(::String, ::Array(::String)), "Outputs"

    # The Automation execution mode.
    member mode : (AWS::SSM::ExecutionMode | ::String), "Mode", converter: AWS::SSM::Converters::ExecutionMode

    # The execution ID of the parent automation.
    member parent_automation_execution_id : ::String, "ParentAutomationExecutionId"

    # The name of the step that is currently running.
    member current_step_name : ::String, "CurrentStepName"

    # The action of the step that is currently running.
    member current_action : ::String, "CurrentAction"

    # A message that describes a failure that occurred during the automation
    # execution.
    member failure_message : ::String, "FailureMessage"

    # A message that describes a non-critical issue that occurred during the
    # automation execution.
    member warning_message : ::String, "WarningMessage"

    # The list of execution outputs as defined in the Automation runbook.
    member target_parameter_name : ::String, "TargetParameterName"

    # The targets defined by the user when starting the automation.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The specified key-value mapping of document parameters to target
    # resources.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    # A list of targets that resolved during the execution.
    member resolved_targets : AWS::SSM::ResolvedTargets, "ResolvedTargets"

    # The `MaxConcurrency` value specified by the user when starting the
    # automation.
    member max_concurrency : ::String, "MaxConcurrency"

    # The `MaxErrors` value specified by the user when starting the
    # automation.
    member max_errors : ::String, "MaxErrors"

    # The list of execution outputs as defined in the Automation runbook.
    member target : ::String, "Target"

    # Use this filter with DescribeAutomationExecutions. Specify either
    # Local or CrossAccount. CrossAccount is an Automation that runs in
    # multiple Amazon Web Services Regions and Amazon Web Services accounts.
    # For more information, see [Running automations in multiple Amazon Web
    # Services Regions and
    # accounts](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-automation-multiple-accounts-and-regions.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member automation_type : (AWS::SSM::AutomationType | ::String), "AutomationType", converter: AWS::SSM::Converters::AutomationType

    # The details for the CloudWatch alarm applied to your automation.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    # The CloudWatch alarm that was invoked by the automation.
    member triggered_alarms : ::Array(AWS::SSM::AlarmStateInformation), "TriggeredAlarms"

    # A publicly accessible URL for a file that contains the
    # `TargetLocations` body. Currently, only files in presigned Amazon S3
    # buckets are supported
    member target_locations_url : ::String, "TargetLocationsURL"

    # The subtype of the Automation operation. Currently, the only supported
    # value is `ChangeRequest`.
    member automation_subtype : (AWS::SSM::AutomationSubtype | ::String), "AutomationSubtype", converter: AWS::SSM::Converters::AutomationSubtype

    # The date and time the Automation operation is scheduled to start.
    member scheduled_time : ::Time, "ScheduledTime", converter: AWS::JSON::EpochSecondsConverter

    # Information about the Automation runbooks that are run during a
    # runbook workflow in Change Manager.
    #
    # **Note:**
    #
    # The Automation runbooks specified for the runbook workflow can't run
    # until all required approvals for the change request have been
    # received.
    member runbooks : ::Array(AWS::SSM::Runbook), "Runbooks"

    # The ID of an OpsItem that is created to represent a Change Manager
    # change request.
    member ops_item_id : ::String, "OpsItemId"

    # The ID of a State Manager association used in the Automation
    # operation.
    member association_id : ::String, "AssociationId"

    # The name of the Change Manager change request.
    member change_request_name : ::String, "ChangeRequestName"

    define_shape_methods
  end

  struct AutomationExecutionNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There is no automation execution information for the requested
  # automation execution ID.
  class AutomationExecutionNotFoundException < ServiceError
    json_error AutomationExecutionNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Information about the results of the execution preview.
  class AutomationExecutionPreview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the type of impact a runbook step would have on a
    # resource.
    #
    # - `Mutating`: The runbook step would make changes to the targets
    #   through actions that create, modify, or delete resources.
    # - `Non_Mutating`: The runbook step would retrieve data about resources
    #   but not make changes to them. This category generally includes
    #   `Describe*`, `List*`, `Get*`, and similar read-only API actions.
    # - `Undetermined`: An undetermined step invokes executions performed by
    #   another orchestration service like Lambda, Step Functions, or Amazon
    #   Web Services Systems Manager Run Command. An undetermined step might
    #   also call a third-party API. Systems Manager Automation doesn't know
    #   the outcome of the orchestration processes or third-party API
    #   executions, so the results of the steps are undetermined.
    member step_previews : ::Hash((AWS::SSM::ImpactType | ::String), ::Int32), "StepPreviews", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::SSM::ImpactType, AWS::JSON::IdentityConverter(::Int32))

    # Information about the Amazon Web Services Regions targeted by the
    # execution preview.
    member regions : ::Array(::String), "Regions"

    # Information that provides a preview of what the impact of running the
    # specified Automation runbook would be.
    member target_previews : ::Array(AWS::SSM::TargetPreview), "TargetPreviews"

    # Information about the Amazon Web Services accounts that were included
    # in the execution preview.
    member total_accounts : ::Int32, "TotalAccounts", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AutomationExecutionStatus, AutomationExecutionStatus,
    {Pending, "Pending", ""},
    {Inprogress, "InProgress", ""},
    {Waiting, "Waiting", ""},
    {Success, "Success", ""},
    {Timedout, "TimedOut", ""},
    {Cancelling, "Cancelling", ""},
    {Cancelled, "Cancelled", ""},
    {Failed, "Failed", ""},
    {PendingApproval, "PendingApproval", ""},
    {Approved, "Approved", ""},
    {Rejected, "Rejected", ""},
    {Scheduled, "Scheduled", ""},
    {RunbookInprogress, "RunbookInProgress", ""},
    {PendingChangeCalendarOverride, "PendingChangeCalendarOverride", ""},
    {ChangeCalendarOverrideApproved, "ChangeCalendarOverrideApproved", ""},
    {ChangeCalendarOverrideRejected, "ChangeCalendarOverrideRejected", ""},
    {CompletedWithSuccess, "CompletedWithSuccess", ""},
    {CompletedWithFailure, "CompletedWithFailure", ""},
    {Exited, "Exited", ""},
  )

  struct AutomationStepNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified step name and execution ID don't exist. Verify the
  # information and try again.
  class AutomationStepNotFoundException < ServiceError
    json_error AutomationStepNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::AutomationSubtype, AutomationSubtype,
    {ChangeRequest, "ChangeRequest", ""},
    {AccessRequest, "AccessRequest", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::AutomationType, AutomationType,
    {CrossAccount, "CrossAccount", ""},
    {Local, "Local", ""},
  )

  # The access details and targets for connecting to a Microsoft Azure
  # tenant, including the application registration used for authentication
  # and the subscriptions to target.
  class AzureConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Azure tenant.
    member tenant_id : ::String, "TenantId", required: true

    # **Required.**
    # The ID of the Azure application registration used for authentication.
    member application_id : ::String, "ApplicationId", required: true

    # The display name of the Azure tenant.
    member tenant_display_name : ::String, "TenantDisplayName"

    # The display name of the Azure application registration.
    member application_display_name : ::String, "ApplicationDisplayName"

    # The target Azure subscriptions for the cloud connector.
    member targets : AWS::SSM::ConfigurationTargets::Type, "Targets", converter: AWS::SSM::ConfigurationTargets

    define_shape_methods
  end

  # Information about an Azure subscription targeted by the cloud connector.
  class AzureSubscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Azure subscription.
    member id : ::String, "Id", required: true

    # The display name of the Azure subscription.
    member display_name : ::String, "DisplayName"

    define_shape_methods
  end

  # Defines the basic information about a patch baseline override.
  class BaselineOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The operating system rule used by the patch baseline override.
    member operating_system : (AWS::SSM::OperatingSystem | ::String), "OperatingSystem", converter: AWS::SSM::Converters::OperatingSystem

    member global_filters : AWS::SSM::PatchFilterGroup, "GlobalFilters"

    member approval_rules : AWS::SSM::PatchRuleGroup, "ApprovalRules"

    # A list of explicitly approved patches for the baseline.
    #
    # For information about accepted formats for lists of approved patches
    # and rejected patches, see [Package name formats for approved and
    # rejected patch
    # lists](https://docs.aws.amazon.com/systems-manager/latest/userguide/patch-manager-approved-rejected-package-name-formats.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member approved_patches : ::Array(::String), "ApprovedPatches"

    # Defines the compliance level for approved patches. When an approved
    # patch is reported as missing, this value describes the severity of the
    # compliance violation.
    member approved_patches_compliance_level : (AWS::SSM::PatchComplianceLevel | ::String), "ApprovedPatchesComplianceLevel", converter: AWS::SSM::Converters::PatchComplianceLevel

    # A list of explicitly rejected patches for the baseline.
    #
    # For information about accepted formats for lists of approved patches
    # and rejected patches, see [Package name formats for approved and
    # rejected patch
    # lists](https://docs.aws.amazon.com/systems-manager/latest/userguide/patch-manager-approved-rejected-package-name-formats.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member rejected_patches : ::Array(::String), "RejectedPatches"

    # The action for Patch Manager to take on patches included in the
    # `RejectedPackages` list. A patch can be allowed only if it is a
    # dependency of another package, or blocked entirely along with packages
    # that include it as a dependency.
    member rejected_patches_action : (AWS::SSM::PatchAction | ::String), "RejectedPatchesAction", converter: AWS::SSM::Converters::PatchAction

    # Indicates whether the list of approved patches includes non-security
    # updates that should be applied to the managed nodes. The default value
    # is `false`. Applies to Linux managed nodes only.
    member approved_patches_enable_non_security : ::Bool, "ApprovedPatchesEnableNonSecurity", default: false

    # Information about the patches to use to update the managed nodes,
    # including target operating systems and source repositories. Applies to
    # Linux managed nodes only.
    member sources : ::Array(AWS::SSM::PatchSource), "Sources"

    # Indicates whether managed nodes for which there are available
    # security-related patches that have not been approved by the baseline
    # are being defined as `COMPLIANT` or `NON_COMPLIANT`. This option is
    # specified when the `CreatePatchBaseline` or `UpdatePatchBaseline`
    # commands are run.
    #
    # Applies to Windows Server managed nodes only.
    member available_security_updates_compliance_status : (AWS::SSM::PatchComplianceStatus | ::String), "AvailableSecurityUpdatesComplianceStatus", converter: AWS::SSM::Converters::PatchComplianceStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " operating_system="
      @operating_system.inspect(io)
      io << ", global_filters="
      @global_filters.inspect(io)
      io << ", approval_rules="
      @approval_rules.inspect(io)
      io << ", approved_patches="
      @approved_patches.inspect(io)
      io << ", approved_patches_compliance_level="
      @approved_patches_compliance_level.inspect(io)
      io << ", rejected_patches="
      @rejected_patches.inspect(io)
      io << ", rejected_patches_action="
      @rejected_patches_action.inspect(io)
      io << ", approved_patches_enable_non_security="
      @approved_patches_enable_non_security.inspect(io)
      io << ", sources="
      io << "[REDACTED]"
      io << ", available_security_updates_compliance_status="
      @available_security_updates_compliance_status.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::CalendarState, CalendarState,
    {Open, "OPEN", ""},
    {Closed, "CLOSED", ""},
  )

  class CancelCommandRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the command you want to cancel.
    member command_id : ::String, "CommandId", required: true

    # (Optional) A list of managed node IDs on which you want to cancel the
    # command. If not provided, the command is canceled on every node on
    # which it was requested.
    member instance_ids : ::Array(::String), "InstanceIds"

    define_shape_methods
  end

  # Whether or not the command was successfully canceled. There is no
  # guarantee that a request can be canceled.
  class CancelCommandResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CancelMaintenanceWindowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window execution to stop.
    member window_execution_id : ::String, "WindowExecutionId", required: true

    define_shape_methods
  end

  class CancelMaintenanceWindowExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window execution that has been stopped.
    member window_execution_id : ::String, "WindowExecutionId"

    define_shape_methods
  end

  # The configuration that provides access details and targets for connecting
  # to a third-party cloud environment.
  module CloudConnectorConfiguration
    module Readers
      define_variant_readers(
        {as_azure_configuration, Variants::AzureConfiguration, AWS::SSM::AzureConfiguration},
        {as_gcp_configuration, Variants::GcpConfiguration, AWS::SSM::GcpConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The access details and targets for connecting to a Microsoft Azure
      # environment.
      class AzureConfiguration
        getter value : AWS::SSM::AzureConfiguration

        def initialize(@value : AWS::SSM::AzureConfiguration)
        end

        include Readers
        override_variant_reader(as_azure_configuration, AWS::SSM::AzureConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSM::AzureConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The access details and targets for connecting to a Google Cloud
      # Platform (GCP) environment.
      class GcpConfiguration
        getter value : AWS::SSM::GcpConfiguration

        def initialize(@value : AWS::SSM::GcpConfiguration)
        end

        include Readers
        override_variant_reader(as_gcp_configuration, AWS::SSM::GcpConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSM::GcpConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AzureConfiguration | Variants::GcpConfiguration | Unknown

    define_variant_factories(
      {azure_configuration, AzureConfiguration, AWS::SSM::AzureConfiguration},
      {gcp_configuration, GcpConfiguration, AWS::SSM::GcpConfiguration},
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
                 when "AzureConfiguration" then Variants::AzureConfiguration.new(pull)
                 when "GcpConfiguration"   then Variants::GcpConfiguration.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CloudConnectorConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CloudConnectorConfiguration",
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
              in Variants::AzureConfiguration then "AzureConfiguration"
              in Variants::GcpConfiguration   then "GcpConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSM::CloudConnectorConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::SSM::CloudConnectorConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSM::CloudConnectorConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSM::CloudConnectorConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSM::CloudConnectorConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # A filter for listing cloud connectors.
  class CloudConnectorFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the filter key.
    member filter_key : (AWS::SSM::CloudConnectorFilterKey | ::String), "FilterKey", converter: AWS::SSM::Converters::CloudConnectorFilterKey

    # The filter values. Valid values for each filter key are as follows:
    #
    # SubscriptionId
    #
    # The Azure subscription ID to filter by. To return only tenant-level
    # connectors, specify `NONE`.
    #
    # TenantId
    #
    # The Azure tenant ID to filter by. Filters the results to connectors
    # that target the specified tenant.
    #
    # ProjectId
    #
    # The Google Cloud Platform (GCP) project ID to filter by. Filters the
    # results to connectors that target the specified project.
    #
    # OrganizationId
    #
    # The GCP organization ID to filter by. Filters the results to
    # connectors that target the entire specified organization.
    #
    # You can't combine Azure filter keys (`SubscriptionId` and `TenantId`)
    # with GCP filter keys (`ProjectId` and `OrganizationId`) in the same
    # request.
    member filter_values : ::Array(::String), "FilterValues"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::CloudConnectorFilterKey, CloudConnectorFilterKey,
    {SubscriptionId, "SubscriptionId", ""},
    {TenantId, "TenantId", ""},
    {ProjectId, "ProjectId", ""},
    {OrganizationId, "OrganizationId", ""},
  )

  # Summary information about a cloud connector.
  class CloudConnectorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the cloud connector.
    member cloud_connector_id : ::String, "CloudConnectorId"

    # The friendly name of the cloud connector.
    member display_name : ::String, "DisplayName"

    # The description of the cloud connector.
    member description : ::String, "Description"

    # The ARN of the IAM role used by the cloud connector.
    member role_arn : ::String, "RoleArn"

    # The date and time the cloud connector was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the cloud connector was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The third-party cloud provider that the cloud connector connects to.
    # Valid values: `Azure` | `GCP`.
    member provider : (AWS::SSM::Provider | ::String), "Provider", converter: AWS::SSM::Converters::Provider

    # The ARN of the Amazon Web Services Config connector associated with
    # this cloud connector. This value is returned only if the cloud
    # connector was created with an Amazon Web Services Config connector.
    member config_connector_arn : ::String, "ConfigConnectorArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::CloudProvider, CloudProvider,
    {Aws, "AWS", ""},
    {Azure, "Azure", ""},
    {Gcp, "GCP", ""},
  )

  # Configuration options for sending command output to Amazon CloudWatch
  # Logs.
  class CloudWatchOutputConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the CloudWatch Logs log group where you want to send
    # command output. If you don't specify a group name, Amazon Web Services
    # Systems Manager automatically creates a log group for you. The log
    # group uses the following naming format:
    #
    # `aws/ssm/SystemsManagerDocumentName`
    member cloud_watch_log_group_name : ::String, "CloudWatchLogGroupName"

    # Enables Systems Manager to send command output to CloudWatch Logs.
    member cloud_watch_output_enabled : ::Bool, "CloudWatchOutputEnabled", default: false

    define_shape_methods
  end

  # Describes a command request.
  class Command
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for this command.
    member command_id : ::String, "CommandId"

    # The name of the document requested for execution.
    member document_name : ::String, "DocumentName"

    # The Systems Manager document (SSM document) version.
    member document_version : ::String, "DocumentVersion"

    # User-specified information about the command, such as a brief
    # description of what the command should do.
    member comment : ::String, "Comment"

    # If a command expires, it changes status to `DeliveryTimedOut` for all
    # invocations that have the status `InProgress`, `Pending`, or
    # `Delayed`. `ExpiresAfter` is calculated based on the total timeout for
    # the overall command. For more information, see [Understanding command
    # timeout
    # values](https://docs.aws.amazon.com/systems-manager/latest/userguide/monitor-commands.html?icmpid=docs_ec2_console#monitor-about-status-timeouts)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member expires_after : ::Time, "ExpiresAfter", converter: AWS::JSON::EpochSecondsConverter

    # The parameter values to be inserted in the document when running the
    # command.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # The managed node IDs against which this command was requested.
    member instance_ids : ::Array(::String), "InstanceIds"

    # An array of search criteria that targets managed nodes using a
    # Key,Value combination that you specify. Targets is required if you
    # don't provide one or more managed node IDs in the call.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The date and time the command was requested.
    member requested_date_time : ::Time, "RequestedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the command.
    member status : (AWS::SSM::CommandStatus | ::String), "Status", converter: AWS::SSM::Converters::CommandStatus

    # A detailed status of the command execution. `StatusDetails` includes
    # more information than `Status` because it includes states resulting
    # from error and concurrency control parameters. `StatusDetails` can
    # show different results than Status. For more information about these
    # statuses, see [Understanding command
    # statuses](https://docs.aws.amazon.com/systems-manager/latest/userguide/monitor-commands.html)
    # in the *Amazon Web Services Systems Manager User Guide*. StatusDetails
    # can be one of the following values:
    #
    # - Pending: The command hasn't been sent to any managed nodes.
    # - In Progress: The command has been sent to at least one managed node
    #   but hasn't reached a final state on all managed nodes.
    # - Success: The command successfully ran on all invocations. This is a
    #   terminal state.
    # - Delivery Timed Out: The value of MaxErrors or more command
    #   invocations shows a status of Delivery Timed Out. This is a terminal
    #   state.
    # - Execution Timed Out: The value of MaxErrors or more command
    #   invocations shows a status of Execution Timed Out. This is a
    #   terminal state.
    # - Failed: The value of MaxErrors or more command invocations shows a
    #   status of Failed. This is a terminal state.
    # - Incomplete: The command was attempted on all managed nodes and one
    #   or more invocations doesn't have a value of Success but not enough
    #   invocations failed for the status to be Failed. This is a terminal
    #   state.
    # - Cancelled: The command was terminated before it was completed. This
    #   is a terminal state.
    # - Rate Exceeded: The number of managed nodes targeted by the command
    #   exceeded the account limit for pending invocations. The system has
    #   canceled the command before running it on any managed node. This is
    #   a terminal state.
    # - Delayed: The system attempted to send the command to the managed
    #   node but wasn't successful. The system retries again.
    member status_details : ::String, "StatusDetails"

    # (Deprecated) You can no longer specify this parameter. The system
    # ignores it. Instead, Systems Manager automatically determines the
    # Amazon Web Services Region of the S3 bucket.
    member output_s3_region : ::String, "OutputS3Region"

    # The S3 bucket where the responses to the command executions should be
    # stored. This was requested when issuing the command.
    member output_s3_bucket_name : ::String, "OutputS3BucketName"

    # The S3 directory path inside the bucket where the responses to the
    # command executions should be stored. This was requested when issuing
    # the command.
    member output_s3_key_prefix : ::String, "OutputS3KeyPrefix"

    # The maximum number of managed nodes that are allowed to run the
    # command at the same time. You can specify a number of managed nodes,
    # such as 10, or a percentage of nodes, such as 10%. The default value
    # is 50. For more information about how to use `MaxConcurrency`, see
    # [Amazon Web Services Systems Manager Run
    # Command](https://docs.aws.amazon.com/systems-manager/latest/userguide/run-command.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member max_concurrency : ::String, "MaxConcurrency"

    # The maximum number of errors allowed before the system stops sending
    # the command to additional targets. You can specify a number of errors,
    # such as 10, or a percentage or errors, such as 10%. The default value
    # is `0`. For more information about how to use `MaxErrors`, see [Amazon
    # Web Services Systems Manager Run
    # Command](https://docs.aws.amazon.com/systems-manager/latest/userguide/run-command.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member max_errors : ::String, "MaxErrors"

    # The number of targets for the command.
    member target_count : ::Int32, "TargetCount", default: 0

    # The number of targets for which the command invocation reached a
    # terminal state. Terminal states include the following: Success,
    # Failed, Execution Timed Out, Delivery Timed Out, Cancelled,
    # Terminated, or Undeliverable.
    member completed_count : ::Int32, "CompletedCount", default: 0

    # The number of targets for which the status is Failed or Execution
    # Timed Out.
    member error_count : ::Int32, "ErrorCount", default: 0

    # The number of targets for which the status is Delivery Timed Out.
    member delivery_timed_out_count : ::Int32, "DeliveryTimedOutCount", default: 0

    # The Identity and Access Management (IAM) service role that Run
    # Command, a tool in Amazon Web Services Systems Manager, uses to act on
    # your behalf when sending notifications about command status changes.
    member service_role : ::String, "ServiceRole"

    # Configurations for sending notifications about command status changes.
    member notification_config : AWS::SSM::NotificationConfig, "NotificationConfig"

    # Amazon CloudWatch Logs information where you want Amazon Web Services
    # Systems Manager to send the command output.
    member cloud_watch_output_config : AWS::SSM::CloudWatchOutputConfig, "CloudWatchOutputConfig"

    # The `TimeoutSeconds` value specified for a command.
    member timeout_seconds : ::Int32, "TimeoutSeconds"

    # The details for the CloudWatch alarm applied to your command.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    # The CloudWatch alarm that was invoked by the command.
    member triggered_alarms : ::Array(AWS::SSM::AlarmStateInformation), "TriggeredAlarms"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " command_id="
      @command_id.inspect(io)
      io << ", document_name="
      @document_name.inspect(io)
      io << ", document_version="
      @document_version.inspect(io)
      io << ", comment="
      @comment.inspect(io)
      io << ", expires_after="
      @expires_after.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", instance_ids="
      @instance_ids.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", requested_date_time="
      @requested_date_time.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_details="
      @status_details.inspect(io)
      io << ", output_s3_region="
      @output_s3_region.inspect(io)
      io << ", output_s3_bucket_name="
      @output_s3_bucket_name.inspect(io)
      io << ", output_s3_key_prefix="
      @output_s3_key_prefix.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", target_count="
      @target_count.inspect(io)
      io << ", completed_count="
      @completed_count.inspect(io)
      io << ", error_count="
      @error_count.inspect(io)
      io << ", delivery_timed_out_count="
      @delivery_timed_out_count.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", notification_config="
      @notification_config.inspect(io)
      io << ", cloud_watch_output_config="
      @cloud_watch_output_config.inspect(io)
      io << ", timeout_seconds="
      @timeout_seconds.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ", triggered_alarms="
      @triggered_alarms.inspect(io)
      io << ">"
    end
  end

  # Describes a command filter.
  #
  # **Note:**
  #
  # A managed node ID can't be specified when a command status is `Pending`
  # because the command hasn't run on the node yet.
  class CommandFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    #
    # **Note:**
    #
    # The `ExecutionStage` filter can't be used with the
    # `ListCommandInvocations` operation, only with `ListCommands`.
    member key : (AWS::SSM::CommandFilterKey | ::String), "key", converter: AWS::SSM::Converters::CommandFilterKey, required: true

    # **Required.**
    # The filter value. Valid values for each filter key are as follows:
    #
    # - **InvokedAfter**: Specify a timestamp to limit your results. For
    #   example, specify `2024-07-07T00:00:00Z` to see a list of command
    #   executions occurring July 7, 2021, and later.
    # - **InvokedBefore**: Specify a timestamp to limit your results. For
    #   example, specify `2024-07-07T00:00:00Z` to see a list of command
    #   executions from before July 7, 2021.
    # - **Status**: Specify a valid command status to see a list of all
    #   command executions with that status. The status choices depend on
    #   the API you call. The status values you can specify for
    #   `ListCommands` are: `Pending`
    # - `InProgress`
    # - `Success`
    # - `Cancelled`
    # - `Failed`
    # - `TimedOut` (this includes both Delivery and Execution time outs)
    # - `AccessDenied`
    # - `DeliveryTimedOut`
    # - `ExecutionTimedOut`
    # - `Incomplete`
    # - `NoInstancesInTag`
    # - `LimitExceeded`
    #
    # The status values you can specify for `ListCommandInvocations` are:
    #
    # - `Pending`
    # - `InProgress`
    # - `Delayed`
    # - `Success`
    # - `Cancelled`
    # - `Failed`
    # - `TimedOut` (this includes both Delivery and Execution time outs)
    # - `AccessDenied`
    # - `DeliveryTimedOut`
    # - `ExecutionTimedOut`
    # - `Undeliverable`
    # - `InvalidPlatform`
    # - `Terminated`
    #
    # **DocumentName**: Specify name of the Amazon Web Services Systems
    # Manager document (SSM document) for which you want to see command
    # execution results. For example, specify `AWS-RunPatchBaseline` to see
    # command executions that used this SSM document to perform security
    # patching operations on managed nodes.
    #
    # **ExecutionStage**: Specify one of the following values
    # (`ListCommands` operations only):
    #
    # - `Executing`: Returns a list of command executions that are currently
    #   still running.
    # - `Complete`: Returns a list of command executions that have already
    #   completed.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::CommandFilterKey, CommandFilterKey,
    {InvokedAfter, "InvokedAfter", ""},
    {InvokedBefore, "InvokedBefore", ""},
    {Status, "Status", ""},
    {ExecutionStage, "ExecutionStage", ""},
    {DocumentName, "DocumentName", ""},
  )

  # An invocation is a copy of a command sent to a specific managed node. A
  # command can apply to one or more managed nodes. A command invocation
  # applies to one managed node. For example, if a user runs `SendCommand`
  # against three managed nodes, then a command invocation is created for
  # each requested managed node ID. A command invocation returns status and
  # detail information about a command you ran.
  class CommandInvocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The command against which this invocation was requested.
    member command_id : ::String, "CommandId"

    # The managed node ID in which this invocation was requested.
    member instance_id : ::String, "InstanceId"

    # The fully qualified host name of the managed node.
    member instance_name : ::String, "InstanceName"

    # User-specified information about the command, such as a brief
    # description of what the command should do.
    member comment : ::String, "Comment"

    # The document name that was requested for execution.
    member document_name : ::String, "DocumentName"

    # The Systems Manager document (SSM document) version.
    member document_version : ::String, "DocumentVersion"

    # The time and date the request was sent to this managed node.
    member requested_date_time : ::Time, "RequestedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Whether or not the invocation succeeded, failed, or is pending.
    member status : (AWS::SSM::CommandInvocationStatus | ::String), "Status", converter: AWS::SSM::Converters::CommandInvocationStatus

    # A detailed status of the command execution for each invocation (each
    # managed node targeted by the command). StatusDetails includes more
    # information than Status because it includes states resulting from
    # error and concurrency control parameters. StatusDetails can show
    # different results than Status. For more information about these
    # statuses, see [Understanding command
    # statuses](https://docs.aws.amazon.com/systems-manager/latest/userguide/monitor-commands.html)
    # in the *Amazon Web Services Systems Manager User Guide*. StatusDetails
    # can be one of the following values:
    #
    # - Pending: The command hasn't been sent to the managed node.
    # - In Progress: The command has been sent to the managed node but
    #   hasn't reached a terminal state.
    # - Success: The execution of the command or plugin was successfully
    #   completed. This is a terminal state.
    # - Delivery Timed Out: The command wasn't delivered to the managed node
    #   before the delivery timeout expired. Delivery timeouts don't count
    #   against the parent command's `MaxErrors` limit, but they do
    #   contribute to whether the parent command status is Success or
    #   Incomplete. This is a terminal state.
    # - Execution Timed Out: Command execution started on the managed node,
    #   but the execution wasn't complete before the execution timeout
    #   expired. Execution timeouts count against the `MaxErrors` limit of
    #   the parent command. This is a terminal state.
    # - Failed: The command wasn't successful on the managed node. For a
    #   plugin, this indicates that the result code wasn't zero. For a
    #   command invocation, this indicates that the result code for one or
    #   more plugins wasn't zero. Invocation failures count against the
    #   `MaxErrors` limit of the parent command. This is a terminal state.
    # - Cancelled: The command was terminated before it was completed. This
    #   is a terminal state.
    # - Undeliverable: The command can't be delivered to the managed node.
    #   The managed node might not exist or might not be responding.
    #   Undeliverable invocations don't count against the parent command's
    #   MaxErrors limit and don't contribute to whether the parent command
    #   status is Success or Incomplete. This is a terminal state.
    # - Terminated: The parent command exceeded its MaxErrors limit and
    #   subsequent command invocations were canceled by the system. This is
    #   a terminal state.
    # - Delayed: The system attempted to send the command to the managed
    #   node but wasn't successful. The system retries again.
    member status_details : ::String, "StatusDetails"

    # Gets the trace output sent by the agent.
    member trace_output : ::String, "TraceOutput"

    # The URL to the plugin's StdOut file in Amazon Simple Storage Service
    # (Amazon S3), if the S3 bucket was defined for the parent command. For
    # an invocation, `StandardOutputUrl` is populated if there is just one
    # plugin defined for the command, and the S3 bucket was defined for the
    # command.
    member standard_output_url : ::String, "StandardOutputUrl"

    # The URL to the plugin's StdErr file in Amazon Simple Storage Service
    # (Amazon S3), if the S3 bucket was defined for the parent command. For
    # an invocation, `StandardErrorUrl` is populated if there is just one
    # plugin defined for the command, and the S3 bucket was defined for the
    # command.
    member standard_error_url : ::String, "StandardErrorUrl"

    # Plugins processed by the command.
    member command_plugins : ::Array(AWS::SSM::CommandPlugin), "CommandPlugins"

    # The Identity and Access Management (IAM) service role that Run
    # Command, a tool in Amazon Web Services Systems Manager, uses to act on
    # your behalf when sending notifications about command status changes on
    # a per managed node basis.
    member service_role : ::String, "ServiceRole"

    # Configurations for sending notifications about command status changes
    # on a per managed node basis.
    member notification_config : AWS::SSM::NotificationConfig, "NotificationConfig"

    # Amazon CloudWatch Logs information where you want Amazon Web Services
    # Systems Manager to send the command output.
    member cloud_watch_output_config : AWS::SSM::CloudWatchOutputConfig, "CloudWatchOutputConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::CommandInvocationStatus, CommandInvocationStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Delayed, "Delayed", ""},
    {Success, "Success", ""},
    {Cancelled, "Cancelled", ""},
    {TimedOut, "TimedOut", ""},
    {Failed, "Failed", ""},
    {Cancelling, "Cancelling", ""},
  )

  # Describes plugin details.
  class CommandPlugin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the plugin. Must be one of the following:
    # `aws:updateAgent`, `aws:domainjoin`, `aws:applications`,
    # `aws:runPowerShellScript`, `aws:psmodule`, `aws:cloudWatch`,
    # `aws:runShellScript`, or `aws:updateSSMAgent`.
    member name : ::String, "Name"

    # The status of this plugin. You can run a document with multiple
    # plugins.
    member status : (AWS::SSM::CommandPluginStatus | ::String), "Status", converter: AWS::SSM::Converters::CommandPluginStatus

    # A detailed status of the plugin execution. `StatusDetails` includes
    # more information than Status because it includes states resulting from
    # error and concurrency control parameters. StatusDetails can show
    # different results than Status. For more information about these
    # statuses, see [Understanding command
    # statuses](https://docs.aws.amazon.com/systems-manager/latest/userguide/monitor-commands.html)
    # in the *Amazon Web Services Systems Manager User Guide*. StatusDetails
    # can be one of the following values:
    #
    # - Pending: The command hasn't been sent to the managed node.
    # - In Progress: The command has been sent to the managed node but
    #   hasn't reached a terminal state.
    # - Success: The execution of the command or plugin was successfully
    #   completed. This is a terminal state.
    # - Delivery Timed Out: The command wasn't delivered to the managed node
    #   before the delivery timeout expired. Delivery timeouts don't count
    #   against the parent command's `MaxErrors` limit, but they do
    #   contribute to whether the parent command status is Success or
    #   Incomplete. This is a terminal state.
    # - Execution Timed Out: Command execution started on the managed node,
    #   but the execution wasn't complete before the execution timeout
    #   expired. Execution timeouts count against the `MaxErrors` limit of
    #   the parent command. This is a terminal state.
    # - Failed: The command wasn't successful on the managed node. For a
    #   plugin, this indicates that the result code wasn't zero. For a
    #   command invocation, this indicates that the result code for one or
    #   more plugins wasn't zero. Invocation failures count against the
    #   MaxErrors limit of the parent command. This is a terminal state.
    # - Cancelled: The command was terminated before it was completed. This
    #   is a terminal state.
    # - Undeliverable: The command can't be delivered to the managed node.
    #   The managed node might not exist, or it might not be responding.
    #   Undeliverable invocations don't count against the parent command's
    #   MaxErrors limit, and they don't contribute to whether the parent
    #   command status is Success or Incomplete. This is a terminal state.
    # - Terminated: The parent command exceeded its MaxErrors limit and
    #   subsequent command invocations were canceled by the system. This is
    #   a terminal state.
    member status_details : ::String, "StatusDetails"

    # A numeric response code generated after running the plugin.
    member response_code : ::Int32, "ResponseCode", default: 0

    # The time the plugin started running.
    member response_start_date_time : ::Time, "ResponseStartDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the plugin stopped running. Could stop prematurely if, for
    # example, a cancel command was sent.
    member response_finish_date_time : ::Time, "ResponseFinishDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Output of the plugin execution.
    member output : ::String, "Output"

    # The URL for the complete text written by the plugin to stdout in
    # Amazon S3. If the S3 bucket for the command wasn't specified, then
    # this string is empty.
    member standard_output_url : ::String, "StandardOutputUrl"

    # The URL for the complete text written by the plugin to stderr. If
    # execution isn't yet complete, then this string is empty.
    member standard_error_url : ::String, "StandardErrorUrl"

    # (Deprecated) You can no longer specify this parameter. The system
    # ignores it. Instead, Amazon Web Services Systems Manager automatically
    # determines the S3 bucket region.
    member output_s3_region : ::String, "OutputS3Region"

    # The S3 bucket where the responses to the command executions should be
    # stored. This was requested when issuing the command. For example, in
    # the following response:
    #
    # `amzn-s3-demo-bucket/my-prefix/i-02573cafcfEXAMPLE/awsrunShellScript`
    #
    # `amzn-s3-demo-bucket` is the name of the S3 bucket;
    #
    # `my-prefix` is the name of the S3 prefix;
    #
    # `i-02573cafcfEXAMPLE` is the managed node ID;
    #
    # `awsrunShellScript` is the name of the plugin.
    member output_s3_bucket_name : ::String, "OutputS3BucketName"

    # The S3 directory path inside the bucket where the responses to the
    # command executions should be stored. This was requested when issuing
    # the command. For example, in the following response:
    #
    # `amzn-s3-demo-bucket/my-prefix/i-02573cafcfEXAMPLE/awsrunShellScript`
    #
    # `amzn-s3-demo-bucket` is the name of the S3 bucket;
    #
    # `my-prefix` is the name of the S3 prefix;
    #
    # `i-02573cafcfEXAMPLE` is the managed node ID;
    #
    # `awsrunShellScript` is the name of the plugin.
    member output_s3_key_prefix : ::String, "OutputS3KeyPrefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::CommandPluginStatus, CommandPluginStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Success, "Success", ""},
    {TimedOut, "TimedOut", ""},
    {Cancelled, "Cancelled", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::CommandStatus, CommandStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Success, "Success", ""},
    {Cancelled, "Cancelled", ""},
    {Failed, "Failed", ""},
    {TimedOut, "TimedOut", ""},
    {Cancelling, "Cancelling", ""},
  )

  # A summary of the call execution that includes an execution ID, the type
  # of execution (for example, `Command`), and the date/time of the
  # execution using a datetime object that is saved in the following format:
  # `yyyy-MM-dd'T'HH:mm:ss'Z'`
  class ComplianceExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time the execution ran as a datetime object that is saved in the
    # following format: `yyyy-MM-dd'T'HH:mm:ss'Z'`
    #
    # **Important:**
    #
    # For State Manager associations, this timestamp represents when the
    # compliance status was captured and reported by the Systems Manager
    # service, not when the underlying association was actually executed on
    # the managed node. To track actual association execution times, use the
    # DescribeAssociationExecutionTargets command or check the association
    # execution history in the Systems Manager console.
    member execution_time : ::Time, "ExecutionTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An ID created by the system when `PutComplianceItems` was called. For
    # example, `CommandID` is a valid execution ID. You can use this ID in
    # subsequent calls.
    member execution_id : ::String, "ExecutionId"

    # The type of execution. For example, `Command` is a valid execution
    # type.
    member execution_type : ::String, "ExecutionType"

    define_shape_methods
  end

  # Information about the compliance as defined by the resource type. For
  # example, for a patch resource type, `Items` includes information about
  # the PatchSeverity, Classification, and so on.
  class ComplianceItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The compliance type. For example, Association (for a State Manager
    # association), Patch, or Custom:`string` are all valid compliance
    # types.
    member compliance_type : ::String, "ComplianceType"

    # The type of resource. `ManagedInstance` is currently the only
    # supported resource type.
    member resource_type : ::String, "ResourceType"

    # An ID for the resource. For a managed node, this is the node ID.
    member resource_id : ::String, "ResourceId"

    # An ID for the compliance item. For example, if the compliance item is
    # a Windows patch, the ID could be the number of the KB article; for
    # example: KB4010320.
    member id : ::String, "Id"

    # A title for the compliance item. For example, if the compliance item
    # is a Windows patch, the title could be the title of the KB article for
    # the patch; for example: Security Update for Active Directory
    # Federation Services.
    member title : ::String, "Title"

    # The status of the compliance item. An item is either COMPLIANT,
    # NON_COMPLIANT, or an empty string (for Windows patches that aren't
    # applicable).
    member status : (AWS::SSM::ComplianceStatus | ::String), "Status", converter: AWS::SSM::Converters::ComplianceStatus

    # The severity of the compliance status. Severity can be one of the
    # following: Critical, High, Medium, Low, Informational, Unspecified.
    member severity : (AWS::SSM::ComplianceSeverity | ::String), "Severity", converter: AWS::SSM::Converters::ComplianceSeverity

    # A summary for the compliance item. The summary includes an execution
    # ID, the execution type (for example, command), and the execution time.
    #
    # **Important:**
    #
    # For State Manager associations, the `ExecutionTime` value represents
    # when the compliance status was captured and aggregated by the Systems
    # Manager service, not necessarily when the underlying association was
    # executed on the managed node. State Manager updates compliance status
    # for all associations on an instance whenever any association executes,
    # which means multiple associations may show the same execution time
    # even if they were executed at different times.
    member execution_summary : AWS::SSM::ComplianceExecutionSummary, "ExecutionSummary"

    # A "Key": "Value" tag combination for the compliance item.
    member details : ::Hash(::String, ::String), "Details"

    define_shape_methods
  end

  # Information about a compliance item.
  class ComplianceItemEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The severity of the compliance status. Severity can be one of the
    # following: Critical, High, Medium, Low, Informational, Unspecified.
    member severity : (AWS::SSM::ComplianceSeverity | ::String), "Severity", converter: AWS::SSM::Converters::ComplianceSeverity, required: true

    # **Required.**
    # The status of the compliance item. An item is either COMPLIANT or
    # NON_COMPLIANT.
    member status : (AWS::SSM::ComplianceStatus | ::String), "Status", converter: AWS::SSM::Converters::ComplianceStatus, required: true

    # The compliance item ID. For example, if the compliance item is a
    # Windows patch, the ID could be the number of the KB article.
    member id : ::String, "Id"

    # The title of the compliance item. For example, if the compliance item
    # is a Windows patch, the title could be the title of the KB article for
    # the patch; for example: Security Update for Active Directory
    # Federation Services.
    member title : ::String, "Title"

    # A "Key": "Value" tag combination for the compliance item.
    member details : ::Hash(::String, ::String), "Details"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ComplianceQueryOperatorType, ComplianceQueryOperatorType,
    {Equal, "EQUAL", ""},
    {NotEqual, "NOT_EQUAL", ""},
    {BeginWith, "BEGIN_WITH", ""},
    {LessThan, "LESS_THAN", ""},
    {GreaterThan, "GREATER_THAN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::ComplianceSeverity, ComplianceSeverity,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {Informational, "INFORMATIONAL", ""},
    {Unspecified, "UNSPECIFIED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::ComplianceStatus, ComplianceStatus,
    {Compliant, "COMPLIANT", ""},
    {NonCompliant, "NON_COMPLIANT", ""},
  )

  # One or more filters. Use a filter to return a more specific list of
  # results.
  class ComplianceStringFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the filter.
    member key : ::String, "Key"

    # The value for which to search.
    member values : ::Array(::String), "Values"

    # The type of comparison that should be performed for the value: Equal,
    # NotEqual, BeginWith, LessThan, or GreaterThan.
    member type_ : (AWS::SSM::ComplianceQueryOperatorType | ::String), "Type", converter: AWS::SSM::Converters::ComplianceQueryOperatorType

    define_shape_methods
  end

  # A summary of compliance information by compliance type.
  class ComplianceSummaryItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of compliance item. For example, the compliance type can be
    # Association, Patch, or Custom:string.
    member compliance_type : ::String, "ComplianceType"

    # A list of COMPLIANT items for the specified compliance type.
    member compliant_summary : AWS::SSM::CompliantSummary, "CompliantSummary"

    # A list of NON_COMPLIANT items for the specified compliance type.
    member non_compliant_summary : AWS::SSM::NonCompliantSummary, "NonCompliantSummary"

    define_shape_methods
  end

  struct ComplianceTypeCountLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You specified too many custom compliance types. You can specify a
  # maximum of 10 different types.
  class ComplianceTypeCountLimitExceededException < ServiceError
    json_error ComplianceTypeCountLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ComplianceUploadType, ComplianceUploadType,
    {Complete, "COMPLETE", ""},
    {Partial, "PARTIAL", ""},
  )

  # A summary of resources that are compliant. The summary is organized
  # according to the resource count for each compliance type.
  class CompliantSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of resources that are compliant.
    member compliant_count : ::Int32, "CompliantCount", default: 0

    # A summary of the compliance severity by compliance type.
    member severity_summary : AWS::SSM::SeveritySummary, "SeveritySummary"

    define_shape_methods
  end

  # The target resources in the third-party cloud environment.
  module ConfigurationTargets
    module Readers
      define_variant_readers(
        {as_subscriptions, Variants::Subscriptions, ::Array(AWS::SSM::AzureSubscription)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of Azure subscriptions to target.
      class Subscriptions
        getter value : ::Array(AWS::SSM::AzureSubscription)

        def initialize(@value : ::Array(AWS::SSM::AzureSubscription))
        end

        include Readers
        override_variant_reader(as_subscriptions, ::Array(AWS::SSM::AzureSubscription))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::SSM::AzureSubscription
          pull.read_array { arr << AWS::SSM::AzureSubscription.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Subscriptions | Unknown

    define_variant_factories(
      {subscriptions, Subscriptions, ::Array(AWS::SSM::AzureSubscription)},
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
                 when "Subscriptions" then Variants::Subscriptions.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConfigurationTargets",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConfigurationTargets",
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
              in Variants::Subscriptions then "Subscriptions"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSM::ConfigurationTargets::Unknown"))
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
        pull.read_array { arr << ::AWS::SSM::ConfigurationTargets.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSM::ConfigurationTargets.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSM::ConfigurationTargets.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSM::ConfigurationTargets.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An error occurred because of a conflict with a concurrent request or the
  # current state of the resource. Retry your request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ConnectionStatus, ConnectionStatus,
    {Connected, "connected", ""},
    {NotConnected, "notconnected", ""},
  )

  class CreateActivationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-defined description of the resource that you want to register
    # with Systems Manager.
    #
    # **Important:**
    #
    # Don't enter personally identifiable information in this field.
    member description : ::String, "Description"

    # The name of the registered, managed node as it will appear in the
    # Amazon Web Services Systems Manager console or when you use the Amazon
    # Web Services command line tools to list Systems Manager resources.
    #
    # **Important:**
    #
    # Don't enter personally identifiable information in this field.
    member default_instance_name : ::String, "DefaultInstanceName"

    # **Required.**
    # The name of the Identity and Access Management (IAM) role that you
    # want to assign to the managed node. This IAM role must provide
    # AssumeRole permissions for the Amazon Web Services Systems Manager
    # service principal `ssm.amazonaws.com`. For more information, see
    # [Create the IAM service role required for Systems Manager in a hybrid
    # and multicloud
    # environments](https://docs.aws.amazon.com/systems-manager/latest/userguide/hybrid-multicloud-service-role.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # **Note:**
    #
    # You can't specify an IAM service-linked role for this parameter. You
    # must create a unique role.
    member iam_role : ::String, "IamRole", required: true

    # Specify the maximum number of managed nodes you want to register. The
    # default value is `1`.
    member registration_limit : ::Int32, "RegistrationLimit"

    # The date by which this activation request should expire, in timestamp
    # format, such as "2024-07-07T00:00:00". You can specify a date up to 30
    # days in advance. If you don't provide an expiration date, the
    # activation code expires in 24 hours.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::EpochSecondsConverter

    # Optional metadata that you assign to a resource. Tags enable you to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment. For example, you might want to tag an activation to
    # identify which servers or virtual machines (VMs) in your on-premises
    # environment you intend to activate. In this case, you could specify
    # the following key-value pairs:
    #
    # - `Key=OS,Value=Windows`
    # - `Key=Environment,Value=Production`
    #
    # **Important:**
    #
    # When you install SSM Agent on your on-premises servers and VMs, you
    # specify an activation ID and code. When you specify the activation ID
    # and code, tags assigned to the activation are automatically applied to
    # the on-premises servers or VMs.
    #
    # You can't add tags to or delete tags from an existing activation. You
    # can tag your on-premises servers, edge devices, and VMs after they
    # connect to Systems Manager for the first time and are assigned a
    # managed node ID. This means they are listed in the Amazon Web Services
    # Systems Manager console with an ID that is prefixed with "mi-". For
    # information about how to add tags to your managed nodes, see
    # AddTagsToResource. For information about how to remove tags from your
    # managed nodes, see RemoveTagsFromResource.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    # Reserved for internal use.
    member registration_metadata : ::Array(AWS::SSM::RegistrationMetadataItem), "RegistrationMetadata"

    define_shape_methods
  end

  class CreateActivationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID number generated by the system when it processed the
    # activation. The activation ID functions like a user name.
    member activation_id : ::String, "ActivationId"

    # The code the system generates when it processes the activation. The
    # activation code functions like a password to validate the activation
    # ID.
    member activation_code : ::String, "ActivationCode"

    define_shape_methods
  end

  class CreateAssociationBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more associations.
    member entries : ::Array(AWS::SSM::CreateAssociationBatchRequestEntry), "Entries", required: true

    # A role used by association to take actions on your behalf. State
    # Manager will assume this role and call required APIs when dispatching
    # configurations to nodes. If not specified, [service-linked role for
    # Systems
    # Manager](https://docs.aws.amazon.com/systems-manager/latest/userguide/using-service-linked-roles.html)
    # will be used by default.
    #
    # **Note:**
    #
    # It is recommended that you define a custom IAM role so that you have
    # full control of the permissions that State Manager has when taking
    # actions on your behalf.
    #
    # Service-linked role support in State Manager is being phased out.
    # Associations relying on service-linked role may require updates in the
    # future to continue functioning properly.
    member association_dispatch_assume_role : ::String, "AssociationDispatchAssumeRole"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entries="
      io << "[REDACTED]"
      io << ", association_dispatch_assume_role="
      @association_dispatch_assume_role.inspect(io)
      io << ">"
    end
  end

  # Describes the association of a Amazon Web Services Systems Manager
  # document (SSM document) and a managed node.
  class CreateAssociationBatchRequestEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the SSM document that contains the configuration
    # information for the managed node. You can specify Command or
    # Automation runbooks.
    #
    # You can specify Amazon Web Services-predefined documents, documents
    # you created, or a document that is shared with you from another
    # account.
    #
    # For SSM documents that are shared with you from other Amazon Web
    # Services accounts, you must specify the complete SSM document ARN, in
    # the following format:
    #
    # `arn:aws:ssm:region:account-id:document/document-name`
    #
    # For example:
    #
    # `arn:aws:ssm:us-east-2:12345678912:document/My-Shared-Document`
    #
    # For Amazon Web Services-predefined documents and SSM documents you
    # created in your account, you only need to specify the document name.
    # For example, `AWS-ApplyPatchBaseline` or `My-Document`.
    member name : ::String, "Name", required: true

    # The managed node ID.
    #
    # **Note:**
    #
    # `InstanceId` has been deprecated. To specify a managed node ID for an
    # association, use the `Targets` parameter. Requests that include the
    # parameter `InstanceID` with Systems Manager documents (SSM documents)
    # that use schema version 2.0 or later will fail. In addition, if you
    # use the parameter `InstanceId`, you can't use the parameters
    # `AssociationName`, `DocumentVersion`, `MaxErrors`, `MaxConcurrency`,
    # `OutputLocation`, or `ScheduleExpression`. To use these parameters,
    # you must use the `Targets` parameter.
    member instance_id : ::String, "InstanceId"

    # A description of the parameters for a document.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # Specify the target for the association. This target is required for
    # associations that use an Automation runbook and target resources by
    # using rate controls. Automation is a tool in Amazon Web Services
    # Systems Manager.
    member automation_target_parameter_name : ::String, "AutomationTargetParameterName"

    # The document version.
    member document_version : ::String, "DocumentVersion"

    # The managed nodes targeted by the request.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # A cron expression that specifies a schedule when the association runs.
    member schedule_expression : ::String, "ScheduleExpression"

    # An S3 bucket where you want to store the results of this request.
    member output_location : AWS::SSM::InstanceAssociationOutputLocation, "OutputLocation"

    # Specify a descriptive name for the association.
    member association_name : ::String, "AssociationName"

    # The number of errors that are allowed before the system stops sending
    # requests to run the association on additional targets. You can specify
    # either an absolute number of errors, for example 10, or a percentage
    # of the target set, for example 10%. If you specify 3, for example, the
    # system stops sending requests when the fourth error is received. If
    # you specify 0, then the system stops sending requests after the first
    # error is returned. If you run an association on 50 managed nodes and
    # set `MaxError` to 10%, then the system stops sending the request when
    # the sixth error is received.
    #
    # Executions that are already running an association when `MaxErrors` is
    # reached are allowed to complete, but some of these executions may fail
    # as well. If you need to ensure that there won't be more than
    # max-errors failed executions, set `MaxConcurrency` to 1 so that
    # executions proceed one at a time.
    member max_errors : ::String, "MaxErrors"

    # The maximum number of targets allowed to run the association at the
    # same time. You can specify a number, for example 10, or a percentage
    # of the target set, for example 10%. The default value is 100%, which
    # means all targets run the association at the same time.
    #
    # If a new managed node starts and attempts to run an association while
    # Systems Manager is running `MaxConcurrency` associations, the
    # association is allowed to run. During the next association interval,
    # the new managed node will process its association within the limit
    # specified for `MaxConcurrency`.
    member max_concurrency : ::String, "MaxConcurrency"

    # The severity level to assign to the association.
    member compliance_severity : (AWS::SSM::AssociationComplianceSeverity | ::String), "ComplianceSeverity", converter: AWS::SSM::Converters::AssociationComplianceSeverity

    # The mode for generating association compliance. You can specify `AUTO`
    # or `MANUAL`. In `AUTO` mode, the system uses the status of the
    # association execution to determine the compliance status. If the
    # association execution runs successfully, then the association is
    # `COMPLIANT`. If the association execution doesn't run successfully,
    # the association is `NON-COMPLIANT`.
    #
    # In `MANUAL` mode, you must specify the `AssociationId` as a parameter
    # for the PutComplianceItems API operation. In this case, compliance
    # data isn't managed by State Manager, a tool in Amazon Web Services
    # Systems Manager. It is managed by your direct call to the
    # PutComplianceItems API operation.
    #
    # By default, all associations use `AUTO` mode.
    member sync_compliance : (AWS::SSM::AssociationSyncCompliance | ::String), "SyncCompliance", converter: AWS::SSM::Converters::AssociationSyncCompliance

    # By default, when you create a new association, the system runs it
    # immediately after it is created and then according to the schedule you
    # specified and when target changes are detected. Specify `true` for
    # `ApplyOnlyAtCronInterval` if you want the association to run only
    # according to the schedule you specified.
    #
    # For more information, see [Understanding when associations are applied
    # to
    # resources](https://docs.aws.amazon.com/systems-manager/latest/userguide/state-manager-about.html#state-manager-about-scheduling)
    # and [>About target updates with Automation
    # runbooks](https://docs.aws.amazon.com/systems-manager/latest/userguide/state-manager-about.html#runbook-target-updates)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # This parameter isn't supported for rate expressions.
    member apply_only_at_cron_interval : ::Bool, "ApplyOnlyAtCronInterval", default: false

    # The names or Amazon Resource Names (ARNs) of the Change Calendar type
    # documents your associations are gated under. The associations only run
    # when that Change Calendar is open. For more information, see [Amazon
    # Web Services Systems Manager Change
    # Calendar](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-change-calendar)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member calendar_names : ::Array(::String), "CalendarNames"

    # Use this action to create an association in multiple Regions and
    # multiple accounts.
    member target_locations : ::Array(AWS::SSM::TargetLocation), "TargetLocations"

    # Number of days to wait after the scheduled day to run an association.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # The number of hours the association can run before it is canceled.
    # Duration applies to associations that are currently running, and any
    # pending and in progress commands on all targets. If a target was taken
    # offline for the association to run, it is made available again
    # immediately, without a reboot.
    #
    # The `Duration` parameter applies only when both these conditions are
    # true:
    #
    # - The association for which you specify a duration is cancelable
    #   according to the parameters of the SSM command document or
    #   Automation runbook associated with this execution.
    # - The command specifies the `ApplyOnlyAtCronInterval` parameter, which
    #   means that the association doesn't run immediately after it is
    #   created, but only according to the specified schedule.
    member duration : ::Int32, "Duration"

    # A key-value mapping of document parameters to target resources. Both
    # Targets and TargetMaps can't be specified together.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", automation_target_parameter_name="
      @automation_target_parameter_name.inspect(io)
      io << ", document_version="
      @document_version.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", schedule_expression="
      @schedule_expression.inspect(io)
      io << ", output_location="
      @output_location.inspect(io)
      io << ", association_name="
      @association_name.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", compliance_severity="
      @compliance_severity.inspect(io)
      io << ", sync_compliance="
      @sync_compliance.inspect(io)
      io << ", apply_only_at_cron_interval="
      @apply_only_at_cron_interval.inspect(io)
      io << ", calendar_names="
      @calendar_names.inspect(io)
      io << ", target_locations="
      @target_locations.inspect(io)
      io << ", schedule_offset="
      @schedule_offset.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", target_maps="
      @target_maps.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ">"
    end
  end

  class CreateAssociationBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the associations that succeeded.
    member successful : ::Array(AWS::SSM::AssociationDescription), "Successful"

    # Information about the associations that failed.
    member failed : ::Array(AWS::SSM::FailedCreateAssociation), "Failed"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " successful="
      io << "[REDACTED]"
      io << ", failed="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the SSM Command document or Automation runbook that
    # contains the configuration information for the managed node.
    #
    # You can specify Amazon Web Services-predefined documents, documents
    # you created, or a document that is shared with you from another Amazon
    # Web Services account.
    #
    # For Systems Manager documents (SSM documents) that are shared with you
    # from other Amazon Web Services accounts, you must specify the complete
    # SSM document ARN, in the following format:
    #
    # `arn:partition:ssm:region:account-id:document/document-name`
    #
    # For example:
    #
    # `arn:aws:ssm:us-east-2:12345678912:document/My-Shared-Document`
    #
    # For Amazon Web Services-predefined documents and SSM documents you
    # created in your account, you only need to specify the document name.
    # For example, `AWS-ApplyPatchBaseline` or `My-Document`.
    member name : ::String, "Name", required: true

    # The document version you want to associate with the targets. Can be a
    # specific version or the default version.
    #
    # **Important:**
    #
    # State Manager doesn't support running associations that use a new
    # version of a document if that document is shared from another account.
    # State Manager always runs the `default` version of a document if
    # shared from another account, even though the Systems Manager console
    # shows that a new version was processed. If you want to run an
    # association using a new version of a document shared form another
    # account, you must set the document version to `default`.
    member document_version : ::String, "DocumentVersion"

    # The managed node ID.
    #
    # **Note:**
    #
    # `InstanceId` has been deprecated. To specify a managed node ID for an
    # association, use the `Targets` parameter. Requests that include the
    # parameter `InstanceID` with Systems Manager documents (SSM documents)
    # that use schema version 2.0 or later will fail. In addition, if you
    # use the parameter `InstanceId`, you can't use the parameters
    # `AssociationName`, `DocumentVersion`, `MaxErrors`, `MaxConcurrency`,
    # `OutputLocation`, or `ScheduleExpression`. To use these parameters,
    # you must use the `Targets` parameter.
    member instance_id : ::String, "InstanceId"

    # The parameters for the runtime configuration of the document.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # The targets for the association. You can target managed nodes by using
    # tags, Amazon Web Services resource groups, all managed nodes in an
    # Amazon Web Services account, or individual managed node IDs. You can
    # target all managed nodes in an Amazon Web Services account by
    # specifying the `InstanceIds` key with a value of `*`. For more
    # information about choosing targets for an association, see
    # [Understanding targets and rate controls in State Manager
    # associations](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-state-manager-targets-and-rate-controls.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # A cron expression when the association will be applied to the targets.
    member schedule_expression : ::String, "ScheduleExpression"

    # An Amazon Simple Storage Service (Amazon S3) bucket where you want to
    # store the output details of the request.
    member output_location : AWS::SSM::InstanceAssociationOutputLocation, "OutputLocation"

    # Specify a descriptive name for the association.
    member association_name : ::String, "AssociationName"

    # Choose the parameter that will define how your automation will branch
    # out. This target is required for associations that use an Automation
    # runbook and target resources by using rate controls. Automation is a
    # tool in Amazon Web Services Systems Manager.
    member automation_target_parameter_name : ::String, "AutomationTargetParameterName"

    # The number of errors that are allowed before the system stops sending
    # requests to run the association on additional targets. You can specify
    # either an absolute number of errors, for example 10, or a percentage
    # of the target set, for example 10%. If you specify 3, for example, the
    # system stops sending requests when the fourth error is received. If
    # you specify 0, then the system stops sending requests after the first
    # error is returned. If you run an association on 50 managed nodes and
    # set `MaxError` to 10%, then the system stops sending the request when
    # the sixth error is received.
    #
    # Executions that are already running an association when `MaxErrors` is
    # reached are allowed to complete, but some of these executions may fail
    # as well. If you need to ensure that there won't be more than
    # max-errors failed executions, set `MaxConcurrency` to 1 so that
    # executions proceed one at a time.
    member max_errors : ::String, "MaxErrors"

    # The maximum number of targets allowed to run the association at the
    # same time. You can specify a number, for example 10, or a percentage
    # of the target set, for example 10%. The default value is 100%, which
    # means all targets run the association at the same time.
    #
    # If a new managed node starts and attempts to run an association while
    # Systems Manager is running `MaxConcurrency` associations, the
    # association is allowed to run. During the next association interval,
    # the new managed node will process its association within the limit
    # specified for `MaxConcurrency`.
    member max_concurrency : ::String, "MaxConcurrency"

    # The severity level to assign to the association.
    member compliance_severity : (AWS::SSM::AssociationComplianceSeverity | ::String), "ComplianceSeverity", converter: AWS::SSM::Converters::AssociationComplianceSeverity

    # The mode for generating association compliance. You can specify `AUTO`
    # or `MANUAL`. In `AUTO` mode, the system uses the status of the
    # association execution to determine the compliance status. If the
    # association execution runs successfully, then the association is
    # `COMPLIANT`. If the association execution doesn't run successfully,
    # the association is `NON-COMPLIANT`.
    #
    # In `MANUAL` mode, you must specify the `AssociationId` as a parameter
    # for the PutComplianceItems API operation. In this case, compliance
    # data isn't managed by State Manager. It is managed by your direct call
    # to the PutComplianceItems API operation.
    #
    # By default, all associations use `AUTO` mode.
    member sync_compliance : (AWS::SSM::AssociationSyncCompliance | ::String), "SyncCompliance", converter: AWS::SSM::Converters::AssociationSyncCompliance

    # By default, when you create a new association, the system runs it
    # immediately after it is created and then according to the schedule you
    # specified and when target changes are detected. Specify `true` for
    # `ApplyOnlyAtCronInterval`if you want the association to run only
    # according to the schedule you specified.
    #
    # For more information, see [Understanding when associations are applied
    # to
    # resources](https://docs.aws.amazon.com/systems-manager/latest/userguide/state-manager-about.html#state-manager-about-scheduling)
    # and [>About target updates with Automation
    # runbooks](https://docs.aws.amazon.com/systems-manager/latest/userguide/state-manager-about.html#runbook-target-updates)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # This parameter isn't supported for rate expressions.
    member apply_only_at_cron_interval : ::Bool, "ApplyOnlyAtCronInterval"

    # The names of Amazon Resource Names (ARNs) of the Change Calendar type
    # documents you want to gate your associations under. The associations
    # only run when that change calendar is open. For more information, see
    # [Amazon Web Services Systems Manager Change
    # Calendar](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-change-calendar)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member calendar_names : ::Array(::String), "CalendarNames"

    # A location is a combination of Amazon Web Services Regions and Amazon
    # Web Services accounts where you want to run the association. Use this
    # action to create an association in multiple Regions and multiple
    # accounts.
    #
    # **Note:**
    #
    # The `TargetLocationAlarmConfiguration` parameter is not supported by
    # State Manager.
    member target_locations : ::Array(AWS::SSM::TargetLocation), "TargetLocations"

    # Number of days to wait after the scheduled day to run an association.
    # For example, if you specified a cron schedule of `cron(0 0 ? * THU#2
    # *)`, you could specify an offset of 3 to run the association each
    # Sunday after the second Thursday of the month. For more information
    # about cron schedules for associations, see [Reference: Cron and rate
    # expressions for Systems
    # Manager](https://docs.aws.amazon.com/systems-manager/latest/userguide/reference-cron-and-rate-expressions.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # **Note:**
    #
    # To use offsets, you must specify the `ApplyOnlyAtCronInterval`
    # parameter. This option tells the system not to run an association
    # immediately after you create it.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # The number of hours the association can run before it is canceled.
    # Duration applies to associations that are currently running, and any
    # pending and in progress commands on all targets. If a target was taken
    # offline for the association to run, it is made available again
    # immediately, without a reboot.
    #
    # The `Duration` parameter applies only when both these conditions are
    # true:
    #
    # - The association for which you specify a duration is cancelable
    #   according to the parameters of the SSM command document or
    #   Automation runbook associated with this execution.
    # - The command specifies the `ApplyOnlyAtCronInterval` parameter, which
    #   means that the association doesn't run immediately after it is
    #   created, but only according to the specified schedule.
    member duration : ::Int32, "Duration"

    # A key-value mapping of document parameters to target resources. Both
    # Targets and TargetMaps can't be specified together.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    # Adds or overwrites one or more tags for a State Manager association.
    # *Tags* are metadata that you can assign to your Amazon Web Services
    # resources. Tags enable you to categorize your resources in different
    # ways, for example, by purpose, owner, or environment. Each tag
    # consists of a key and an optional value, both of which you define.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    # A role used by association to take actions on your behalf. State
    # Manager will assume this role and call required APIs when dispatching
    # configurations to nodes. If not specified, [service-linked role for
    # Systems
    # Manager](https://docs.aws.amazon.com/systems-manager/latest/userguide/using-service-linked-roles.html)
    # will be used by default.
    #
    # **Note:**
    #
    # It is recommended that you define a custom IAM role so that you have
    # full control of the permissions that State Manager has when taking
    # actions on your behalf.
    #
    # Service-linked role support in State Manager is being phased out.
    # Associations relying on service-linked role may require updates in the
    # future to continue functioning properly.
    member association_dispatch_assume_role : ::String, "AssociationDispatchAssumeRole"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", document_version="
      @document_version.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", targets="
      @targets.inspect(io)
      io << ", schedule_expression="
      @schedule_expression.inspect(io)
      io << ", output_location="
      @output_location.inspect(io)
      io << ", association_name="
      @association_name.inspect(io)
      io << ", automation_target_parameter_name="
      @automation_target_parameter_name.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", compliance_severity="
      @compliance_severity.inspect(io)
      io << ", sync_compliance="
      @sync_compliance.inspect(io)
      io << ", apply_only_at_cron_interval="
      @apply_only_at_cron_interval.inspect(io)
      io << ", calendar_names="
      @calendar_names.inspect(io)
      io << ", target_locations="
      @target_locations.inspect(io)
      io << ", schedule_offset="
      @schedule_offset.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", target_maps="
      @target_maps.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ", association_dispatch_assume_role="
      @association_dispatch_assume_role.inspect(io)
      io << ">"
    end
  end

  class CreateAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the association.
    member association_description : AWS::SSM::AssociationDescription, "AssociationDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCloudConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A friendly name for the cloud connector.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that the cloud
    # connector uses to communicate with the third-party cloud environment.
    member role_arn : ::String, "RoleArn", required: true

    # A description for the cloud connector.
    member description : ::String, "Description"

    # **Required.**
    # The configuration details for connecting to the third-party cloud
    # environment.
    member configuration : AWS::SSM::CloudConnectorConfiguration::Type, "Configuration", converter: AWS::SSM::CloudConnectorConfiguration, required: true

    # The ARN of the Amazon Web Services Config connector to associate with
    # this cloud connector. If you omit it, the cloud connector is created
    # without Amazon Web Services Config integration.
    member config_connector_arn : ::String, "ConfigConnectorArn"

    # Optional metadata that you assign to a resource. Tags enable you to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    define_shape_methods
  end

  class CreateCloudConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the cloud connector that was created.
    member cloud_connector_id : ::String, "CloudConnectorId"

    define_shape_methods
  end

  class CreateDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content for the new SSM document in JSON or YAML format. The
    # content of the document must not exceed 64KB. This quota also includes
    # the content specified for input parameters at runtime. We recommend
    # storing the contents for your new document in an external JSON or YAML
    # file and referencing the file in a command.
    #
    # For examples, see the following topics in the *Amazon Web Services
    # Systems Manager User Guide*.
    #
    # - [Create an SSM document
    #   (console)](https://docs.aws.amazon.com/systems-manager/latest/userguide/documents-using.html#create-ssm-console)
    # - [Create an SSM document (command
    #   line)](https://docs.aws.amazon.com/systems-manager/latest/userguide/documents-using.html#create-ssm-document-cli)
    # - [Create an SSM document
    #   (API)](https://docs.aws.amazon.com/systems-manager/latest/userguide/documents-using.html#create-ssm-document-api)
    member content : ::String, "Content", required: true

    # A list of SSM documents required by a document. This parameter is used
    # exclusively by AppConfig. When a user creates an AppConfig
    # configuration in an SSM document, the user must also specify a
    # required document for validation purposes. In this case, an
    # `ApplicationConfiguration` document requires an
    # `ApplicationConfigurationSchema` document for validation purposes. For
    # more information, see [What is
    # AppConfig?](https://docs.aws.amazon.com/appconfig/latest/userguide/what-is-appconfig.html)
    # in the *AppConfig User Guide*.
    member requires : ::Array(AWS::SSM::DocumentRequires), "Requires"

    # A list of key-value pairs that describe attachments to a version of a
    # document.
    member attachments : ::Array(AWS::SSM::AttachmentsSource), "Attachments"

    # **Required.**
    # A name for the SSM document.
    #
    # **Important:**
    #
    # You can't use the following strings as document name prefixes. These
    # are reserved by Amazon Web Services for use as document name prefixes:
    #
    # - `aws`
    # - `amazon`
    # - `amzn`
    # - `AWSEC2`
    # - `AWSConfigRemediation`
    # - `AWSSupport`
    member name : ::String, "Name", required: true

    # An optional field where you can specify a friendly name for the SSM
    # document. This value can differ for each version of the document. You
    # can update this value at a later time using the UpdateDocument
    # operation.
    member display_name : ::String, "DisplayName"

    # An optional field specifying the version of the artifact you are
    # creating with the document. For example, `Release12.1`. This value is
    # unique across all versions of a document, and can't be changed.
    member version_name : ::String, "VersionName"

    # The type of document to create.
    #
    # **Note:**
    #
    # The `DeploymentStrategy` document type is an internal-use-only
    # document type reserved for AppConfig.
    member document_type : (AWS::SSM::DocumentType | ::String), "DocumentType", converter: AWS::SSM::Converters::DocumentType

    # Specify the document format for the request. The document format can
    # be JSON, YAML, or TEXT. JSON is the default format.
    member document_format : (AWS::SSM::DocumentFormat | ::String), "DocumentFormat", converter: AWS::SSM::Converters::DocumentFormat

    # Specify a target type to define the kinds of resources the document
    # can run on. For example, to run a document on EC2 instances, specify
    # the following value: `/AWS::EC2::Instance`. If you specify a value of
    # '/' the document can run on all types of resources. If you don't
    # specify a value, the document can't run on any resources. For a list
    # of valid resource types, see [Amazon Web Services resource and
    # property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation User Guide*.
    member target_type : ::String, "TargetType"

    # Optional metadata that you assign to a resource. Tags enable you to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment. For example, you might want to tag an SSM document to
    # identify the types of targets or the environment where it will run. In
    # this case, you could specify the following key-value pairs:
    #
    # - `Key=OS,Value=Windows`
    # - `Key=Environment,Value=Production`
    #
    # **Note:**
    #
    # To add tags to an existing SSM document, use the AddTagsToResource
    # operation.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    # The cloud providers that the document can run against. Valid values
    # include the following:
    #
    # - `AWS` - The document runs against Amazon Web Services resources.
    # - `Azure` - The document runs against Microsoft Azure resources.
    # - `GCP` - The document runs against Google Cloud resources.
    #
    # If you don't specify a value, the default is `AWS`.
    member cloud_providers : ::Array((AWS::SSM::CloudProvider | ::String)), "CloudProviders", converter: ::JSON::ArrayConverter(AWS::SSM::Converters::CloudProvider)

    define_shape_methods
  end

  class CreateDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSM document.
    member document_description : AWS::SSM::DocumentDescription, "DocumentDescription"

    define_shape_methods
  end

  class CreateMaintenanceWindowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the maintenance window.
    member name : ::String, "Name", required: true

    # An optional description for the maintenance window. We recommend
    # specifying a description to help you organize your maintenance
    # windows.
    member description : ::String, "Description"

    # The date and time, in ISO-8601 Extended format, for when you want the
    # maintenance window to become active. `StartDate` allows you to delay
    # activation of the maintenance window until the specified future date.
    #
    # **Note:**
    #
    # When using a rate schedule, if you provide a start date that occurs in
    # the past, the current date and time are used as the start date.
    member start_date : ::String, "StartDate"

    # The date and time, in ISO-8601 Extended format, for when you want the
    # maintenance window to become inactive. `EndDate` allows you to set a
    # date and time in the future when the maintenance window will no longer
    # run.
    member end_date : ::String, "EndDate"

    # **Required.**
    # The schedule of the maintenance window in the form of a cron or rate
    # expression.
    member schedule : ::String, "Schedule", required: true

    # The time zone that the scheduled maintenance window executions are
    # based on, in Internet Assigned Numbers Authority (IANA) format. For
    # example: "America/Los_Angeles", "UTC", or "Asia/Seoul". For more
    # information, see the [Time Zone
    # Database](https://www.iana.org/time-zones) on the IANA website.
    member schedule_timezone : ::String, "ScheduleTimezone"

    # The number of days to wait after the date and time specified by a cron
    # expression before running the maintenance window.
    #
    # For example, the following cron expression schedules a maintenance
    # window to run on the third Tuesday of every month at 11:30 PM.
    #
    # `cron(30 23 ? * TUE#3 *)`
    #
    # If the schedule offset is `2`, the maintenance window won't run until
    # two days later.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # **Required.**
    # The duration of the maintenance window in hours.
    member duration : ::Int32, "Duration", required: true

    # **Required.**
    # The number of hours before the end of the maintenance window that
    # Amazon Web Services Systems Manager stops scheduling new tasks for
    # execution.
    member cutoff : ::Int32, "Cutoff", required: true

    # **Required.**
    # Enables a maintenance window task to run on managed nodes, even if you
    # haven't registered those nodes as targets. If enabled, then you must
    # specify the unregistered managed nodes (by node ID) when you register
    # a task with the maintenance window.
    #
    # If you don't enable this option, then you must specify
    # previously-registered targets when you register a task with the
    # maintenance window.
    member allow_unassociated_targets : ::Bool, "AllowUnassociatedTargets", required: true

    # User-provided idempotency token.
    member client_token : ::String, "ClientToken"

    # Optional metadata that you assign to a resource. Tags enable you to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment. For example, you might want to tag a maintenance window
    # to identify the type of tasks it will run, the types of targets, and
    # the environment it will run in. In this case, you could specify the
    # following key-value pairs:
    #
    # - `Key=TaskType,Value=AgentUpdate`
    # - `Key=OS,Value=Windows`
    # - `Key=Environment,Value=Production`
    #
    # **Note:**
    #
    # To add tags to an existing maintenance window, use the
    # AddTagsToResource operation.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", start_date="
      @start_date.inspect(io)
      io << ", end_date="
      @end_date.inspect(io)
      io << ", schedule="
      @schedule.inspect(io)
      io << ", schedule_timezone="
      @schedule_timezone.inspect(io)
      io << ", schedule_offset="
      @schedule_offset.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", cutoff="
      @cutoff.inspect(io)
      io << ", allow_unassociated_targets="
      @allow_unassociated_targets.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateMaintenanceWindowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the created maintenance window.
    member window_id : ::String, "WindowId"

    define_shape_methods
  end

  class CreateOpsItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # User-defined text that contains information about the OpsItem, in
    # Markdown format.
    #
    # **Note:**
    #
    # Provide enough information so that users viewing this OpsItem for the
    # first time understand the issue.
    member description : ::String, "Description", required: true

    # The type of OpsItem to create. Systems Manager supports the following
    # types of OpsItems:
    #
    # - `/aws/issue` This type of OpsItem is used for default OpsItems
    #   created by OpsCenter.
    # - `/aws/insight` This type of OpsItem is used by OpsCenter for
    #   aggregating and reporting on duplicate OpsItems.
    # - `/aws/changerequest` This type of OpsItem is used by Change Manager
    #   for reviewing and approving or rejecting change requests. Amazon Web
    #   Services Systems Manager Change Manager is no longer open to new
    #   customers. Existing customers can continue to use the service as
    #   normal. For more information, see [Amazon Web Services Systems
    #   Manager Change Manager availability
    #   change](https://docs.aws.amazon.com/systems-manager/latest/userguide/change-manager-availability-change.html).
    member ops_item_type : ::String, "OpsItemType"

    # Operational data is custom data that provides useful reference details
    # about the OpsItem. For example, you can specify log files, error
    # strings, license keys, troubleshooting tips, or other relevant data.
    # You enter operational data as key-value pairs. The key has a maximum
    # length of 128 characters. The value has a maximum size of 20 KB.
    #
    # **Important:**
    #
    # Operational data keys *can't* begin with the following: `amazon`,
    # `aws`, `amzn`, `ssm`, `/amazon`, `/aws`, `/amzn`, `/ssm`.
    #
    # You can choose to make the data searchable by other users in the
    # account or you can restrict search access. Searchable data means that
    # all users with access to the OpsItem Overview page (as provided by the
    # DescribeOpsItems API operation) can view and search on the specified
    # data. Operational data that isn't searchable is only viewable by users
    # who have access to the OpsItem (as provided by the GetOpsItem API
    # operation).
    #
    # Use the `/aws/resources` key in OperationalData to specify a related
    # resource in the request. Use the `/aws/automations` key in
    # OperationalData to associate an Automation runbook with the OpsItem.
    # To view Amazon Web Services CLI example commands that use these keys,
    # see [Create OpsItems
    # manually](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-manually-create-OpsItems.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member operational_data : ::Hash(::String, AWS::SSM::OpsItemDataValue), "OperationalData"

    # The Amazon Resource Name (ARN) of an SNS topic where notifications are
    # sent when this OpsItem is edited or changed.
    member notifications : ::Array(AWS::SSM::OpsItemNotification), "Notifications"

    # The importance of this OpsItem in relation to other OpsItems in the
    # system.
    member priority : ::Int32, "Priority"

    # One or more OpsItems that share something in common with the current
    # OpsItems. For example, related OpsItems can include OpsItems with
    # similar error messages, impacted resources, or statuses for the
    # impacted resource.
    member related_ops_items : ::Array(AWS::SSM::RelatedOpsItem), "RelatedOpsItems"

    # **Required.**
    # The origin of the OpsItem, such as Amazon EC2 or Systems Manager.
    #
    # **Note:**
    #
    # The source name can't contain the following strings: `aws`, `amazon`,
    # and `amzn`.
    member source : ::String, "Source", required: true

    # **Required.**
    # A short heading that describes the nature of the OpsItem and the
    # impacted resource.
    member title : ::String, "Title", required: true

    # Optional metadata that you assign to a resource.
    #
    # Tags use a key-value pair. For example:
    #
    # `Key=Department,Value=Finance`
    #
    # **Important:**
    #
    # To add tags to a new OpsItem, a user must have IAM permissions for
    # both the `ssm:CreateOpsItems` operation and the
    # `ssm:AddTagsToResource` operation. To add tags to an existing OpsItem,
    # use the AddTagsToResource operation.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    # Specify a category to assign to an OpsItem.
    member category : ::String, "Category"

    # Specify a severity to assign to an OpsItem.
    member severity : ::String, "Severity"

    # The time a runbook workflow started. Currently reported only for the
    # OpsItem type `/aws/changerequest`.
    member actual_start_time : ::Time, "ActualStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time a runbook workflow ended. Currently reported only for the
    # OpsItem type `/aws/changerequest`.
    member actual_end_time : ::Time, "ActualEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The time specified in a change request for a runbook workflow to
    # start. Currently supported only for the OpsItem type
    # `/aws/changerequest`.
    member planned_start_time : ::Time, "PlannedStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time specified in a change request for a runbook workflow to end.
    # Currently supported only for the OpsItem type `/aws/changerequest`.
    member planned_end_time : ::Time, "PlannedEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The target Amazon Web Services account where you want to create an
    # OpsItem. To make this call, your account must be configured to work
    # with OpsItems across accounts. For more information, see [Set up
    # OpsCenter](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-setup.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member account_id : ::String, "AccountId"

    define_shape_methods
  end

  class CreateOpsItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the OpsItem.
    member ops_item_id : ::String, "OpsItemId"

    # The OpsItem Amazon Resource Name (ARN).
    member ops_item_arn : ::String, "OpsItemArn"

    define_shape_methods
  end

  class CreateOpsMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A resource ID for a new Application Manager application.
    member resource_id : ::String, "ResourceId", required: true

    # Metadata for a new Application Manager application.
    member metadata : ::Hash(::String, AWS::SSM::MetadataValue), "Metadata"

    # Optional metadata that you assign to a resource. You can specify a
    # maximum of five tags for an OpsMetadata object. Tags enable you to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment. For example, you might want to tag an OpsMetadata object
    # to identify an environment or target Amazon Web Services Region. In
    # this case, you could specify the following key-value pairs:
    #
    # - `Key=Environment,Value=Production`
    # - `Key=Region,Value=us-east-2`
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    define_shape_methods
  end

  class CreateOpsMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the OpsMetadata Object or blob
    # created by the call.
    member ops_metadata_arn : ::String, "OpsMetadataArn"

    define_shape_methods
  end

  class CreatePatchBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Defines the operating system the patch baseline applies to. The
    # default value is `WINDOWS`.
    member operating_system : (AWS::SSM::OperatingSystem | ::String), "OperatingSystem", converter: AWS::SSM::Converters::OperatingSystem

    # **Required.**
    # The name of the patch baseline.
    member name : ::String, "Name", required: true

    # A set of global filters used to include patches in the baseline.
    #
    # **Important:**
    #
    # The `GlobalFilters` parameter can be configured only by using the CLI
    # or an Amazon Web Services SDK. It can't be configured from the Patch
    # Manager console, and its value isn't displayed in the console.
    member global_filters : AWS::SSM::PatchFilterGroup, "GlobalFilters"

    # A set of rules used to include patches in the baseline.
    member approval_rules : AWS::SSM::PatchRuleGroup, "ApprovalRules"

    # A list of explicitly approved patches for the baseline.
    #
    # For information about accepted formats for lists of approved patches
    # and rejected patches, see [Package name formats for approved and
    # rejected patch
    # lists](https://docs.aws.amazon.com/systems-manager/latest/userguide/patch-manager-approved-rejected-package-name-formats.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member approved_patches : ::Array(::String), "ApprovedPatches"

    # Defines the compliance level for approved patches. When an approved
    # patch is reported as missing, this value describes the severity of the
    # compliance violation. The default value is `UNSPECIFIED`.
    member approved_patches_compliance_level : (AWS::SSM::PatchComplianceLevel | ::String), "ApprovedPatchesComplianceLevel", converter: AWS::SSM::Converters::PatchComplianceLevel

    # Indicates whether the list of approved patches includes non-security
    # updates that should be applied to the managed nodes. The default value
    # is `false`. Applies to Linux managed nodes only.
    member approved_patches_enable_non_security : ::Bool, "ApprovedPatchesEnableNonSecurity"

    # A list of explicitly rejected patches for the baseline.
    #
    # For information about accepted formats for lists of approved patches
    # and rejected patches, see [Package name formats for approved and
    # rejected patch
    # lists](https://docs.aws.amazon.com/systems-manager/latest/userguide/patch-manager-approved-rejected-package-name-formats.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member rejected_patches : ::Array(::String), "RejectedPatches"

    # The action for Patch Manager to take on patches included in the
    # `RejectedPackages` list.
    #
    # ALLOW_AS_DEPENDENCY
    #
    # **Linux and macOS**: A package in the rejected patches list is
    # installed only if it is a dependency of another package. It is
    # considered compliant with the patch baseline, and its status is
    # reported as `INSTALLED_OTHER`. This is the default action if no option
    # is specified.
    #
    # **Windows Server**: Windows Server doesn't support the concept of
    # package dependencies. If a package in the rejected patches list and
    # already installed on the node, its status is reported as
    # `INSTALLED_OTHER`. Any package not already installed on the node is
    # skipped. This is the default action if no option is specified.
    #
    # BLOCK
    #
    # **All OSs**: Packages in the rejected patches list, and packages that
    # include them as dependencies, aren't installed by Patch Manager under
    # any circumstances.
    #
    # State value assignment for patch compliance:
    #
    # - If a package was installed before it was added to the rejected
    #   patches list, or is installed outside of Patch Manager afterward,
    #   it's considered noncompliant with the patch baseline and its status
    #   is reported as `INSTALLED_REJECTED`.
    # - If an update attempts to install a dependency package that is now
    #   rejected by the baseline, when previous versions of the package were
    #   not rejected, the package being updated is reported as `MISSING` for
    #   `SCAN` operations and as `FAILED` for `INSTALL` operations.
    member rejected_patches_action : (AWS::SSM::PatchAction | ::String), "RejectedPatchesAction", converter: AWS::SSM::Converters::PatchAction

    # A description of the patch baseline.
    member description : ::String, "Description"

    # Information about the patches to use to update the managed nodes,
    # including target operating systems and source repositories. Applies to
    # Linux managed nodes only.
    member sources : ::Array(AWS::SSM::PatchSource), "Sources"

    # Indicates the status you want to assign to security patches that are
    # available but not approved because they don't meet the installation
    # criteria specified in the patch baseline.
    #
    # Example scenario: Security patches that you might want installed can
    # be skipped if you have specified a long period to wait after a patch
    # is released before installation. If an update to the patch is released
    # during your specified waiting period, the waiting period for
    # installing the patch starts over. If the waiting period is too long,
    # multiple versions of the patch could be released but never installed.
    #
    # Supported for Windows Server managed nodes only.
    member available_security_updates_compliance_status : (AWS::SSM::PatchComplianceStatus | ::String), "AvailableSecurityUpdatesComplianceStatus", converter: AWS::SSM::Converters::PatchComplianceStatus

    # User-provided idempotency token.
    member client_token : ::String, "ClientToken"

    # Optional metadata that you assign to a resource. Tags enable you to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment. For example, you might want to tag a patch baseline to
    # identify the severity level of patches it specifies and the operating
    # system family it applies to. In this case, you could specify the
    # following key-value pairs:
    #
    # - `Key=PatchSeverity,Value=Critical`
    # - `Key=OS,Value=Windows`
    #
    # **Note:**
    #
    # To add tags to an existing patch baseline, use the AddTagsToResource
    # operation.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " operating_system="
      @operating_system.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", global_filters="
      @global_filters.inspect(io)
      io << ", approval_rules="
      @approval_rules.inspect(io)
      io << ", approved_patches="
      @approved_patches.inspect(io)
      io << ", approved_patches_compliance_level="
      @approved_patches_compliance_level.inspect(io)
      io << ", approved_patches_enable_non_security="
      @approved_patches_enable_non_security.inspect(io)
      io << ", rejected_patches="
      @rejected_patches.inspect(io)
      io << ", rejected_patches_action="
      @rejected_patches_action.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", sources="
      io << "[REDACTED]"
      io << ", available_security_updates_compliance_status="
      @available_security_updates_compliance_status.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreatePatchBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the created patch baseline.
    member baseline_id : ::String, "BaselineId"

    define_shape_methods
  end

  class CreateResourceDataSyncRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A name for the configuration.
    member sync_name : ::String, "SyncName", required: true

    # Amazon S3 configuration details for the sync. This parameter is
    # required if the `SyncType` value is SyncToDestination.
    member s3_destination : AWS::SSM::ResourceDataSyncS3Destination, "S3Destination"

    # Specify `SyncToDestination` to create a resource data sync that
    # synchronizes data to an S3 bucket for Inventory. If you specify
    # `SyncToDestination`, you must provide a value for `S3Destination`.
    # Specify `SyncFromSource` to synchronize data from a single account and
    # multiple Regions, or multiple Amazon Web Services accounts and Amazon
    # Web Services Regions, as listed in Organizations for Explorer. If you
    # specify `SyncFromSource`, you must provide a value for `SyncSource`.
    # The default value is `SyncToDestination`.
    member sync_type : ::String, "SyncType"

    # Specify information about the data sources to synchronize. This
    # parameter is required if the `SyncType` value is SyncFromSource.
    member sync_source : AWS::SSM::ResourceDataSyncSource, "SyncSource"

    define_shape_methods
  end

  class CreateResourceDataSyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The temporary security credentials, which include an access key ID, a
  # secret access key, and a security (or session) token.
  class Credentials
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access key ID that identifies the temporary security credentials.
    member access_key_id : ::String, "AccessKeyId", required: true

    # **Required.**
    # The secret access key that can be used to sign requests.
    member secret_access_key : ::String, "SecretAccessKey", required: true

    # **Required.**
    # The token that users must pass to the service API to use the temporary
    # credentials.
    member session_token : ::String, "SessionToken", required: true

    # **Required.**
    # The datetime on which the current credentials expire.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      @access_key_id.inspect(io)
      io << ", secret_access_key="
      io << "[REDACTED]"
      io << ", session_token="
      io << "[REDACTED]"
      io << ", expiration_time="
      @expiration_time.inspect(io)
      io << ">"
    end
  end

  struct CustomSchemaCountLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have exceeded the limit for custom schemas. Delete one or more
  # custom schemas and try again.
  class CustomSchemaCountLimitExceededException < ServiceError
    json_error CustomSchemaCountLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::DHMCPermissionModel, DHMCPermissionModel,
    {ServiceManaged, "SERVICE_MANAGED", ""},
    {SelfManaged, "SELF_MANAGED", ""},
  )

  class DeleteActivationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the activation that you want to delete.
    member activation_id : ::String, "ActivationId", required: true

    define_shape_methods
  end

  class DeleteActivationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the SSM document.
    member name : ::String, "Name"

    # The managed node ID.
    #
    # **Note:**
    #
    # `InstanceId` has been deprecated. To specify a managed node ID for an
    # association, use the `Targets` parameter. Requests that include the
    # parameter `InstanceID` with Systems Manager documents (SSM documents)
    # that use schema version 2.0 or later will fail. In addition, if you
    # use the parameter `InstanceId`, you can't use the parameters
    # `AssociationName`, `DocumentVersion`, `MaxErrors`, `MaxConcurrency`,
    # `OutputLocation`, or `ScheduleExpression`. To use these parameters,
    # you must use the `Targets` parameter.
    member instance_id : ::String, "InstanceId"

    # The association ID that you want to delete.
    member association_id : ::String, "AssociationId"

    define_shape_methods
  end

  class DeleteAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCloudConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cloud connector to delete.
    member cloud_connector_id : ::String, "CloudConnectorId", required: true

    define_shape_methods
  end

  class DeleteCloudConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the cloud connector that was deleted.
    member cloud_connector_id : ::String, "CloudConnectorId"

    define_shape_methods
  end

  class DeleteDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the document.
    member name : ::String, "Name", required: true

    # The version of the document that you want to delete. If not provided,
    # all versions of the document are deleted.
    member document_version : ::String, "DocumentVersion"

    # The version name of the document that you want to delete. If not
    # provided, all versions of the document are deleted.
    member version_name : ::String, "VersionName"

    # Some SSM document types require that you specify a `Force` flag before
    # you can delete the document. For example, you must specify a `Force`
    # flag to delete a document of type `ApplicationConfigurationSchema`.
    # You can restrict access to the `Force` flag in an Identity and Access
    # Management (IAM) policy.
    member force : ::Bool, "Force"

    define_shape_methods
  end

  class DeleteDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteInventoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the custom inventory type for which you want to delete
    # either all previously collected data or the inventory type itself.
    member type_name : ::String, "TypeName", required: true

    # Use the `SchemaDeleteOption` to delete a custom inventory type
    # (schema). If you don't choose this option, the system only deletes
    # existing inventory data associated with the custom inventory type.
    # Choose one of the following options:
    #
    # DisableSchema: If you choose this option, the system ignores all
    # inventory data for the specified version, and any earlier versions. To
    # enable this schema again, you must call the `PutInventory` operation
    # for a version greater than the disabled version.
    #
    # DeleteSchema: This option deletes the specified custom type from the
    # Inventory service. You can recreate the schema later, if you want.
    member schema_delete_option : (AWS::SSM::InventorySchemaDeleteOption | ::String), "SchemaDeleteOption", converter: AWS::SSM::Converters::InventorySchemaDeleteOption

    # Use this option to view a summary of the deletion request without
    # deleting any data or the data type. This option is useful when you
    # only want to understand what will be deleted. Once you validate that
    # the data to be deleted is what you intend to delete, you can run the
    # same command without specifying the `DryRun` option.
    member dry_run : ::Bool, "DryRun"

    # User-provided idempotency token.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteInventoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Every `DeleteInventory` operation is assigned a unique ID. This option
    # returns a unique ID. You can use this ID to query the status of a
    # delete operation. This option is useful for ensuring that a delete
    # operation has completed before you begin other operations.
    member deletion_id : ::String, "DeletionId"

    # The name of the inventory data type specified in the request.
    member type_name : ::String, "TypeName"

    # A summary of the delete operation. For more information about this
    # summary, see [Deleting custom
    # inventory](https://docs.aws.amazon.com/systems-manager/latest/userguide/inventory-custom.html#delete-custom-inventory-summary)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member deletion_summary : AWS::SSM::InventoryDeletionSummary, "DeletionSummary"

    define_shape_methods
  end

  class DeleteMaintenanceWindowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window to delete.
    member window_id : ::String, "WindowId", required: true

    define_shape_methods
  end

  class DeleteMaintenanceWindowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the deleted maintenance window.
    member window_id : ::String, "WindowId"

    define_shape_methods
  end

  class DeleteOpsItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the OpsItem that you want to delete.
    member ops_item_id : ::String, "OpsItemId", required: true

    define_shape_methods
  end

  class DeleteOpsItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteOpsMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of an OpsMetadata Object to delete.
    member ops_metadata_arn : ::String, "OpsMetadataArn", required: true

    define_shape_methods
  end

  class DeleteOpsMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteParameterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter to delete.
    #
    # **Note:**
    #
    # You can't enter the Amazon Resource Name (ARN) for a parameter, only
    # the parameter name itself.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteParameterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of the parameters to delete. After deleting a parameter,
    # wait for at least 30 seconds to create a parameter with the same name.
    #
    # **Note:**
    #
    # You can't enter the Amazon Resource Name (ARN) for a parameter, only
    # the parameter name itself.
    member names : ::Array(::String), "Names", required: true

    define_shape_methods
  end

  class DeleteParametersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the deleted parameters.
    member deleted_parameters : ::Array(::String), "DeletedParameters"

    # The names of parameters that weren't deleted because the parameters
    # aren't valid.
    member invalid_parameters : ::Array(::String), "InvalidParameters"

    define_shape_methods
  end

  class DeletePatchBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the patch baseline to delete.
    member baseline_id : ::String, "BaselineId", required: true

    define_shape_methods
  end

  class DeletePatchBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the deleted patch baseline.
    member baseline_id : ::String, "BaselineId"

    define_shape_methods
  end

  class DeleteResourceDataSyncRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration to delete.
    member sync_name : ::String, "SyncName", required: true

    # Specify the type of resource data sync to delete.
    member sync_type : ::String, "SyncType"

    define_shape_methods
  end

  class DeleteResourceDataSyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the resource to which the policies are
    # attached.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The policy ID.
    member policy_id : ::String, "PolicyId", required: true

    # **Required.**
    # ID of the current policy version. The hash helps to prevent multiple
    # calls from attempting to overwrite a policy.
    member policy_hash : ::String, "PolicyHash", required: true

    # Specifies the intended outcome of the operation. Applies only to the
    # `Document` resource type. The operation ignores this parameter for
    # other resource types. Optional. Defaults to `RemoveSharing`.
    #
    # - `RemoveSharing` – Deletes the resource policy and removes sharing
    #   of the document.
    # - `RollbackMigration` – Reverts the document to Custom sharing,
    #   preserving existing consumer access, instead of removing the policy.
    member deletion_mode : (AWS::SSM::DeletionMode | ::String), "DeletionMode", converter: AWS::SSM::Converters::DeletionMode

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::DeletionMode, DeletionMode,
    {RemoveSharing, "RemoveSharing", ""},
    {RollbackMigration, "RollbackMigration", ""},
  )

  class DeregisterDefaultHostManagementConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterDefaultHostManagementConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterManagedInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the managed node when you registered it using the
    # activation process.
    member instance_id : ::String, "InstanceId", required: true

    define_shape_methods
  end

  class DeregisterManagedInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeregisterPatchBaselineForPatchGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the patch baseline to deregister the patch group from.
    member baseline_id : ::String, "BaselineId", required: true

    # **Required.**
    # The name of the patch group that should be deregistered from the patch
    # baseline.
    member patch_group : ::String, "PatchGroup", required: true

    define_shape_methods
  end

  class DeregisterPatchBaselineForPatchGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the patch baseline the patch group was deregistered from.
    member baseline_id : ::String, "BaselineId"

    # The name of the patch group deregistered from the patch baseline.
    member patch_group : ::String, "PatchGroup"

    define_shape_methods
  end

  class DeregisterTargetFromMaintenanceWindowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window the target should be removed from.
    member window_id : ::String, "WindowId", required: true

    # **Required.**
    # The ID of the target definition to remove.
    member window_target_id : ::String, "WindowTargetId", required: true

    # The system checks if the target is being referenced by a task. If the
    # target is being referenced, the system returns an error and doesn't
    # deregister the target from the maintenance window.
    member safe : ::Bool, "Safe"

    define_shape_methods
  end

  class DeregisterTargetFromMaintenanceWindowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window the target was removed from.
    member window_id : ::String, "WindowId"

    # The ID of the removed target definition.
    member window_target_id : ::String, "WindowTargetId"

    define_shape_methods
  end

  class DeregisterTaskFromMaintenanceWindowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window the task should be removed from.
    member window_id : ::String, "WindowId", required: true

    # **Required.**
    # The ID of the task to remove from the maintenance window.
    member window_task_id : ::String, "WindowTaskId", required: true

    define_shape_methods
  end

  class DeregisterTaskFromMaintenanceWindowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window the task was removed from.
    member window_id : ::String, "WindowId"

    # The ID of the task removed from the maintenance window.
    member window_task_id : ::String, "WindowTaskId"

    define_shape_methods
  end

  # Filter for the DescribeActivation API.
  class DescribeActivationsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the filter.
    member filter_key : (AWS::SSM::DescribeActivationsFilterKeys | ::String), "FilterKey", converter: AWS::SSM::Converters::DescribeActivationsFilterKeys

    # The filter values.
    member filter_values : ::Array(::String), "FilterValues"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::DescribeActivationsFilterKeys, DescribeActivationsFilterKeys,
    {ActivationIds, "ActivationIds", ""},
    {DefaultInstanceName, "DefaultInstanceName", ""},
    {IamRole, "IamRole", ""},
  )

  class DescribeActivationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A filter to view information about your activations.
    member filters : ::Array(AWS::SSM::DescribeActivationsFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeActivationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of activations for your Amazon Web Services account.
    member activation_list : ::Array(AWS::SSM::Activation), "ActivationList"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAssociationExecutionTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The association ID that includes the execution for which you want to
    # view details.
    member association_id : ::String, "AssociationId", required: true

    # **Required.**
    # The execution ID for which you want to view details.
    member execution_id : ::String, "ExecutionId", required: true

    # Filters for the request. You can specify the following filters and
    # values.
    #
    # Status (EQUAL)
    #
    # ResourceId (EQUAL)
    #
    # ResourceType (EQUAL)
    member filters : ::Array(AWS::SSM::AssociationExecutionTargetsFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAssociationExecutionTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the execution.
    member association_execution_targets : ::Array(AWS::SSM::AssociationExecutionTarget), "AssociationExecutionTargets"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAssociationExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The association ID for which you want to view execution history
    # details.
    member association_id : ::String, "AssociationId", required: true

    # Filters for the request. You can specify the following filters and
    # values.
    #
    # ExecutionId (EQUAL)
    #
    # Status (EQUAL)
    #
    # CreatedTime (EQUAL, GREATER_THAN, LESS_THAN)
    member filters : ::Array(AWS::SSM::AssociationExecutionFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAssociationExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the executions for the specified association ID.
    member association_executions : ::Array(AWS::SSM::AssociationExecution), "AssociationExecutions"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the SSM document.
    member name : ::String, "Name"

    # The managed node ID.
    member instance_id : ::String, "InstanceId"

    # The association ID for which you want information.
    member association_id : ::String, "AssociationId"

    # Specify the association version to retrieve. To view the latest
    # version, either specify `$LATEST` for this parameter, or omit this
    # parameter. To view a list of all associations for a managed node, use
    # ListAssociations. To get a list of versions for a specific
    # association, use ListAssociationVersions.
    member association_version : ::String, "AssociationVersion"

    define_shape_methods
  end

  class DescribeAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the association.
    member association_description : AWS::SSM::AssociationDescription, "AssociationDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeAutomationExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters used to limit the scope of executions that are requested.
    member filters : ::Array(AWS::SSM::AutomationExecutionFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAutomationExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of details about each automation execution which has occurred
    # which matches the filter specification, if any.
    member automation_execution_metadata_list : ::Array(AWS::SSM::AutomationExecutionMetadata), "AutomationExecutionMetadataList"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAutomationStepExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Automation execution ID for which you want step execution
    # descriptions.
    member automation_execution_id : ::String, "AutomationExecutionId", required: true

    # One or more filters to limit the number of step executions returned by
    # the request.
    member filters : ::Array(AWS::SSM::StepExecutionFilter), "Filters"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # Indicates whether to list step executions in reverse order by start
    # time. The default value is 'false'.
    member reverse_order : ::Bool, "ReverseOrder"

    define_shape_methods
  end

  class DescribeAutomationStepExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of details about the current state of all steps that make up an
    # execution.
    member step_executions : ::Array(AWS::SSM::StepExecution), "StepExecutions"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAvailablePatchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Each element in the array is a structure containing a key-value pair.
    #
    # **Windows Server**
    #
    # Supported keys for Windows Server managed node patches include the
    # following:
    #
    # - **`PATCH_SET`** Sample values: `OS` | `APPLICATION`
    # - **`PRODUCT`** Sample values: `WindowsServer2012` | `Office 2010` |
    #   `MicrosoftDefenderAntivirus`
    # - **`PRODUCT_FAMILY`** Sample values: `Windows` | `Office`
    # - **`MSRC_SEVERITY`** Sample values: `ServicePacks` | `Important` |
    #   `Moderate`
    # - **`CLASSIFICATION`** Sample values: `ServicePacks` |
    #   `SecurityUpdates` | `DefinitionUpdates`
    # - **`PATCH_ID`** Sample values: `KB123456` | `KB4516046`
    #
    # **Linux**
    #
    # **Important:**
    #
    # When specifying filters for Linux patches, you must specify a key-pair
    # for `PRODUCT`. For example, using the Command Line Interface (CLI),
    # the following command fails:
    #
    # `aws ssm describe-available-patches --filters
    # Key=CVE_ID,Values=CVE-2018-3615`
    #
    # However, the following command succeeds:
    #
    # `aws ssm describe-available-patches --filters
    # Key=PRODUCT,Values=AmazonLinux2018.03 Key=CVE_ID,Values=CVE-2018-3615`
    #
    # Supported keys for Linux managed node patches include the following:
    #
    # - **`PRODUCT`** Sample values: `AmazonLinux2018.03` | `AmazonLinux2.0`
    # - **`NAME`** Sample values: `kernel-headers` | `samba-python` | `php`
    # - **`SEVERITY`** Sample values: `Critical` | `Important` | `Medium` |
    #   `Low`
    # - **`EPOCH`** Sample values: `0` | `1`
    # - **`VERSION`** Sample values: `78.6.1` | `4.10.16`
    # - **`RELEASE`** Sample values: `9.56.amzn1` | `1.amzn2`
    # - **`ARCH`** Sample values: `i686` | `x86_64`
    # - **`REPOSITORY`** Sample values: `Core` | `Updates`
    # - **`ADVISORY_ID`** Sample values: `ALAS-2018-1058` |
    #   `ALAS2-2021-1594`
    # - **`CVE_ID`** Sample values: `CVE-2018-3615` | `CVE-2020-1472`
    # - **`BUGZILLA_ID`** Sample values: `1463241`
    member filters : ::Array(AWS::SSM::PatchOrchestratorFilter), "Filters"

    # The maximum number of patches to return (per page).
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAvailablePatchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of patches. Each entry in the array is a patch structure.
    member patches : ::Array(AWS::SSM::Patch), "Patches"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDocumentPermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the document for which you are the owner.
    member name : ::String, "Name", required: true

    # **Required.**
    # The permission type for the document. The permission type can be
    # *Share*.
    member permission_type : (AWS::SSM::DocumentPermissionType | ::String), "PermissionType", converter: AWS::SSM::Converters::DocumentPermissionType, required: true

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDocumentPermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account IDs that have permission to use this document. The ID can
    # be either an Amazon Web Services account number or `all`.
    member account_ids : ::Array(::String), "AccountIds"

    # A list of Amazon Web Services accounts where the current document is
    # shared and the version shared with each account.
    member account_sharing_info_list : ::Array(AWS::SSM::AccountSharingInfo), "AccountSharingInfoList"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the SSM document.
    #
    # **Note:**
    #
    # If you're calling a shared SSM document from a different Amazon Web
    # Services account, `Name` is the full Amazon Resource Name (ARN) of the
    # document.
    member name : ::String, "Name", required: true

    # The document version for which you want information. Can be a specific
    # version or the default version.
    member document_version : ::String, "DocumentVersion"

    # An optional field specifying the version of the artifact associated
    # with the document. For example, 12.6. This value is unique across all
    # versions of a document, and can't be changed.
    member version_name : ::String, "VersionName"

    define_shape_methods
  end

  class DescribeDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the SSM document.
    member document : AWS::SSM::DocumentDescription, "Document"

    define_shape_methods
  end

  class DescribeEffectiveInstanceAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The managed node ID for which you want to view all associations.
    member instance_id : ::String, "InstanceId", required: true

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeEffectiveInstanceAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The associations for the requested managed node.
    member associations : ::Array(AWS::SSM::InstanceAssociation), "Associations"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeEffectivePatchesForPatchBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the patch baseline to retrieve the effective patches for.
    member baseline_id : ::String, "BaselineId", required: true

    # The maximum number of patches to return (per page).
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeEffectivePatchesForPatchBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of patches and patch status.
    member effective_patches : ::Array(AWS::SSM::EffectivePatch), "EffectivePatches"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeInstanceAssociationsStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The managed node IDs for which you want association status
    # information.
    member instance_id : ::String, "InstanceId", required: true

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeInstanceAssociationsStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status information about the association.
    member instance_association_status_infos : ::Array(AWS::SSM::InstanceAssociationStatusInfo), "InstanceAssociationStatusInfos"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeInstanceInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This is a legacy method. We recommend that you don't use this method.
    # Instead, use the `Filters` data type. `Filters` enables you to return
    # node information by filtering based on tags applied to managed nodes.
    #
    # **Note:**
    #
    # Attempting to use `InstanceInformationFilterList` and `Filters` leads
    # to an exception error.
    member instance_information_filter_list : ::Array(AWS::SSM::InstanceInformationFilter), "InstanceInformationFilterList"

    # One or more filters. Use a filter to return a more specific list of
    # managed nodes. You can filter based on tags applied to your managed
    # nodes. Tag filters can't be combined with other filter types. Use this
    # `Filters` data type instead of `InstanceInformationFilterList`, which
    # is deprecated.
    member filters : ::Array(AWS::SSM::InstanceInformationStringFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results. The default value is 10 items.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeInstanceInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The managed node information list.
    member instance_information_list : ::Array(AWS::SSM::InstanceInformation), "InstanceInformationList"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_information_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeInstancePatchStatesForPatchGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the patch group for which the patch state information
    # should be retrieved.
    member patch_group : ::String, "PatchGroup", required: true

    # Each entry in the array is a structure containing:
    #
    # - Key (string between 1 and 200 characters)
    # - Values (array containing a single string)
    # - Type (string "Equal", "NotEqual", "LessThan", "GreaterThan")
    member filters : ::Array(AWS::SSM::InstancePatchStateFilter), "Filters"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of patches to return (per page).
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeInstancePatchStatesForPatchGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The high-level patch state for the requested managed nodes.
    member instance_patch_states : ::Array(AWS::SSM::InstancePatchState), "InstancePatchStates"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_patch_states="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeInstancePatchStatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the managed node for which patch state information should be
    # retrieved.
    member instance_ids : ::Array(::String), "InstanceIds", required: true

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of managed nodes to return (per page).
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeInstancePatchStatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The high-level patch state for the requested managed nodes.
    member instance_patch_states : ::Array(AWS::SSM::InstancePatchState), "InstancePatchStates"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_patch_states="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeInstancePatchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the managed node whose patch state information should be
    # retrieved.
    member instance_id : ::String, "InstanceId", required: true

    # Each element in the array is a structure containing a key-value pair.
    #
    # Supported keys for `DescribeInstancePatches`include the following:
    #
    # - **`Classification`** Sample values: `Security` | `SecurityUpdates`
    # - **`KBId`** Sample values: `KB4480056` | `java-1.7.0-openjdk.x86_64`
    # - **`Severity`** Sample values: `Important` | `Medium` | `Low`
    # - **`State`** Sample values: `Installed` | `InstalledOther` |
    #   `InstalledPendingReboot` For lists of all `State` values, see [Patch
    #   compliance state
    #   values](https://docs.aws.amazon.com/systems-manager/latest/userguide/patch-manager-compliance-states.html)
    #   in the *Amazon Web Services Systems Manager User Guide*.
    member filters : ::Array(AWS::SSM::PatchOrchestratorFilter), "Filters"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of patches to return (per page).
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeInstancePatchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Each entry in the array is a structure containing:
    #
    # - Title (string)
    # - KBId (string)
    # - Classification (string)
    # - Severity (string)
    # - State (string, such as "INSTALLED" or "FAILED")
    # - InstalledTime (DateTime)
    # - InstalledBy (string)
    member patches : ::Array(AWS::SSM::PatchComplianceData), "Patches"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeInstancePropertiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of instance property filters.
    member instance_property_filter_list : ::Array(AWS::SSM::InstancePropertyFilter), "InstancePropertyFilterList"

    # The request filters to use with the operator.
    member filters_with_operator : ::Array(AWS::SSM::InstancePropertyStringFilter), "FiltersWithOperator"

    # The maximum number of items to return for the call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token provided by a previous request to use to return the next set
    # of properties.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeInstancePropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Properties for the managed instances.
    member instance_properties : ::Array(AWS::SSM::InstanceProperty), "InstanceProperties"

    # The token for the next set of properties to return. Use this token to
    # get the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_properties="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeInventoryDeletionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify the delete inventory ID for which you want information. This
    # ID was returned by the `DeleteInventory` operation.
    member deletion_id : ::String, "DeletionId"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeInventoryDeletionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of status items for deleted inventory.
    member inventory_deletions : ::Array(AWS::SSM::InventoryDeletionStatusItem), "InventoryDeletions"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowExecutionTaskInvocationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window execution the task is part of.
    member window_execution_id : ::String, "WindowExecutionId", required: true

    # **Required.**
    # The ID of the specific task in the maintenance window task that should
    # be retrieved.
    member task_id : ::String, "TaskId", required: true

    # Optional filters used to scope down the returned task invocations. The
    # supported filter key is `STATUS` with the corresponding values
    # `PENDING`, `IN_PROGRESS`, `SUCCESS`, `FAILED`, `TIMED_OUT`,
    # `CANCELLING`, and `CANCELLED`.
    member filters : ::Array(AWS::SSM::MaintenanceWindowFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowExecutionTaskInvocationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the task invocation results per invocation.
    member window_execution_task_invocation_identities : ::Array(AWS::SSM::MaintenanceWindowExecutionTaskInvocationIdentity), "WindowExecutionTaskInvocationIdentities"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_execution_task_invocation_identities="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeMaintenanceWindowExecutionTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window execution whose task executions
    # should be retrieved.
    member window_execution_id : ::String, "WindowExecutionId", required: true

    # Optional filters used to scope down the returned tasks. The supported
    # filter key is `STATUS` with the corresponding values `PENDING`,
    # `IN_PROGRESS`, `SUCCESS`, `FAILED`, `TIMED_OUT`, `CANCELLING`, and
    # `CANCELLED`.
    member filters : ::Array(AWS::SSM::MaintenanceWindowFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowExecutionTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the task executions.
    member window_execution_task_identities : ::Array(AWS::SSM::MaintenanceWindowExecutionTaskIdentity), "WindowExecutionTaskIdentities"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window whose executions should be retrieved.
    member window_id : ::String, "WindowId", required: true

    # Each entry in the array is a structure containing:
    #
    # - Key. A string between 1 and 128 characters. Supported keys include
    #   `ExecutedBefore` and `ExecutedAfter`.
    # - Values. An array of strings, each between 1 and 256 characters.
    #   Supported values are date/time strings in a valid ISO 8601 date/time
    #   format, such as `2024-11-04T05:00:00Z`.
    member filters : ::Array(AWS::SSM::MaintenanceWindowFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the maintenance window executions.
    member window_executions : ::Array(AWS::SSM::MaintenanceWindowExecution), "WindowExecutions"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowScheduleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window to retrieve information about.
    member window_id : ::String, "WindowId"

    # The managed node ID or key-value pair to retrieve information about.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The type of resource you want to retrieve information about. For
    # example, `INSTANCE`.
    member resource_type : (AWS::SSM::MaintenanceWindowResourceType | ::String), "ResourceType", converter: AWS::SSM::Converters::MaintenanceWindowResourceType

    # Filters used to limit the range of results. For example, you can limit
    # maintenance window executions to only those scheduled before or after
    # a certain date and time.
    member filters : ::Array(AWS::SSM::PatchOrchestratorFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowScheduleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about maintenance window executions scheduled for the
    # specified time range.
    member scheduled_window_executions : ::Array(AWS::SSM::ScheduledWindowExecution), "ScheduledWindowExecutions"

    # The token for the next set of items to return. (You use this token in
    # the next call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowTargetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window whose targets should be retrieved.
    member window_id : ::String, "WindowId", required: true

    # Optional filters that can be used to narrow down the scope of the
    # returned window targets. The supported filter keys are `Type`,
    # `WindowTargetId`, and `OwnerInformation`.
    member filters : ::Array(AWS::SSM::MaintenanceWindowFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowTargetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the targets in the maintenance window.
    member targets : ::Array(AWS::SSM::MaintenanceWindowTarget), "Targets"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " targets="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeMaintenanceWindowTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window whose tasks should be retrieved.
    member window_id : ::String, "WindowId", required: true

    # Optional filters used to narrow down the scope of the returned tasks.
    # The supported filter keys are `WindowTaskId`, `TaskArn`, `Priority`,
    # and `TaskType`.
    member filters : ::Array(AWS::SSM::MaintenanceWindowFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the tasks in the maintenance window.
    member tasks : ::Array(AWS::SSM::MaintenanceWindowTask), "Tasks"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tasks="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeMaintenanceWindowsForTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The managed node ID or key-value pair to retrieve information about.
    member targets : ::Array(AWS::SSM::Target), "Targets", required: true

    # **Required.**
    # The type of resource you want to retrieve information about. For
    # example, `INSTANCE`.
    member resource_type : (AWS::SSM::MaintenanceWindowResourceType | ::String), "ResourceType", converter: AWS::SSM::Converters::MaintenanceWindowResourceType, required: true

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowsForTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the maintenance window targets and tasks a managed
    # node is associated with.
    member window_identities : ::Array(AWS::SSM::MaintenanceWindowIdentityForTarget), "WindowIdentities"

    # The token for the next set of items to return. (You use this token in
    # the next call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Optional filters used to narrow down the scope of the returned
    # maintenance windows. Supported filter keys are `Name` and `Enabled`.
    # For example, `Name=MyMaintenanceWindow` and `Enabled=True`.
    member filters : ::Array(AWS::SSM::MaintenanceWindowFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeMaintenanceWindowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the maintenance windows.
    member window_identities : ::Array(AWS::SSM::MaintenanceWindowIdentity), "WindowIdentities"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_identities="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class DescribeOpsItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more filters to limit the response.
    #
    # - Key: CreatedTime Operations: GreaterThan, LessThan
    # - Key: LastModifiedBy Operations: Contains, Equals
    # - Key: LastModifiedTime Operations: GreaterThan, LessThan
    # - Key: Priority Operations: Equals
    # - Key: Source Operations: Contains, Equals
    # - Key: Status Operations: Equals
    # - Key: Title* Operations: Equals,Contains
    # - Key: OperationalData** Operations: Equals
    # - Key: OperationalDataKey Operations: Equals
    # - Key: OperationalDataValue Operations: Equals, Contains
    # - Key: OpsItemId Operations: Equals
    # - Key: ResourceId Operations: Contains
    # - Key: AutomationId Operations: Equals
    # - Key: AccountId Operations: Equals
    #
    # *The Equals operator for Title matches the first 100 characters. If
    # you specify more than 100 characters, they system returns an error
    # that the filter value exceeds the length limit.
    #
    # **If you filter the response by using the OperationalData operator,
    # specify a key-value pair by using the following JSON format:
    # {"key":"key_name","value":"a_value"}
    member ops_item_filters : ::Array(AWS::SSM::OpsItemFilter), "OpsItemFilters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeOpsItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    # A list of OpsItems.
    member ops_item_summaries : ::Array(AWS::SSM::OpsItemSummary), "OpsItemSummaries"

    define_shape_methods
  end

  class DescribeParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This data type is deprecated. Instead, use `ParameterFilters`.
    member filters : ::Array(AWS::SSM::ParametersFilter), "Filters"

    # Filters to limit the request results.
    member parameter_filters : ::Array(AWS::SSM::ParameterStringFilter), "ParameterFilters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # Lists parameters that are shared with you.
    #
    # **Note:**
    #
    # By default when using this option, the command returns parameters that
    # have been shared using a standard Resource Access Manager Resource
    # Share. In order for a parameter that was shared using the
    # PutResourcePolicy command to be returned, the associated `RAM Resource
    # Share Created From Policy` must have been promoted to a standard
    # Resource Share using the RAM
    # [PromoteResourceShareCreatedFromPolicy](https://docs.aws.amazon.com/ram/latest/APIReference/API_PromoteResourceShareCreatedFromPolicy.html)
    # API operation.
    #
    # For more information about sharing parameters, see [Working with
    # shared
    # parameters](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-shared-parameters.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member shared : ::Bool, "Shared"

    define_shape_methods
  end

  class DescribeParametersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Parameters returned by the request.
    member parameters : ::Array(AWS::SSM::ParameterMetadata), "Parameters"

    # The token to use when requesting the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePatchBaselinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Each element in the array is a structure containing a key-value pair.
    #
    # Supported keys for `DescribePatchBaselines` include the following:
    #
    # - **`NAME_PREFIX`** Sample values: `AWS-` | `My-`
    # - **`OWNER`** Sample values: `AWS` | `Self`
    # - **`OPERATING_SYSTEM`** Sample values: `AMAZON_LINUX` | `SUSE` |
    #   `WINDOWS`
    member filters : ::Array(AWS::SSM::PatchOrchestratorFilter), "Filters"

    # The maximum number of patch baselines to return (per page).
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePatchBaselinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `PatchBaselineIdentity` elements.
    member baseline_identities : ::Array(AWS::SSM::PatchBaselineIdentity), "BaselineIdentities"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePatchGroupStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the patch group whose patch snapshot should be retrieved.
    member patch_group : ::String, "PatchGroup", required: true

    define_shape_methods
  end

  class DescribePatchGroupStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of managed nodes in the patch group.
    member instances : ::Int32, "Instances", default: 0

    # The number of managed nodes with installed patches.
    member instances_with_installed_patches : ::Int32, "InstancesWithInstalledPatches", default: 0

    # The number of managed nodes with patches installed that aren't defined
    # in the patch baseline.
    member instances_with_installed_other_patches : ::Int32, "InstancesWithInstalledOtherPatches", default: 0

    # The number of managed nodes with patches installed by Patch Manager
    # that haven't been rebooted after the patch installation. The status of
    # these managed nodes is `NON_COMPLIANT`.
    member instances_with_installed_pending_reboot_patches : ::Int32, "InstancesWithInstalledPendingRebootPatches"

    # The number of managed nodes with patches installed that are specified
    # in a `RejectedPatches` list. Patches with a status of
    # `INSTALLED_REJECTED` were typically installed before they were added
    # to a `RejectedPatches` list.
    #
    # **Note:**
    #
    # If `ALLOW_AS_DEPENDENCY` is the specified option for
    # `RejectedPatchesAction`, the value of
    # `InstancesWithInstalledRejectedPatches` will always be `0` (zero).
    member instances_with_installed_rejected_patches : ::Int32, "InstancesWithInstalledRejectedPatches"

    # The number of managed nodes with missing patches from the patch
    # baseline.
    member instances_with_missing_patches : ::Int32, "InstancesWithMissingPatches", default: 0

    # The number of managed nodes with patches from the patch baseline that
    # failed to install.
    member instances_with_failed_patches : ::Int32, "InstancesWithFailedPatches", default: 0

    # The number of managed nodes with patches that aren't applicable.
    member instances_with_not_applicable_patches : ::Int32, "InstancesWithNotApplicablePatches", default: 0

    # The number of managed nodes with `NotApplicable` patches beyond the
    # supported limit, which aren't reported by name to Inventory. Inventory
    # is a tool in Amazon Web Services Systems Manager.
    member instances_with_unreported_not_applicable_patches : ::Int32, "InstancesWithUnreportedNotApplicablePatches"

    # The number of managed nodes where patches that are specified as
    # `Critical` for compliance reporting in the patch baseline aren't
    # installed. These patches might be missing, have failed installation,
    # were rejected, or were installed but awaiting a required managed node
    # reboot. The status of these managed nodes is `NON_COMPLIANT`.
    member instances_with_critical_non_compliant_patches : ::Int32, "InstancesWithCriticalNonCompliantPatches"

    # The number of managed nodes where patches that are specified as
    # `Security` in a patch advisory aren't installed. These patches might
    # be missing, have failed installation, were rejected, or were installed
    # but awaiting a required managed node reboot. The status of these
    # managed nodes is `NON_COMPLIANT`.
    member instances_with_security_non_compliant_patches : ::Int32, "InstancesWithSecurityNonCompliantPatches"

    # The number of managed nodes with patches installed that are specified
    # as other than `Critical` or `Security` but aren't compliant with the
    # patch baseline. The status of these managed nodes is `NON_COMPLIANT`.
    member instances_with_other_non_compliant_patches : ::Int32, "InstancesWithOtherNonCompliantPatches"

    # The number of managed nodes for which security-related patches are
    # available but not approved because because they didn't meet the patch
    # baseline requirements. For example, an updated version of a patch
    # might have been released before the specified auto-approval period was
    # over.
    #
    # Applies to Windows Server managed nodes only.
    member instances_with_available_security_updates : ::Int32, "InstancesWithAvailableSecurityUpdates"

    define_shape_methods
  end

  class DescribePatchGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of patch groups to return (per page).
    member max_results : ::Int32, "MaxResults"

    # Each element in the array is a structure containing a key-value pair.
    #
    # Supported keys for `DescribePatchGroups` include the following:
    #
    # - **`NAME_PREFIX`** Sample values: `AWS-` | `My-`.
    # - **`OPERATING_SYSTEM`** Sample values: `AMAZON_LINUX` | `SUSE` |
    #   `WINDOWS`
    member filters : ::Array(AWS::SSM::PatchOrchestratorFilter), "Filters"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePatchGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Each entry in the array contains:
    #
    # - `PatchGroup`: string (between 1 and 256 characters. Regex:
    #   `^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$)`
    # - `PatchBaselineIdentity`: A `PatchBaselineIdentity` element.
    member mappings : ::Array(AWS::SSM::PatchGroupPatchBaselineMapping), "Mappings"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePatchPropertiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The operating system type for which to list patches.
    member operating_system : (AWS::SSM::OperatingSystem | ::String), "OperatingSystem", converter: AWS::SSM::Converters::OperatingSystem, required: true

    # **Required.**
    # The patch property for which you want to view patch details.
    member property : (AWS::SSM::PatchProperty | ::String), "Property", converter: AWS::SSM::Converters::PatchProperty, required: true

    # Indicates whether to list patches for the Windows operating system or
    # for applications released by Microsoft. Not applicable for the Linux
    # or macOS operating systems.
    member patch_set : (AWS::SSM::PatchSet | ::String), "PatchSet", converter: AWS::SSM::Converters::PatchSet

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePatchPropertiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the properties for patches matching the filter request
    # parameters.
    member properties : ::Array(::Hash(::String, ::String)), "Properties"

    # The token for the next set of items to return. (You use this token in
    # the next call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session status to retrieve a list of sessions for. For example,
    # "Active".
    member state : (AWS::SSM::SessionState | ::String), "State", converter: AWS::SSM::Converters::SessionState, required: true

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # One or more filters to limit the type of sessions returned by the
    # request.
    member filters : ::Array(AWS::SSM::SessionFilter), "Filters"

    define_shape_methods
  end

  class DescribeSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of sessions meeting the request parameters.
    member sessions : ::Array(AWS::SSM::Session), "Sessions"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DisassociateOpsItemRelatedItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the OpsItem for which you want to delete an association
    # between the OpsItem and a related item.
    member ops_item_id : ::String, "OpsItemId", required: true

    # **Required.**
    # The ID of the association for which you want to delete an association
    # between the OpsItem and a related item.
    member association_id : ::String, "AssociationId", required: true

    define_shape_methods
  end

  class DisassociateOpsItemRelatedItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DocumentAlreadyExistsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified document already exists.
  class DocumentAlreadyExists < ServiceError
    json_error DocumentAlreadyExistsPayload, message: message, message_key: "Message"
  end

  # A default version of a document.
  class DocumentDefaultVersionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the document.
    member name : ::String, "Name"

    # The default version of the document.
    member default_version : ::String, "DefaultVersion"

    # The default version of the artifact associated with the document.
    member default_version_name : ::String, "DefaultVersionName"

    define_shape_methods
  end

  # Describes an Amazon Web Services Systems Manager document (SSM
  # document).
  class DocumentDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SHA1 hash of the document, which you can use for verification.
    member sha1 : ::String, "Sha1"

    # The Sha256 or Sha1 hash created by the system when the document was
    # created.
    #
    # **Note:**
    #
    # Sha1 hashes have been deprecated.
    member hash : ::String, "Hash", accessor: hash_v

    # The hash type of the document. Valid values include `Sha256` or
    # `Sha1`.
    #
    # **Note:**
    #
    # Sha1 hashes have been deprecated.
    member hash_type : (AWS::SSM::DocumentHashType | ::String), "HashType", converter: AWS::SSM::Converters::DocumentHashType

    # The name of the SSM document.
    member name : ::String, "Name"

    # The friendly name of the SSM document. This value can differ for each
    # version of the document. If you want to update this value, see
    # UpdateDocument.
    member display_name : ::String, "DisplayName"

    # The version of the artifact associated with the document.
    member version_name : ::String, "VersionName"

    # The Amazon Web Services user that created the document.
    member owner : ::String, "Owner"

    # The date when the document was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The status of the SSM document.
    member status : (AWS::SSM::DocumentStatus | ::String), "Status", converter: AWS::SSM::Converters::DocumentStatus

    # A message returned by Amazon Web Services Systems Manager that
    # explains the `Status` value. For example, a `Failed` status might be
    # explained by the `StatusInformation` message, "The specified S3 bucket
    # doesn't exist. Verify that the URL of the S3 bucket is correct."
    member status_information : ::String, "StatusInformation"

    # The document version.
    member document_version : ::String, "DocumentVersion"

    # A description of the document.
    member description : ::String, "Description"

    # A description of the parameters for a document.
    member parameters : ::Array(AWS::SSM::DocumentParameter), "Parameters"

    # The list of operating system (OS) platforms compatible with this SSM
    # document.
    member platform_types : ::Array((AWS::SSM::PlatformType | ::String)), "PlatformTypes", converter: ::JSON::ArrayConverter(AWS::SSM::Converters::PlatformType)

    # The type of document.
    member document_type : (AWS::SSM::DocumentType | ::String), "DocumentType", converter: AWS::SSM::Converters::DocumentType

    # The schema version.
    member schema_version : ::String, "SchemaVersion"

    # The latest version of the document.
    member latest_version : ::String, "LatestVersion"

    # The default version.
    member default_version : ::String, "DefaultVersion"

    # The document format, either JSON or YAML.
    member document_format : (AWS::SSM::DocumentFormat | ::String), "DocumentFormat", converter: AWS::SSM::Converters::DocumentFormat

    # The target type which defines the kinds of resources the document can
    # run on. For example, `/AWS::EC2::Instance`. For a list of valid
    # resource types, see [Amazon Web Services resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation User Guide*.
    member target_type : ::String, "TargetType"

    # The tags, or metadata, that have been applied to the document.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    # Details about the document attachments, including names, locations,
    # sizes, and so on.
    member attachments_information : ::Array(AWS::SSM::AttachmentInformation), "AttachmentsInformation"

    # A list of SSM documents required by a document. For example, an
    # `ApplicationConfiguration` document requires an
    # `ApplicationConfigurationSchema` document.
    member requires : ::Array(AWS::SSM::DocumentRequires), "Requires"

    # The user in your organization who created the document.
    member author : ::String, "Author"

    # Details about the review of a document.
    member review_information : ::Array(AWS::SSM::ReviewInformation), "ReviewInformation"

    # The version of the document currently approved for use in the
    # organization.
    member approved_version : ::String, "ApprovedVersion"

    # The version of the document that is currently under review.
    member pending_review_version : ::String, "PendingReviewVersion"

    # The current status of the review.
    member review_status : (AWS::SSM::ReviewStatus | ::String), "ReviewStatus", converter: AWS::SSM::Converters::ReviewStatus

    # The classification of a document to help you identify and categorize
    # its use.
    member category : ::Array(::String), "Category"

    # The value that identifies a document's category.
    member category_enum : ::Array(::String), "CategoryEnum"

    # This field specifies the cloud providers that the returned version of
    # the document can run against.
    member cloud_providers : ::Array((AWS::SSM::CloudProvider | ::String)), "CloudProviders", converter: ::JSON::ArrayConverter(AWS::SSM::Converters::CloudProvider)

    define_shape_methods
  end

  # This data type is deprecated. Instead, use DocumentKeyValuesFilter.
  class DocumentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member key : (AWS::SSM::DocumentFilterKey | ::String), "key", converter: AWS::SSM::Converters::DocumentFilterKey, required: true

    # **Required.**
    # The value of the filter.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::DocumentFilterKey, DocumentFilterKey,
    {Name, "Name", ""},
    {Owner, "Owner", ""},
    {PlatformTypes, "PlatformTypes", ""},
    {DocumentType, "DocumentType", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::DocumentFormat, DocumentFormat,
    {Yaml, "YAML", ""},
    {Json, "JSON", ""},
    {Text, "TEXT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::DocumentHashType, DocumentHashType,
    {Sha256, "Sha256", ""},
    {Sha1, "Sha1", ""},
  )

  # Describes the name of a SSM document.
  class DocumentIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the SSM document.
    member name : ::String, "Name"

    # The date the SSM document was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # An optional field where you can specify a friendly name for the SSM
    # document. This value can differ for each version of the document. If
    # you want to update this value, see UpdateDocument.
    member display_name : ::String, "DisplayName"

    # The Amazon Web Services user that created the document.
    member owner : ::String, "Owner"

    # An optional field specifying the version of the artifact associated
    # with the document. For example, 12.6. This value is unique across all
    # versions of a document, and can't be changed.
    member version_name : ::String, "VersionName"

    # The operating system platform.
    member platform_types : ::Array((AWS::SSM::PlatformType | ::String)), "PlatformTypes", converter: ::JSON::ArrayConverter(AWS::SSM::Converters::PlatformType)

    # The document version.
    member document_version : ::String, "DocumentVersion"

    # The document type.
    member document_type : (AWS::SSM::DocumentType | ::String), "DocumentType", converter: AWS::SSM::Converters::DocumentType

    # The schema version.
    member schema_version : ::String, "SchemaVersion"

    # The document format, either JSON or YAML.
    member document_format : (AWS::SSM::DocumentFormat | ::String), "DocumentFormat", converter: AWS::SSM::Converters::DocumentFormat

    # The target type which defines the kinds of resources the document can
    # run on. For example, `/AWS::EC2::Instance`. For a list of valid
    # resource types, see [Amazon Web Services resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation User Guide*.
    member target_type : ::String, "TargetType"

    # The tags, or metadata, that have been applied to the document.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    # A list of SSM documents required by a document. For example, an
    # `ApplicationConfiguration` document requires an
    # `ApplicationConfigurationSchema` document.
    member requires : ::Array(AWS::SSM::DocumentRequires), "Requires"

    # The current status of a document review.
    member review_status : (AWS::SSM::ReviewStatus | ::String), "ReviewStatus", converter: AWS::SSM::Converters::ReviewStatus

    # The user in your organization who created the document.
    member author : ::String, "Author"

    # This field specifies the cloud providers that the default version of
    # the document can run against.
    member cloud_providers : ::Array((AWS::SSM::CloudProvider | ::String)), "CloudProviders", converter: ::JSON::ArrayConverter(AWS::SSM::Converters::CloudProvider)

    define_shape_methods
  end

  # One or more filters. Use a filter to return a more specific list of
  # documents.
  #
  # For keys, you can specify one or more tags that have been applied to a
  # document.
  #
  # You can also use Amazon Web Services-provided keys, some of which have
  # specific allowed values. These keys and their associated values are as
  # follows:
  #
  # CloudProviders
  #
  # Returns documents whose default version can run against any of the
  # specified cloud providers. The `CloudProviders` key supports the
  # following values:
  #
  # - `AWS` - Documents that run against Amazon Web Services resources.
  # - `Azure` - Documents that run against Microsoft Azure resources.
  # - `GCP` - Documents that run against Google Cloud resources.
  #
  # If you created a document before Systems Manager supported cloud
  # providers, the document runs against `AWS`.
  #
  # DocumentType
  #
  # - `ApplicationConfiguration`
  # - `ApplicationConfigurationSchema`
  # - `Automation`
  # - `ChangeCalendar`
  # - `Command`
  # - `Package`
  # - `Policy`
  # - `Session`
  #
  # Owner
  #
  # Note that only one `Owner` can be specified in a request. For example:
  # `Key=Owner,Values=Self`.
  #
  # - `Amazon`
  # - `Private`
  # - `Public`
  # - `Self`
  # - `ThirdParty`
  #
  # PlatformTypes
  #
  # - `Linux`
  # - `Windows`
  #
  # `Name` is another Amazon Web Services-provided key. If you use `Name` as
  # a key, you can use a name prefix to return a list of documents. For
  # example, in the Amazon Web Services CLI, to return a list of all
  # documents that begin with `Te`, run the following command:
  #
  # `aws ssm list-documents --filters Key=Name,Values=Te`
  #
  # You can also use the `TargetType` Amazon Web Services-provided key. For
  # a list of valid resource type values that can be used with this key, see
  # [Amazon Web Services resource and property types
  # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
  # in the *CloudFormation User Guide*.
  #
  # If you specify more than two keys, only documents that are identified by
  # all the tags are returned in the results. If you specify more than two
  # values for a key, documents that are identified by any of the values are
  # returned in the results.
  #
  # To specify a custom key-value pair, use the format
  # `Key=tag:tagName,Values=valueName`.
  #
  # For example, if you created a key called region and are using the Amazon
  # Web Services CLI to call the `list-documents` command:
  #
  # `aws ssm list-documents --filters Key=tag:region,Values=east,west
  # Key=Owner,Values=Self`
  class DocumentKeyValuesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the filter key.
    member key : ::String, "Key"

    # The value for the filter key.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  struct DocumentLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You can have at most 500 active SSM documents.
  class DocumentLimitExceeded < ServiceError
    json_error DocumentLimitExceededPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::DocumentMetadataEnum, DocumentMetadataEnum,
    {DocumentReviews, "DocumentReviews", ""},
  )

  # Details about the response to a document review request.
  class DocumentMetadataResponseInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about a reviewer's response to a document review request.
    member reviewer_response : ::Array(AWS::SSM::DocumentReviewerResponseSource), "ReviewerResponse"

    define_shape_methods
  end

  # Parameters specified in a Systems Manager document that run on the
  # server when the command is run.
  class DocumentParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter.
    member name : ::String, "Name"

    # The type of parameter. The type can be either String or StringList.
    member type_ : (AWS::SSM::DocumentParameterType | ::String), "Type", converter: AWS::SSM::Converters::DocumentParameterType

    # A description of what the parameter does, how to use it, the default
    # value, and whether or not the parameter is optional.
    member description : ::String, "Description"

    # If specified, the default values for the parameters. Parameters
    # without a default value are required. Parameters with a default value
    # are optional.
    member default_value : ::String, "DefaultValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::DocumentParameterType, DocumentParameterType,
    {String, "String", ""},
    {StringList, "StringList", ""},
  )

  struct DocumentPermissionLimitPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The document can't be shared with more Amazon Web Services accounts. You
  # can specify a maximum of 20 accounts per API operation to share a
  # private document.
  #
  # By default, you can share a private document with a maximum of 1,000
  # accounts and publicly share up to five documents.
  #
  # If you need to increase the quota for privately or publicly shared
  # Systems Manager documents, contact Amazon Web Services Support.
  class DocumentPermissionLimit < ServiceError
    json_error DocumentPermissionLimitPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::DocumentPermissionType, DocumentPermissionType,
    {Share, "Share", ""},
  )

  # An SSM document required by the current document.
  class DocumentRequires
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the required SSM document. The name can be an Amazon
    # Resource Name (ARN).
    member name : ::String, "Name", required: true

    # The document version required by the current document.
    member version : ::String, "Version"

    # The document type of the required SSM document.
    member require_type : ::String, "RequireType"

    # An optional field specifying the version of the artifact associated
    # with the document. For example, 12.6. This value is unique across all
    # versions of a document, and can't be changed.
    member version_name : ::String, "VersionName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::DocumentReviewAction, DocumentReviewAction,
    {SendForReview, "SendForReview", ""},
    {UpdateReview, "UpdateReview", ""},
    {Approve, "Approve", ""},
    {Reject, "Reject", ""},
  )

  # Information about comments added to a document review request.
  class DocumentReviewCommentSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of information added to a review request. Currently, only the
    # value `Comment` is supported.
    member type_ : (AWS::SSM::DocumentReviewCommentType | ::String), "Type", converter: AWS::SSM::Converters::DocumentReviewCommentType

    # The content of a comment entered by a user who requests a review of a
    # new document version, or who reviews the new version.
    member content : ::String, "Content"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::DocumentReviewCommentType, DocumentReviewCommentType,
    {Comment, "Comment", ""},
  )

  # Information about a reviewer's response to a document review request.
  class DocumentReviewerResponseSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time that a reviewer entered a response to a document
    # review request.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that a reviewer last updated a response to a
    # document review request.
    member updated_time : ::Time, "UpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The current review status of a new custom SSM document created by a
    # member of your organization, or of the latest version of an existing
    # SSM document.
    #
    # Only one version of a document can be in the APPROVED state at a time.
    # When a new version is approved, the status of the previous version
    # changes to REJECTED.
    #
    # Only one version of a document can be in review, or PENDING, at a
    # time.
    member review_status : (AWS::SSM::ReviewStatus | ::String), "ReviewStatus", converter: AWS::SSM::Converters::ReviewStatus

    # The comment entered by a reviewer as part of their document review
    # response.
    member comment : ::Array(AWS::SSM::DocumentReviewCommentSource), "Comment"

    # The user in your organization assigned to review a document request.
    member reviewer : ::String, "Reviewer"

    define_shape_methods
  end

  # Information about a document approval review.
  class DocumentReviews
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The action to take on a document approval review request.
    member action : (AWS::SSM::DocumentReviewAction | ::String), "Action", converter: AWS::SSM::Converters::DocumentReviewAction, required: true

    # A comment entered by a user in your organization about the document
    # review request.
    member comment : ::Array(AWS::SSM::DocumentReviewCommentSource), "Comment"

    define_shape_methods
  end

  # The status of a document.
  ::AWS::Core.define_aws_enum(::AWS::SSM::DocumentStatus, DocumentStatus,
    {Creating, "Creating", ""},
    {Active, "Active", ""},
    {Updating, "Updating", ""},
    {Deleting, "Deleting", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::DocumentType, DocumentType,
    {Command, "Command", ""},
    {Policy, "Policy", ""},
    {Automation, "Automation", ""},
    {Session, "Session", ""},
    {Package, "Package", ""},
    {ApplicationConfiguration, "ApplicationConfiguration", ""},
    {ApplicationConfigurationSchema, "ApplicationConfigurationSchema", ""},
    {DeploymentStrategy, "DeploymentStrategy", ""},
    {ChangeCalendar, "ChangeCalendar", ""},
    {ChangeTemplate, "Automation.ChangeTemplate", ""},
    {ProblemAnalysis, "ProblemAnalysis", ""},
    {ProblemAnalysisTemplate, "ProblemAnalysisTemplate", ""},
    {CloudFormation, "CloudFormation", ""},
    {ConformancePackTemplate, "ConformancePackTemplate", ""},
    {QuickSetup, "QuickSetup", ""},
    {ManualApprovalPolicy, "ManualApprovalPolicy", ""},
    {AutoApprovalPolicy, "AutoApprovalPolicy", ""},
  )

  # Version information about the document.
  class DocumentVersionInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The document name.
    member name : ::String, "Name"

    # The friendly name of the SSM document. This value can differ for each
    # version of the document. If you want to update this value, see
    # UpdateDocument.
    member display_name : ::String, "DisplayName"

    # The document version.
    member document_version : ::String, "DocumentVersion"

    # The version of the artifact associated with the document. For example,
    # 12.6. This value is unique across all versions of a document, and
    # can't be changed.
    member version_name : ::String, "VersionName"

    # The date the document was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # An identifier for the default version of the document.
    member is_default_version : ::Bool, "IsDefaultVersion", default: false

    # The document format, either JSON or YAML.
    member document_format : (AWS::SSM::DocumentFormat | ::String), "DocumentFormat", converter: AWS::SSM::Converters::DocumentFormat

    # The status of the SSM document, such as `Creating`, `Active`,
    # `Failed`, and `Deleting`.
    member status : (AWS::SSM::DocumentStatus | ::String), "Status", converter: AWS::SSM::Converters::DocumentStatus

    # A message returned by Amazon Web Services Systems Manager that
    # explains the `Status` value. For example, a `Failed` status might be
    # explained by the `StatusInformation` message, "The specified S3 bucket
    # doesn't exist. Verify that the URL of the S3 bucket is correct."
    member status_information : ::String, "StatusInformation"

    # The current status of the approval review for the latest version of
    # the document.
    member review_status : (AWS::SSM::ReviewStatus | ::String), "ReviewStatus", converter: AWS::SSM::Converters::ReviewStatus

    # This field specifies the cloud providers that this version of the
    # document can run against.
    member cloud_providers : ::Array((AWS::SSM::CloudProvider | ::String)), "CloudProviders", converter: ::JSON::ArrayConverter(AWS::SSM::Converters::CloudProvider)

    define_shape_methods
  end

  struct DocumentVersionLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The document has too many versions. Delete one or more document versions
  # and try again.
  class DocumentVersionLimitExceeded < ServiceError
    json_error DocumentVersionLimitExceededPayload, message: message, message_key: "Message"
  end

  struct DoesNotExistExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Error returned when the ID specified for a resource, such as a
  # maintenance window or patch baseline, doesn't exist.
  #
  # For information about resource quotas in Amazon Web Services Systems
  # Manager, see [Systems Manager service
  # quotas](https://docs.aws.amazon.com/general/latest/gr/ssm.html#limits_ssm)
  # in the *Amazon Web Services General Reference*.
  class DoesNotExistException < ServiceError
    json_error DoesNotExistExceptionPayload, message: message, message_key: "Message"
  end

  struct DuplicateDocumentContentPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The content of the association document matches another document. Change
  # the content of the document and try again.
  class DuplicateDocumentContent < ServiceError
    json_error DuplicateDocumentContentPayload, message: message, message_key: "Message"
  end

  struct DuplicateDocumentVersionNamePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The version name has already been used in this document. Specify a
  # different version name, and then try again.
  class DuplicateDocumentVersionName < ServiceError
    json_error DuplicateDocumentVersionNamePayload, message: message, message_key: "Message"
  end

  struct DuplicateInstanceIdPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # You can't specify a managed node ID in more than one association.
  class DuplicateInstanceId < ServiceError
    json_error DuplicateInstanceIdPayload
  end

  # The `EffectivePatch` structure defines metadata about a patch along with
  # the approval state of the patch in a particular patch baseline. The
  # approval state includes information about whether the patch is currently
  # approved, due to be approved by a rule, explicitly approved, or
  # explicitly rejected and the date the patch was or will be approved.
  class EffectivePatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides metadata for a patch, including information such as the KB
    # ID, severity, classification and a URL for where more information can
    # be obtained about the patch.
    member patch : AWS::SSM::Patch, "Patch"

    # The status of the patch in a patch baseline. This includes information
    # about whether the patch is currently approved, due to be approved by a
    # rule, explicitly approved, or explicitly rejected and the date the
    # patch was or will be approved.
    member patch_status : AWS::SSM::PatchStatus, "PatchStatus"

    define_shape_methods
  end

  # Information about the inputs for an execution preview.
  module ExecutionInputs
    module Readers
      define_variant_readers(
        {as_automation, Variants::Automation, AWS::SSM::AutomationExecutionInputs},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about the optional inputs that can be specified for an
      # automation execution preview.
      class Automation
        getter value : AWS::SSM::AutomationExecutionInputs

        def initialize(@value : AWS::SSM::AutomationExecutionInputs)
        end

        include Readers
        override_variant_reader(as_automation, AWS::SSM::AutomationExecutionInputs)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSM::AutomationExecutionInputs.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Automation | Unknown

    define_variant_factories(
      {automation, Automation, AWS::SSM::AutomationExecutionInputs},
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
                 when "Automation" then Variants::Automation.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ExecutionInputs",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ExecutionInputs",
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
              in Variants::Automation then "Automation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSM::ExecutionInputs::Unknown"))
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
        pull.read_array { arr << ::AWS::SSM::ExecutionInputs.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSM::ExecutionInputs.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSM::ExecutionInputs.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSM::ExecutionInputs.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ExecutionMode, ExecutionMode,
    {Auto, "Auto", ""},
    {Interactive, "Interactive", ""},
  )

  # Information about the changes that would be made if an execution were run.
  module ExecutionPreview
    module Readers
      define_variant_readers(
        {as_automation, Variants::Automation, AWS::SSM::AutomationExecutionPreview},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about the changes that would be made if an Automation
      # workflow were run.
      class Automation
        getter value : AWS::SSM::AutomationExecutionPreview

        def initialize(@value : AWS::SSM::AutomationExecutionPreview)
        end

        include Readers
        override_variant_reader(as_automation, AWS::SSM::AutomationExecutionPreview)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSM::AutomationExecutionPreview.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Automation | Unknown

    define_variant_factories(
      {automation, Automation, AWS::SSM::AutomationExecutionPreview},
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
                 when "Automation" then Variants::Automation.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ExecutionPreview",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ExecutionPreview",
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
              in Variants::Automation then "Automation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSM::ExecutionPreview::Unknown"))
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
        pull.read_array { arr << ::AWS::SSM::ExecutionPreview.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSM::ExecutionPreview.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSM::ExecutionPreview.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSM::ExecutionPreview.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ExecutionPreviewStatus, ExecutionPreviewStatus,
    {Pending, "Pending", ""},
    {InProgress, "InProgress", ""},
    {Success, "Success", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::ExternalAlarmState, ExternalAlarmState,
    {Unknown, "UNKNOWN", ""},
    {Alarm, "ALARM", ""},
  )

  # Describes a failed association.
  class FailedCreateAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association.
    member entry : AWS::SSM::CreateAssociationBatchRequestEntry, "Entry"

    # A description of the failure.
    member message : ::String, "Message"

    # The source of the failure.
    member fault : (AWS::SSM::Fault | ::String), "Fault", converter: AWS::SSM::Converters::Fault

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entry="
      io << "[REDACTED]"
      io << ", message="
      @message.inspect(io)
      io << ", fault="
      @fault.inspect(io)
      io << ">"
    end
  end

  # Information about an Automation failure.
  class FailureDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The stage of the Automation execution when the failure occurred. The
    # stages include the following: InputValidation, PreVerification,
    # Invocation, PostVerification.
    member failure_stage : ::String, "FailureStage"

    # The type of Automation failure. Failure types include the following:
    # Action, Permission, Throttling, Verification, Internal.
    member failure_type : ::String, "FailureType"

    # Detailed information about the Automation step failure.
    member details : ::Hash(::String, ::Array(::String)), "Details"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::Fault, Fault,
    {Client, "Client", ""},
    {Server, "Server", ""},
    {Unknown, "Unknown", ""},
  )

  struct FeatureNotAvailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You attempted to register a `LAMBDA` or `STEP_FUNCTIONS` task in a
  # region where the corresponding service isn't available.
  class FeatureNotAvailableException < ServiceError
    json_error FeatureNotAvailableExceptionPayload, message: message, message_key: "Message"
  end

  # The access details and targets for connecting to a Google Cloud Platform
  # (GCP) environment, including the workload identity pool provider and
  # service account used for authentication and the projects to target.
  class GcpConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full resource name of the GCP workload identity pool provider used
    # for authentication.
    member workload_identity_pool_provider : ::String, "WorkloadIdentityPoolProvider", required: true

    # **Required.**
    # The email address of the GCP service account used for authentication.
    member service_account_email : ::String, "ServiceAccountEmail", required: true

    # The ID of the GCP organization.
    member organization_id : ::String, "OrganizationId"

    # The target GCP projects for the cloud connector.
    member targets : AWS::SSM::GcpConfigurationTargets::Type, "Targets", converter: AWS::SSM::GcpConfigurationTargets

    define_shape_methods
  end

  # The target resources in the GCP environment.
  module GcpConfigurationTargets
    module Readers
      define_variant_readers(
        {as_projects, Variants::Projects, ::Array(AWS::SSM::GcpProject)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A list of GCP projects to target.
      class Projects
        getter value : ::Array(AWS::SSM::GcpProject)

        def initialize(@value : ::Array(AWS::SSM::GcpProject))
        end

        include Readers
        override_variant_reader(as_projects, ::Array(AWS::SSM::GcpProject))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::SSM::GcpProject
          pull.read_array { arr << AWS::SSM::GcpProject.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Projects | Unknown

    define_variant_factories(
      {projects, Projects, ::Array(AWS::SSM::GcpProject)},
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
                 when "Projects" then Variants::Projects.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GcpConfigurationTargets",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GcpConfigurationTargets",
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
              in Variants::Projects then "Projects"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSM::GcpConfigurationTargets::Unknown"))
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
        pull.read_array { arr << ::AWS::SSM::GcpConfigurationTargets.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSM::GcpConfigurationTargets.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSM::GcpConfigurationTargets.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSM::GcpConfigurationTargets.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about a GCP project targeted by the cloud connector.
  class GcpProject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the GCP project.
    member project_id : ::String, "ProjectId", required: true

    # The display name of the GCP project.
    member project_display_name : ::String, "ProjectDisplayName"

    define_shape_methods
  end

  class GetAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of a just-in-time node access request.
    member access_request_id : ::String, "AccessRequestId", required: true

    define_shape_methods
  end

  class GetAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The temporary security credentials which can be used to start
    # just-in-time node access sessions.
    member credentials : AWS::SSM::Credentials, "Credentials"

    # The status of the access request.
    member access_request_status : (AWS::SSM::AccessRequestStatus | ::String), "AccessRequestStatus", converter: AWS::SSM::Converters::AccessRequestStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials="
      io << "[REDACTED]"
      io << ", access_request_status="
      @access_request_status.inspect(io)
      io << ">"
    end
  end

  class GetAutomationExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for an existing automation execution to examine.
    # The execution ID is returned by StartAutomationExecution when the
    # execution of an Automation runbook is initiated.
    member automation_execution_id : ::String, "AutomationExecutionId", required: true

    define_shape_methods
  end

  class GetAutomationExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Detailed information about the current state of an automation
    # execution.
    member automation_execution : AWS::SSM::AutomationExecution, "AutomationExecution"

    define_shape_methods
  end

  class GetCalendarStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of Amazon Resource Names (ARNs) of the Systems Manager
    # documents (SSM documents) that represent the calendar entries for
    # which you want to get the state.
    member calendar_names : ::Array(::String), "CalendarNames", required: true

    # (Optional) The specific time for which you want to get calendar state
    # information, in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
    # format. If you don't specify a value or `AtTime`, the current time is
    # used.
    member at_time : ::String, "AtTime"

    define_shape_methods
  end

  class GetCalendarStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state of the calendar. An `OPEN` calendar indicates that actions
    # are allowed to proceed, and a `CLOSED` calendar indicates that actions
    # aren't allowed to proceed.
    member state : (AWS::SSM::CalendarState | ::String), "State", converter: AWS::SSM::Converters::CalendarState

    # The time, as an [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
    # string, that you specified in your command. If you don't specify a
    # time, `GetCalendarState` uses the current time.
    member at_time : ::String, "AtTime"

    # The time, as an [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601)
    # string, that the calendar state will change. If the current calendar
    # state is `OPEN`, `NextTransitionTime` indicates when the calendar
    # state changes to `CLOSED`, and vice-versa.
    member next_transition_time : ::String, "NextTransitionTime"

    define_shape_methods
  end

  class GetCloudConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cloud connector to retrieve information about.
    member cloud_connector_id : ::String, "CloudConnectorId", required: true

    define_shape_methods
  end

  class GetCloudConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the cloud connector.
    member cloud_connector_arn : ::String, "CloudConnectorArn"

    # The friendly name of the cloud connector.
    member display_name : ::String, "DisplayName"

    # The description of the cloud connector.
    member description : ::String, "Description"

    # The ARN of the IAM role used by the cloud connector.
    member role_arn : ::String, "RoleArn"

    # The configuration details for the third-party cloud environment
    # connection.
    member configuration : AWS::SSM::CloudConnectorConfiguration::Type, "Configuration", converter: AWS::SSM::CloudConnectorConfiguration

    # The ARN of the Amazon Web Services Config connector associated with
    # this cloud connector. This value is returned only if the cloud
    # connector was created with an Amazon Web Services Config connector.
    member config_connector_arn : ::String, "ConfigConnectorArn"

    # The date and time the cloud connector was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the cloud connector was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetCommandInvocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # (Required) The parent command ID of the invocation plugin.
    member command_id : ::String, "CommandId", required: true

    # **Required.**
    # (Required) The ID of the managed node targeted by the command. A
    # *managed node* can be an Amazon Elastic Compute Cloud (Amazon EC2)
    # instance, edge device, and on-premises server or VM in your hybrid
    # environment that is configured for Amazon Web Services Systems
    # Manager.
    member instance_id : ::String, "InstanceId", required: true

    # The name of the step for which you want detailed results. If the
    # document contains only one step, you can omit the name and details for
    # that step. If the document contains more than one step, you must
    # specify the name of the step for which you want to view details. Be
    # sure to specify the name of the step, not the name of a plugin like
    # `aws:RunShellScript`.
    #
    # To find the `PluginName`, check the document content and find the name
    # of the step you want details for. Alternatively, use
    # ListCommandInvocations with the `CommandId` and `Details` parameters.
    # The `PluginName` is the `Name` attribute of the `CommandPlugin` object
    # in the `CommandPlugins` list.
    member plugin_name : ::String, "PluginName"

    define_shape_methods
  end

  class GetCommandInvocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parent command ID of the invocation plugin.
    member command_id : ::String, "CommandId"

    # The ID of the managed node targeted by the command. A *managed node*
    # can be an Amazon Elastic Compute Cloud (Amazon EC2) instance, edge
    # device, or on-premises server or VM in your hybrid environment that is
    # configured for Amazon Web Services Systems Manager.
    member instance_id : ::String, "InstanceId"

    # The comment text for the command.
    member comment : ::String, "Comment"

    # The name of the document that was run. For example,
    # `AWS-RunShellScript`.
    member document_name : ::String, "DocumentName"

    # The Systems Manager document (SSM document) version used in the
    # request.
    member document_version : ::String, "DocumentVersion"

    # The name of the plugin, or *step name*, for which details are
    # reported. For example, `aws:RunShellScript` is a plugin.
    member plugin_name : ::String, "PluginName"

    # The error level response code for the plugin script. If the response
    # code is `-1`, then the command hasn't started running on the managed
    # node, or it wasn't received by the node.
    member response_code : ::Int32, "ResponseCode", default: 0

    # The date and time the plugin started running. Date and time are
    # written in ISO 8601 format. For example, June 7, 2017 is represented
    # as 2017-06-7. The following sample Amazon Web Services CLI command
    # uses the `InvokedBefore` filter.
    #
    # `aws ssm list-commands --filters
    # key=InvokedBefore,value=2017-06-07T00:00:00Z`
    #
    # If the plugin hasn't started to run, the string is empty.
    member execution_start_date_time : ::String, "ExecutionStartDateTime"

    # Duration since `ExecutionStartDateTime`.
    member execution_elapsed_time : ::String, "ExecutionElapsedTime"

    # The date and time the plugin finished running. Date and time are
    # written in ISO 8601 format. For example, June 7, 2017 is represented
    # as 2017-06-7. The following sample Amazon Web Services CLI command
    # uses the `InvokedAfter` filter.
    #
    # `aws ssm list-commands --filters
    # key=InvokedAfter,value=2017-06-07T00:00:00Z`
    #
    # If the plugin hasn't started to run, the string is empty.
    member execution_end_date_time : ::String, "ExecutionEndDateTime"

    # The status of this invocation plugin. This status can be different
    # than `StatusDetails`.
    member status : (AWS::SSM::CommandInvocationStatus | ::String), "Status", converter: AWS::SSM::Converters::CommandInvocationStatus

    # A detailed status of the command execution for an invocation.
    # `StatusDetails` includes more information than `Status` because it
    # includes states resulting from error and concurrency control
    # parameters. `StatusDetails` can show different results than `Status`.
    # For more information about these statuses, see [Understanding command
    # statuses](https://docs.aws.amazon.com/systems-manager/latest/userguide/monitor-commands.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    # `StatusDetails` can be one of the following values:
    #
    # - Pending: The command hasn't been sent to the managed node.
    # - In Progress: The command has been sent to the managed node but
    #   hasn't reached a terminal state.
    # - Delayed: The system attempted to send the command to the target, but
    #   the target wasn't available. The managed node might not be available
    #   because of network issues, because the node was stopped, or for
    #   similar reasons. The system will try to send the command again.
    # - Success: The command or plugin ran successfully. This is a terminal
    #   state.
    # - Delivery Timed Out: The command wasn't delivered to the managed node
    #   before the delivery timeout expired. Delivery timeouts don't count
    #   against the parent command's `MaxErrors` limit, but they do
    #   contribute to whether the parent command status is Success or
    #   Incomplete. This is a terminal state.
    # - Execution Timed Out: The command started to run on the managed node,
    #   but the execution wasn't complete before the timeout expired.
    #   Execution timeouts count against the `MaxErrors` limit of the parent
    #   command. This is a terminal state.
    # - Failed: The command wasn't run successfully on the managed node. For
    #   a plugin, this indicates that the result code wasn't zero. For a
    #   command invocation, this indicates that the result code for one or
    #   more plugins wasn't zero. Invocation failures count against the
    #   `MaxErrors` limit of the parent command. This is a terminal state.
    # - Cancelled: The command was terminated before it was completed. This
    #   is a terminal state.
    # - Undeliverable: The command can't be delivered to the managed node.
    #   The node might not exist or might not be responding. Undeliverable
    #   invocations don't count against the parent command's `MaxErrors`
    #   limit and don't contribute to whether the parent command status is
    #   Success or Incomplete. This is a terminal state.
    # - Terminated: The parent command exceeded its `MaxErrors` limit and
    #   subsequent command invocations were canceled by the system. This is
    #   a terminal state.
    member status_details : ::String, "StatusDetails"

    # The first 24,000 characters written by the plugin to `stdout`. If the
    # command hasn't finished running, if `ExecutionStatus` is neither
    # Succeeded nor Failed, then this string is empty.
    member standard_output_content : ::String, "StandardOutputContent"

    # The URL for the complete text written by the plugin to `stdout` in
    # Amazon Simple Storage Service (Amazon S3). If an S3 bucket wasn't
    # specified, then this string is empty.
    member standard_output_url : ::String, "StandardOutputUrl"

    # The first 8,000 characters written by the plugin to `stderr`. If the
    # command hasn't finished running, then this string is empty.
    member standard_error_content : ::String, "StandardErrorContent"

    # The URL for the complete text written by the plugin to `stderr`. If
    # the command hasn't finished running, then this string is empty.
    member standard_error_url : ::String, "StandardErrorUrl"

    # Amazon CloudWatch Logs information where Systems Manager sent the
    # command output.
    member cloud_watch_output_config : AWS::SSM::CloudWatchOutputConfig, "CloudWatchOutputConfig"

    define_shape_methods
  end

  class GetConnectionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The managed node ID.
    member target : ::String, "Target", required: true

    define_shape_methods
  end

  class GetConnectionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the managed node to check connection status.
    member target : ::String, "Target"

    # The status of the connection to the managed node.
    member status : (AWS::SSM::ConnectionStatus | ::String), "Status", converter: AWS::SSM::Converters::ConnectionStatus

    define_shape_methods
  end

  class GetDefaultPatchBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the default patch baseline for the specified operating system.
    member operating_system : (AWS::SSM::OperatingSystem | ::String), "OperatingSystem", converter: AWS::SSM::Converters::OperatingSystem

    define_shape_methods
  end

  class GetDefaultPatchBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the default patch baseline.
    member baseline_id : ::String, "BaselineId"

    # The operating system for the returned patch baseline.
    member operating_system : (AWS::SSM::OperatingSystem | ::String), "OperatingSystem", converter: AWS::SSM::Converters::OperatingSystem

    define_shape_methods
  end

  class GetDeployablePatchSnapshotForInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the managed node for which the appropriate patch snapshot
    # should be retrieved.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The snapshot ID provided by the user when running
    # `AWS-RunPatchBaseline`.
    member snapshot_id : ::String, "SnapshotId", required: true

    # Defines the basic information about a patch baseline override.
    member baseline_override : AWS::SSM::BaselineOverride, "BaselineOverride"

    # Specifies whether to use S3 dualstack endpoints for the patch snapshot
    # download URL. Set to `true` to receive a presigned URL that supports
    # both IPv4 and IPv6 connectivity. Set to `false` to use standard
    # IPv4-only endpoints. Default is `false`. This parameter is required
    # for managed nodes in IPv6-only environments.
    member use_s3_dual_stack_endpoint : ::Bool, "UseS3DualStackEndpoint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", snapshot_id="
      @snapshot_id.inspect(io)
      io << ", baseline_override="
      io << "[REDACTED]"
      io << ", use_s3_dual_stack_endpoint="
      @use_s3_dual_stack_endpoint.inspect(io)
      io << ">"
    end
  end

  class GetDeployablePatchSnapshotForInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The managed node ID.
    member instance_id : ::String, "InstanceId"

    # The user-defined snapshot ID.
    member snapshot_id : ::String, "SnapshotId"

    # A pre-signed Amazon Simple Storage Service (Amazon S3) URL that can be
    # used to download the patch snapshot.
    member snapshot_download_url : ::String, "SnapshotDownloadUrl"

    # Returns the specific operating system (for example Windows Server 2012
    # or Amazon Linux 2015.09) on the managed node for the specified patch
    # snapshot.
    member product : ::String, "Product"

    define_shape_methods
  end

  class GetDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the SSM document.
    member name : ::String, "Name", required: true

    # An optional field specifying the version of the artifact associated
    # with the document. For example, 12.6. This value is unique across all
    # versions of a document and can't be changed.
    member version_name : ::String, "VersionName"

    # The document version for which you want information.
    member document_version : ::String, "DocumentVersion"

    # Returns the document in the specified format. The document format can
    # be either JSON or YAML. JSON is the default format.
    member document_format : (AWS::SSM::DocumentFormat | ::String), "DocumentFormat", converter: AWS::SSM::Converters::DocumentFormat

    define_shape_methods
  end

  class GetDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the SSM document.
    member name : ::String, "Name"

    # The date the SSM document was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The friendly name of the SSM document. This value can differ for each
    # version of the document. If you want to update this value, see
    # UpdateDocument.
    member display_name : ::String, "DisplayName"

    # The version of the artifact associated with the document. For example,
    # 12.6. This value is unique across all versions of a document, and
    # can't be changed.
    member version_name : ::String, "VersionName"

    # The document version.
    member document_version : ::String, "DocumentVersion"

    # The status of the SSM document, such as `Creating`, `Active`,
    # `Updating`, `Failed`, and `Deleting`.
    member status : (AWS::SSM::DocumentStatus | ::String), "Status", converter: AWS::SSM::Converters::DocumentStatus

    # A message returned by Amazon Web Services Systems Manager that
    # explains the `Status` value. For example, a `Failed` status might be
    # explained by the `StatusInformation` message, "The specified S3 bucket
    # doesn't exist. Verify that the URL of the S3 bucket is correct."
    member status_information : ::String, "StatusInformation"

    # The contents of the SSM document.
    member content : ::String, "Content"

    # The document type.
    member document_type : (AWS::SSM::DocumentType | ::String), "DocumentType", converter: AWS::SSM::Converters::DocumentType

    # The document format, either JSON or YAML.
    member document_format : (AWS::SSM::DocumentFormat | ::String), "DocumentFormat", converter: AWS::SSM::Converters::DocumentFormat

    # A list of SSM documents required by a document. For example, an
    # `ApplicationConfiguration` document requires an
    # `ApplicationConfigurationSchema` document.
    member requires : ::Array(AWS::SSM::DocumentRequires), "Requires"

    # A description of the document attachments, including names, locations,
    # sizes, and so on.
    member attachments_content : ::Array(AWS::SSM::AttachmentContent), "AttachmentsContent"

    # The current review status of a new custom Systems Manager document
    # (SSM document) created by a member of your organization, or of the
    # latest version of an existing SSM document.
    #
    # Only one version of an SSM document can be in the APPROVED state at a
    # time. When a new version is approved, the status of the previous
    # version changes to REJECTED.
    #
    # Only one version of an SSM document can be in review, or PENDING, at a
    # time.
    member review_status : (AWS::SSM::ReviewStatus | ::String), "ReviewStatus", converter: AWS::SSM::Converters::ReviewStatus

    define_shape_methods
  end

  class GetExecutionPreviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the existing execution preview.
    member execution_preview_id : ::String, "ExecutionPreviewId", required: true

    define_shape_methods
  end

  class GetExecutionPreviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The generated ID for the existing execution preview.
    member execution_preview_id : ::String, "ExecutionPreviewId"

    # A UTC timestamp indicating when the execution preview operation ended.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the execution preview operation.
    member status : (AWS::SSM::ExecutionPreviewStatus | ::String), "Status", converter: AWS::SSM::Converters::ExecutionPreviewStatus

    # Supplemental information about the current status of the execution
    # preview.
    member status_message : ::String, "StatusMessage"

    member execution_preview : AWS::SSM::ExecutionPreview::Type, "ExecutionPreview", converter: AWS::SSM::ExecutionPreview

    define_shape_methods
  end

  class GetInventoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more filters. Use a filter to return a more specific list of
    # results.
    member filters : ::Array(AWS::SSM::InventoryFilter), "Filters"

    # Returns counts of inventory types based on one or more expressions.
    # For example, if you aggregate by using an expression that uses the
    # `AWS:InstanceInformation.PlatformType` type, you can see a count of
    # how many Windows and Linux managed nodes exist in your inventoried
    # fleet.
    member aggregators : ::Array(AWS::SSM::InventoryAggregator), "Aggregators"

    # The list of inventory item types to return.
    member result_attributes : ::Array(AWS::SSM::ResultAttribute), "ResultAttributes"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetInventoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Collection of inventory entities such as a collection of managed node
    # inventory.
    member entities : ::Array(AWS::SSM::InventoryResultEntity), "Entities"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetInventorySchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of inventory item to return.
    member type_name : ::String, "TypeName"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # Returns inventory schemas that support aggregation. For example, this
    # call returns the `AWS:InstanceInformation` type, because it supports
    # aggregation based on the `PlatformName`, `PlatformType`, and
    # `PlatformVersion` attributes.
    member aggregator : ::Bool, "Aggregator"

    # Returns the sub-type schema for a specified inventory type.
    member sub_type : ::Bool, "SubType"

    define_shape_methods
  end

  class GetInventorySchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Inventory schemas returned by the request.
    member schemas : ::Array(AWS::SSM::InventoryItemSchema), "Schemas"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetMaintenanceWindowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window execution that includes the task.
    member window_execution_id : ::String, "WindowExecutionId", required: true

    define_shape_methods
  end

  class GetMaintenanceWindowExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window execution.
    member window_execution_id : ::String, "WindowExecutionId"

    # The ID of the task executions from the maintenance window execution.
    member task_ids : ::Array(::String), "TaskIds"

    # The status of the maintenance window execution.
    member status : (AWS::SSM::MaintenanceWindowExecutionStatus | ::String), "Status", converter: AWS::SSM::Converters::MaintenanceWindowExecutionStatus

    # The details explaining the status. Not available for all status
    # values.
    member status_details : ::String, "StatusDetails"

    # The time the maintenance window started running.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the maintenance window finished running.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetMaintenanceWindowExecutionTaskInvocationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window execution for which the task is a
    # part.
    member window_execution_id : ::String, "WindowExecutionId", required: true

    # **Required.**
    # The ID of the specific task in the maintenance window task that should
    # be retrieved.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The invocation ID to retrieve.
    member invocation_id : ::String, "InvocationId", required: true

    define_shape_methods
  end

  class GetMaintenanceWindowExecutionTaskInvocationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maintenance window execution ID.
    member window_execution_id : ::String, "WindowExecutionId"

    # The task execution ID.
    member task_execution_id : ::String, "TaskExecutionId"

    # The invocation ID.
    member invocation_id : ::String, "InvocationId"

    # The execution ID.
    member execution_id : ::String, "ExecutionId"

    # Retrieves the task type for a maintenance window.
    member task_type : (AWS::SSM::MaintenanceWindowTaskType | ::String), "TaskType", converter: AWS::SSM::Converters::MaintenanceWindowTaskType

    # The parameters used at the time that the task ran.
    member parameters : ::String, "Parameters"

    # The task status for an invocation.
    member status : (AWS::SSM::MaintenanceWindowExecutionStatus | ::String), "Status", converter: AWS::SSM::Converters::MaintenanceWindowExecutionStatus

    # The details explaining the status. Details are only available for
    # certain status values.
    member status_details : ::String, "StatusDetails"

    # The time that the task started running on the target.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the task finished running on the target.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # User-provided value to be included in any Amazon CloudWatch Events or
    # Amazon EventBridge events raised while running tasks for these targets
    # in this maintenance window.
    member owner_information : ::String, "OwnerInformation"

    # The maintenance window target ID.
    member window_target_id : ::String, "WindowTargetId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_execution_id="
      @window_execution_id.inspect(io)
      io << ", task_execution_id="
      @task_execution_id.inspect(io)
      io << ", invocation_id="
      @invocation_id.inspect(io)
      io << ", execution_id="
      @execution_id.inspect(io)
      io << ", task_type="
      @task_type.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", status_details="
      @status_details.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", owner_information="
      io << "[REDACTED]"
      io << ", window_target_id="
      @window_target_id.inspect(io)
      io << ">"
    end
  end

  class GetMaintenanceWindowExecutionTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window execution that includes the task.
    member window_execution_id : ::String, "WindowExecutionId", required: true

    # **Required.**
    # The ID of the specific task execution in the maintenance window task
    # that should be retrieved.
    member task_id : ::String, "TaskId", required: true

    define_shape_methods
  end

  class GetMaintenanceWindowExecutionTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window execution that includes the task.
    member window_execution_id : ::String, "WindowExecutionId"

    # The ID of the specific task execution in the maintenance window task
    # that was retrieved.
    member task_execution_id : ::String, "TaskExecutionId"

    # The Amazon Resource Name (ARN) of the task that ran.
    member task_arn : ::String, "TaskArn"

    # The role that was assumed when running the task.
    member service_role : ::String, "ServiceRole"

    # The type of task that was run.
    member type_ : (AWS::SSM::MaintenanceWindowTaskType | ::String), "Type", converter: AWS::SSM::Converters::MaintenanceWindowTaskType

    # The parameters passed to the task when it was run.
    #
    # **Note:**
    #
    # `TaskParameters` has been deprecated. To specify parameters to pass to
    # a task when it runs, instead use the `Parameters` option in the
    # `TaskInvocationParameters` structure. For information about how
    # Systems Manager handles these options for the supported maintenance
    # window task types, see MaintenanceWindowTaskInvocationParameters.
    #
    # The map has the following format:
    #
    # - `Key`: string, between 1 and 255 characters
    # - `Value`: an array of strings, each between 1 and 255 characters
    member task_parameters : ::Array(::Hash(::String, AWS::SSM::MaintenanceWindowTaskParameterValueExpression)), "TaskParameters"

    # The priority of the task.
    member priority : ::Int32, "Priority", default: 0

    # The defined maximum number of task executions that could be run in
    # parallel.
    member max_concurrency : ::String, "MaxConcurrency"

    # The defined maximum number of task execution errors allowed before
    # scheduling of the task execution would have been stopped.
    member max_errors : ::String, "MaxErrors"

    # The status of the task.
    member status : (AWS::SSM::MaintenanceWindowExecutionStatus | ::String), "Status", converter: AWS::SSM::Converters::MaintenanceWindowExecutionStatus

    # The details explaining the status. Not available for all status
    # values.
    member status_details : ::String, "StatusDetails"

    # The time the task execution started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the task execution completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The details for the CloudWatch alarm you applied to your maintenance
    # window task.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    # The CloudWatch alarms that were invoked by the maintenance window
    # task.
    member triggered_alarms : ::Array(AWS::SSM::AlarmStateInformation), "TriggeredAlarms"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_execution_id="
      @window_execution_id.inspect(io)
      io << ", task_execution_id="
      @task_execution_id.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", service_role="
      @service_role.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", task_parameters="
      io << "[REDACTED]"
      io << ", priority="
      @priority.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_details="
      @status_details.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ", triggered_alarms="
      @triggered_alarms.inspect(io)
      io << ">"
    end
  end

  class GetMaintenanceWindowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window for which you want to retrieve
    # information.
    member window_id : ::String, "WindowId", required: true

    define_shape_methods
  end

  class GetMaintenanceWindowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the created maintenance window.
    member window_id : ::String, "WindowId"

    # The name of the maintenance window.
    member name : ::String, "Name"

    # The description of the maintenance window.
    member description : ::String, "Description"

    # The date and time, in ISO-8601 Extended format, for when the
    # maintenance window is scheduled to become active. The maintenance
    # window won't run before this specified time.
    member start_date : ::String, "StartDate"

    # The date and time, in ISO-8601 Extended format, for when the
    # maintenance window is scheduled to become inactive. The maintenance
    # window won't run after this specified time.
    member end_date : ::String, "EndDate"

    # The schedule of the maintenance window in the form of a cron or rate
    # expression.
    member schedule : ::String, "Schedule"

    # The time zone that the scheduled maintenance window executions are
    # based on, in Internet Assigned Numbers Authority (IANA) format. For
    # example: "America/Los_Angeles", "UTC", or "Asia/Seoul". For more
    # information, see the [Time Zone
    # Database](https://www.iana.org/time-zones) on the IANA website.
    member schedule_timezone : ::String, "ScheduleTimezone"

    # The number of days to wait to run a maintenance window after the
    # scheduled cron expression date and time.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # The next time the maintenance window will actually run, taking into
    # account any specified times for the maintenance window to become
    # active or inactive.
    member next_execution_time : ::String, "NextExecutionTime"

    # The duration of the maintenance window in hours.
    member duration : ::Int32, "Duration"

    # The number of hours before the end of the maintenance window that
    # Amazon Web Services Systems Manager stops scheduling new tasks for
    # execution.
    member cutoff : ::Int32, "Cutoff", default: 0

    # Whether targets must be registered with the maintenance window before
    # tasks can be defined for those targets.
    member allow_unassociated_targets : ::Bool, "AllowUnassociatedTargets", default: false

    # Indicates whether the maintenance window is enabled.
    member enabled : ::Bool, "Enabled", default: false

    # The date the maintenance window was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the maintenance window was last modified.
    member modified_date : ::Time, "ModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", start_date="
      @start_date.inspect(io)
      io << ", end_date="
      @end_date.inspect(io)
      io << ", schedule="
      @schedule.inspect(io)
      io << ", schedule_timezone="
      @schedule_timezone.inspect(io)
      io << ", schedule_offset="
      @schedule_offset.inspect(io)
      io << ", next_execution_time="
      @next_execution_time.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", cutoff="
      @cutoff.inspect(io)
      io << ", allow_unassociated_targets="
      @allow_unassociated_targets.inspect(io)
      io << ", enabled="
      @enabled.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", modified_date="
      @modified_date.inspect(io)
      io << ">"
    end
  end

  class GetMaintenanceWindowTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maintenance window ID that includes the task to retrieve.
    member window_id : ::String, "WindowId", required: true

    # **Required.**
    # The maintenance window task ID to retrieve.
    member window_task_id : ::String, "WindowTaskId", required: true

    define_shape_methods
  end

  class GetMaintenanceWindowTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The retrieved maintenance window ID.
    member window_id : ::String, "WindowId"

    # The retrieved maintenance window task ID.
    member window_task_id : ::String, "WindowTaskId"

    # The targets where the task should run.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The resource that the task used during execution. For `RUN_COMMAND`
    # and `AUTOMATION` task types, the value of `TaskArn` is the SSM
    # document name/ARN. For `LAMBDA` tasks, the value is the function
    # name/ARN. For `STEP_FUNCTIONS` tasks, the value is the state machine
    # ARN.
    member task_arn : ::String, "TaskArn"

    # The Amazon Resource Name (ARN) of the IAM service role for Amazon Web
    # Services Systems Manager to assume when running a maintenance window
    # task. If you do not specify a service role ARN, Systems Manager uses a
    # service-linked role in your account. If no appropriate service-linked
    # role for Systems Manager exists in your account, it is created when
    # you run `RegisterTaskWithMaintenanceWindow`.
    #
    # However, for an improved security posture, we strongly recommend
    # creating a custom policy and custom service role for running your
    # maintenance window tasks. The policy can be crafted to provide only
    # the permissions needed for your particular maintenance window tasks.
    # For more information, see [Setting up Maintenance
    # Windows](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-maintenance-permissions.html)
    # in the in the *Amazon Web Services Systems Manager User Guide*.
    member service_role_arn : ::String, "ServiceRoleArn"

    # The type of task to run.
    member task_type : (AWS::SSM::MaintenanceWindowTaskType | ::String), "TaskType", converter: AWS::SSM::Converters::MaintenanceWindowTaskType

    # The parameters to pass to the task when it runs.
    #
    # **Note:**
    #
    # `TaskParameters` has been deprecated. To specify parameters to pass to
    # a task when it runs, instead use the `Parameters` option in the
    # `TaskInvocationParameters` structure. For information about how
    # Systems Manager handles these options for the supported maintenance
    # window task types, see MaintenanceWindowTaskInvocationParameters.
    member task_parameters : ::Hash(::String, AWS::SSM::MaintenanceWindowTaskParameterValueExpression), "TaskParameters"

    # The parameters to pass to the task when it runs.
    member task_invocation_parameters : AWS::SSM::MaintenanceWindowTaskInvocationParameters, "TaskInvocationParameters"

    # The priority of the task when it runs. The lower the number, the
    # higher the priority. Tasks that have the same priority are scheduled
    # in parallel.
    member priority : ::Int32, "Priority", default: 0

    # The maximum number of targets allowed to run this task in parallel.
    #
    # **Note:**
    #
    # For maintenance window tasks without a target specified, you can't
    # supply a value for this option. Instead, the system inserts a
    # placeholder value of `1`, which may be reported in the response to
    # this command. This value doesn't affect the running of your task and
    # can be ignored.
    member max_concurrency : ::String, "MaxConcurrency"

    # The maximum number of errors allowed before the task stops being
    # scheduled.
    #
    # **Note:**
    #
    # For maintenance window tasks without a target specified, you can't
    # supply a value for this option. Instead, the system inserts a
    # placeholder value of `1`, which may be reported in the response to
    # this command. This value doesn't affect the running of your task and
    # can be ignored.
    member max_errors : ::String, "MaxErrors"

    # The location in Amazon Simple Storage Service (Amazon S3) where the
    # task results are logged.
    #
    # **Note:**
    #
    # `LoggingInfo` has been deprecated. To specify an Amazon Simple Storage
    # Service (Amazon S3) bucket to contain logs, instead use the
    # `OutputS3BucketName` and `OutputS3KeyPrefix` options in the
    # `TaskInvocationParameters` structure. For information about how Amazon
    # Web Services Systems Manager handles these options for the supported
    # maintenance window task types, see
    # MaintenanceWindowTaskInvocationParameters.
    member logging_info : AWS::SSM::LoggingInfo, "LoggingInfo"

    # The retrieved task name.
    member name : ::String, "Name"

    # The retrieved task description.
    member description : ::String, "Description"

    # The action to take on tasks when the maintenance window cutoff time is
    # reached. `CONTINUE_TASK` means that tasks continue to run. For
    # Automation, Lambda, Step Functions tasks, `CANCEL_TASK` means that
    # currently running task invocations continue, but no new task
    # invocations are started. For Run Command tasks, `CANCEL_TASK` means
    # the system attempts to stop the task by sending a `CancelCommand`
    # operation.
    member cutoff_behavior : (AWS::SSM::MaintenanceWindowTaskCutoffBehavior | ::String), "CutoffBehavior", converter: AWS::SSM::Converters::MaintenanceWindowTaskCutoffBehavior

    # The details for the CloudWatch alarm you applied to your maintenance
    # window task.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", window_task_id="
      @window_task_id.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", service_role_arn="
      @service_role_arn.inspect(io)
      io << ", task_type="
      @task_type.inspect(io)
      io << ", task_parameters="
      io << "[REDACTED]"
      io << ", task_invocation_parameters="
      io << "[REDACTED]"
      io << ", priority="
      @priority.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", logging_info="
      @logging_info.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", cutoff_behavior="
      @cutoff_behavior.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ">"
    end
  end

  class GetOpsItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the OpsItem that you want to get.
    member ops_item_id : ::String, "OpsItemId", required: true

    # The OpsItem Amazon Resource Name (ARN).
    member ops_item_arn : ::String, "OpsItemArn"

    define_shape_methods
  end

  class GetOpsItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OpsItem.
    member ops_item : AWS::SSM::OpsItem, "OpsItem"

    define_shape_methods
  end

  class GetOpsMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of an OpsMetadata Object to view.
    member ops_metadata_arn : ::String, "OpsMetadataArn", required: true

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetOpsMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource ID of the Application Manager application.
    member resource_id : ::String, "ResourceId"

    # OpsMetadata for an Application Manager application.
    member metadata : ::Hash(::String, AWS::SSM::MetadataValue), "Metadata"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetOpsSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify the name of a resource data sync to get.
    member sync_name : ::String, "SyncName"

    # Optional filters used to scope down the returned OpsData.
    member filters : ::Array(AWS::SSM::OpsFilter), "Filters"

    # Optional aggregators that return counts of OpsData based on one or
    # more expressions.
    member aggregators : ::Array(AWS::SSM::OpsAggregator), "Aggregators"

    # The OpsData data type to return.
    member result_attributes : ::Array(AWS::SSM::OpsResultAttribute), "ResultAttributes"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetOpsSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of aggregated details and filtered OpsData.
    member entities : ::Array(AWS::SSM::OpsEntity), "Entities"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetParameterHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the parameter for which you
    # want to review history. For parameters shared with you from another
    # account, you must use the full ARN.
    member name : ::String, "Name", required: true

    # Return decrypted values for secure string parameters. This flag is
    # ignored for `String` and `StringList` parameter types.
    member with_decryption : ::Bool, "WithDecryption"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetParameterHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of parameters returned by the request.
    member parameters : ::Array(AWS::SSM::ParameterHistory), "Parameters"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " parameters="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetParameterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the parameter that you want
    # to query. For parameters shared with you from another account, you
    # must use the full ARN.
    #
    # To query by parameter label, use `"Name": "name:label"`. To query by
    # parameter version, use `"Name": "name:version"`.
    #
    # For more information about shared parameters, see [Working with shared
    # parameters](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-shared-parameters.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member name : ::String, "Name", required: true

    # Return decrypted values for secure string parameters. This flag is
    # ignored for `String` and `StringList` parameter types.
    member with_decryption : ::Bool, "WithDecryption"

    define_shape_methods
  end

  class GetParameterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a parameter.
    member parameter : AWS::SSM::Parameter, "Parameter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " parameter="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetParametersByPathRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The hierarchy for the parameter. Hierarchies start with a forward
    # slash (/). The hierarchy is the parameter name except the last part of
    # the parameter. For the API call to succeed, the last part of the
    # parameter name can't be in the path. A parameter name hierarchy can
    # have a maximum of 15 levels. Here is an example of a hierarchy:
    # `/Finance/Prod/IAD/WinServ2016/license33`
    member path : ::String, "Path", required: true

    # Retrieve all parameters within a hierarchy.
    member recursive : ::Bool, "Recursive"

    # Filters to limit the request results.
    #
    # **Note:**
    #
    # The following `Key` values are supported for `GetParametersByPath`:
    # `Type`, `KeyId`, and `Label`.
    #
    # The following `Key` values aren't supported for `GetParametersByPath`:
    # `tag`, `DataType`, `Name`, `Path`, and `Tier`.
    member parameter_filters : ::Array(AWS::SSM::ParameterStringFilter), "ParameterFilters"

    # Retrieve all parameters in a hierarchy with their value decrypted.
    member with_decryption : ::Bool, "WithDecryption"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetParametersByPathResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of parameters found in the specified hierarchy.
    member parameters : ::Array(AWS::SSM::Parameter), "Parameters"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " parameters="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetParametersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names or Amazon Resource Names (ARNs) of the parameters that you
    # want to query. For parameters shared with you from another account,
    # you must use the full ARNs.
    #
    # To query by parameter label, use `"Name": "name:label"`. To query by
    # parameter version, use `"Name": "name:version"`.
    #
    # **Note:**
    #
    # The results for `GetParameters` requests are listed in alphabetical
    # order in query responses.
    #
    # For information about shared parameters, see [Working with shared
    # parameters](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-shared-parameters.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member names : ::Array(::String), "Names", required: true

    # Return decrypted secure string value. Return decrypted values for
    # secure string parameters. This flag is ignored for `String` and
    # `StringList` parameter types.
    member with_decryption : ::Bool, "WithDecryption"

    define_shape_methods
  end

  class GetParametersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of details for a parameter.
    member parameters : ::Array(AWS::SSM::Parameter), "Parameters"

    # A list of parameters that aren't formatted correctly or don't run
    # during an execution.
    member invalid_parameters : ::Array(::String), "InvalidParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " parameters="
      io << "[REDACTED]"
      io << ", invalid_parameters="
      @invalid_parameters.inspect(io)
      io << ">"
    end
  end

  class GetPatchBaselineForPatchGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the patch group whose patch baseline should be retrieved.
    member patch_group : ::String, "PatchGroup", required: true

    # Returns the operating system rule specified for patch groups using the
    # patch baseline. The default value is `WINDOWS`.
    member operating_system : (AWS::SSM::OperatingSystem | ::String), "OperatingSystem", converter: AWS::SSM::Converters::OperatingSystem

    define_shape_methods
  end

  class GetPatchBaselineForPatchGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the patch baseline that should be used for the patch group.
    member baseline_id : ::String, "BaselineId"

    # The name of the patch group.
    member patch_group : ::String, "PatchGroup"

    # The operating system rule specified for patch groups using the patch
    # baseline.
    member operating_system : (AWS::SSM::OperatingSystem | ::String), "OperatingSystem", converter: AWS::SSM::Converters::OperatingSystem

    define_shape_methods
  end

  class GetPatchBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the patch baseline to retrieve.
    #
    # **Note:**
    #
    # To retrieve information about an Amazon Web Services managed patch
    # baseline, specify the full Amazon Resource Name (ARN) of the baseline.
    # For example, for the baseline `AWS-AmazonLinuxDefaultPatchBaseline`,
    # specify
    # `arn:aws:ssm:us-east-2:733109147000:patchbaseline/pb-0e392de35e7c563b7`
    # instead of `pb-0e392de35e7c563b7`.
    member baseline_id : ::String, "BaselineId", required: true

    define_shape_methods
  end

  class GetPatchBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the retrieved patch baseline.
    member baseline_id : ::String, "BaselineId"

    # The name of the patch baseline.
    member name : ::String, "Name"

    # Returns the operating system specified for the patch baseline.
    member operating_system : (AWS::SSM::OperatingSystem | ::String), "OperatingSystem", converter: AWS::SSM::Converters::OperatingSystem

    # A set of global filters used to exclude patches from the baseline.
    member global_filters : AWS::SSM::PatchFilterGroup, "GlobalFilters"

    # A set of rules used to include patches in the baseline.
    member approval_rules : AWS::SSM::PatchRuleGroup, "ApprovalRules"

    # A list of explicitly approved patches for the baseline.
    member approved_patches : ::Array(::String), "ApprovedPatches"

    # Returns the specified compliance severity level for approved patches
    # in the patch baseline.
    member approved_patches_compliance_level : (AWS::SSM::PatchComplianceLevel | ::String), "ApprovedPatchesComplianceLevel", converter: AWS::SSM::Converters::PatchComplianceLevel

    # Indicates whether the list of approved patches includes non-security
    # updates that should be applied to the managed nodes. The default value
    # is `false`. Applies to Linux managed nodes only.
    member approved_patches_enable_non_security : ::Bool, "ApprovedPatchesEnableNonSecurity"

    # A list of explicitly rejected patches for the baseline.
    member rejected_patches : ::Array(::String), "RejectedPatches"

    # The action specified to take on patches included in the
    # `RejectedPatches` list. A patch can be allowed only if it is a
    # dependency of another package, or blocked entirely along with packages
    # that include it as a dependency.
    member rejected_patches_action : (AWS::SSM::PatchAction | ::String), "RejectedPatchesAction", converter: AWS::SSM::Converters::PatchAction

    # Patch groups included in the patch baseline.
    member patch_groups : ::Array(::String), "PatchGroups"

    # The date the patch baseline was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the patch baseline was last modified.
    member modified_date : ::Time, "ModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # A description of the patch baseline.
    member description : ::String, "Description"

    # Information about the patches to use to update the managed nodes,
    # including target operating systems and source repositories. Applies to
    # Linux managed nodes only.
    member sources : ::Array(AWS::SSM::PatchSource), "Sources"

    # Indicates the compliance status of managed nodes for which
    # security-related patches are available but were not approved. This
    # preference is specified when the `CreatePatchBaseline` or
    # `UpdatePatchBaseline` commands are run.
    #
    # Applies to Windows Server managed nodes only.
    member available_security_updates_compliance_status : (AWS::SSM::PatchComplianceStatus | ::String), "AvailableSecurityUpdatesComplianceStatus", converter: AWS::SSM::Converters::PatchComplianceStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " baseline_id="
      @baseline_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", global_filters="
      @global_filters.inspect(io)
      io << ", approval_rules="
      @approval_rules.inspect(io)
      io << ", approved_patches="
      @approved_patches.inspect(io)
      io << ", approved_patches_compliance_level="
      @approved_patches_compliance_level.inspect(io)
      io << ", approved_patches_enable_non_security="
      @approved_patches_enable_non_security.inspect(io)
      io << ", rejected_patches="
      @rejected_patches.inspect(io)
      io << ", rejected_patches_action="
      @rejected_patches_action.inspect(io)
      io << ", patch_groups="
      @patch_groups.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", modified_date="
      @modified_date.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", sources="
      io << "[REDACTED]"
      io << ", available_security_updates_compliance_status="
      @available_security_updates_compliance_status.inspect(io)
      io << ">"
    end
  end

  class GetResourcePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the resource to which the policies are
    # attached.
    member resource_arn : ::String, "ResourceArn", required: true

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class GetResourcePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    # An array of the `Policy` object.
    member policies : ::Array(AWS::SSM::GetResourcePoliciesResponseEntry), "Policies"

    define_shape_methods
  end

  # A resource policy helps you to define the IAM entity (for example, an
  # Amazon Web Services account) that can manage your Systems Manager
  # resources. Currently, `OpsItemGroup` is the only resource that supports
  # Systems Manager resource policies. The resource policy for
  # `OpsItemGroup` enables Amazon Web Services accounts to view and interact
  # with OpsCenter operational work items (OpsItems).
  class GetResourcePoliciesResponseEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A policy ID.
    member policy_id : ::String, "PolicyId"

    # ID of the current policy version. The hash helps to prevent a
    # situation where multiple users attempt to overwrite a policy. You must
    # provide this hash when updating or deleting a policy.
    member policy_hash : ::String, "PolicyHash"

    # A resource policy helps you to define the IAM entity (for example, an
    # Amazon Web Services account) that can manage your Systems Manager
    # resources. Currently, `OpsItemGroup` is the only resource that
    # supports Systems Manager resource policies. The resource policy for
    # `OpsItemGroup` enables Amazon Web Services accounts to view and
    # interact with OpsCenter operational work items (OpsItems).
    member policy : ::String, "Policy"

    define_shape_methods
  end

  # The request body of the GetServiceSetting API operation.
  class GetServiceSettingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the service setting to get. The setting ID can be one of the
    # following.
    #
    # - `/ssm/appmanager/appmanager-enabled`
    # - `/ssm/automation/customer-script-log-destination`
    # - `/ssm/automation/customer-script-log-group-name`
    # - /ssm/automation/enable-adaptive-concurrency
    # - `/ssm/documents/console/public-sharing-permission`
    # - `/ssm/managed-instance/activation-tier`
    # - `/ssm/managed-instance/default-ec2-instance-management-role`
    # - `/ssm/opsinsights/opscenter`
    # - `/ssm/parameter-store/default-parameter-tier`
    # - `/ssm/parameter-store/high-throughput-enabled`
    member setting_id : ::String, "SettingId", required: true

    define_shape_methods
  end

  # The query result body of the GetServiceSetting API operation.
  class GetServiceSettingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query result of the current service setting.
    member service_setting : AWS::SSM::ServiceSetting, "ServiceSetting"

    define_shape_methods
  end

  struct HierarchyLevelLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A hierarchy can have a maximum of 15 levels. For more information, see
    # [About requirements and constraints for parameter
    # names](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-paramstore-su-create.html#sysman-parameter-name-constraints)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member message : ::String, "message"

    define_shape_methods
  end

  # A hierarchy can have a maximum of 15 levels. For more information, see
  # [Requirements and constraints for parameter
  # names](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-parameter-name-constraints.html)
  # in the *Amazon Web Services Systems Manager User Guide*.
  class HierarchyLevelLimitExceededException < ServiceError
    json_error HierarchyLevelLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct HierarchyTypeMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Parameter Store doesn't support changing a parameter type in a
    # hierarchy. For example, you can't change a parameter from a `String`
    # type to a `SecureString` type. You must create a new, unique
    # parameter.
    member message : ::String, "message"

    define_shape_methods
  end

  # Parameter Store doesn't support changing a parameter type in a
  # hierarchy. For example, you can't change a parameter from a `String`
  # type to a `SecureString` type. You must create a new, unique parameter.
  class HierarchyTypeMismatchException < ServiceError
    json_error HierarchyTypeMismatchExceptionPayload, message: message, message_key: "message"
  end

  struct IdempotentParameterMismatchPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Error returned when an idempotent operation is retried and the
  # parameters don't match the original call to the API with the same
  # idempotency token.
  class IdempotentParameterMismatch < ServiceError
    json_error IdempotentParameterMismatchPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ImpactType, ImpactType,
    {Mutating, "Mutating", ""},
    {NonMutating, "NonMutating", ""},
    {Undetermined, "Undetermined", ""},
  )

  struct IncompatiblePolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There is a conflict in the policies specified for this parameter. You
  # can't, for example, specify two Expiration policies for a parameter.
  # Review your policies, and try again.
  class IncompatiblePolicyException < ServiceError
    json_error IncompatiblePolicyExceptionPayload, message: message, message_key: "message"
  end

  # Status information about the aggregated associations.
  class InstanceAggregatedAssociationOverview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Detailed status information about the aggregated associations.
    member detailed_status : ::String, "DetailedStatus"

    # The number of associations for the managed nodes.
    member instance_association_status_aggregated_count : ::Hash(::String, ::Int32), "InstanceAssociationStatusAggregatedCount"

    define_shape_methods
  end

  # One or more association documents on the managed node.
  class InstanceAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association ID.
    member association_id : ::String, "AssociationId"

    # The managed node ID.
    member instance_id : ::String, "InstanceId"

    # The content of the association document for the managed nodes.
    member content : ::String, "Content"

    # Version information for the association on the managed node.
    member association_version : ::String, "AssociationVersion"

    define_shape_methods
  end

  # An S3 bucket where you want to store the results of this request.
  #
  # For the minimal permissions required to enable Amazon S3 output for an
  # association, see [Create an association
  # (console)](https://docs.aws.amazon.com/systems-manager/latest/userguide/state-manager-associations-creating.html#state-manager-associations-console)
  # in the *Systems Manager User Guide*.
  class InstanceAssociationOutputLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An S3 bucket where you want to store the results of this request.
    member s3_location : AWS::SSM::S3OutputLocation, "S3Location"

    define_shape_methods
  end

  # The URL of S3 bucket where you want to store the results of this
  # request.
  class InstanceAssociationOutputUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of S3 bucket where you want to store the results of this
    # request.
    member s3_output_url : AWS::SSM::S3OutputUrl, "S3OutputUrl"

    define_shape_methods
  end

  # Status information about the association.
  class InstanceAssociationStatusInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The association ID.
    member association_id : ::String, "AssociationId"

    # The name of the association.
    member name : ::String, "Name"

    # The association document versions.
    member document_version : ::String, "DocumentVersion"

    # The version of the association applied to the managed node.
    member association_version : ::String, "AssociationVersion"

    # The managed node ID where the association was created.
    member instance_id : ::String, "InstanceId"

    # The date the association ran.
    member execution_date : ::Time, "ExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # Status information about the association.
    member status : ::String, "Status"

    # Detailed status information about the association.
    member detailed_status : ::String, "DetailedStatus"

    # Summary information about association execution.
    member execution_summary : ::String, "ExecutionSummary"

    # An error code returned by the request to create the association.
    member error_code : ::String, "ErrorCode"

    # A URL for an S3 bucket where you want to store the results of this
    # request.
    member output_url : AWS::SSM::InstanceAssociationOutputUrl, "OutputUrl"

    # The name of the association applied to the managed node.
    member association_name : ::String, "AssociationName"

    define_shape_methods
  end

  # Details about a specific managed node.
  class InstanceInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of agent installed on the node.
    member agent_type : ::String, "AgentType"

    # The version number of the agent installed on the node.
    member agent_version : ::String, "AgentVersion"

    # The fully qualified host name of the managed node.
    member computer_name : ::String, "ComputerName"

    # The current status of the managed node.
    member instance_status : ::String, "InstanceStatus"

    # The IP address of the managed node.
    member ip_address : ::String, "IpAddress"

    # Indicates whether the node is managed by Systems Manager.
    member managed_status : (AWS::SSM::ManagedStatus | ::String), "ManagedStatus", converter: AWS::SSM::Converters::ManagedStatus

    # The name assigned to the managed node.
    member name : ::String, "Name"

    # The operating system platform type of the managed node.
    member platform_type : (AWS::SSM::PlatformType | ::String), "PlatformType", converter: AWS::SSM::Converters::PlatformType

    # The name of the operating system platform running on your managed
    # node.
    member platform_name : ::String, "PlatformName"

    # The version of the OS platform running on your managed node.
    member platform_version : ::String, "PlatformVersion"

    # The type of instance, either an EC2 instance or another supported
    # machine type in a hybrid fleet.
    member resource_type : (AWS::SSM::ResourceType | ::String), "ResourceType", converter: AWS::SSM::Converters::ResourceType

    # The type of the source resource. For IoT Greengrass devices,
    # `SourceType` is `AWS::IoT::Thing`. For Azure Virtual Machines,
    # `SourceType` is `Microsoft.Compute/virtualMachines`. For Google Cloud
    # Platform (GCP) Compute Engine Virtual Machines, `SourceType` is
    # `compute.googleapis.com/Instance`.
    member source_type : (AWS::SSM::SourceType | ::String), "SourceType", converter: AWS::SSM::Converters::SourceType

    # The ID of the source resource. For IoT Greengrass devices, `SourceId`
    # is the Thing name.
    member source_id : ::String, "SourceId"

    # The location of the source resource in the third-party cloud
    # environment.
    member source_location : ::String, "SourceLocation"

    # The Availability Zone where the managed node is located.
    member availability_zone : ::String, "AvailabilityZone"

    # The Availability Zone ID where the managed node is located.
    member availability_zone_id : ::String, "AvailabilityZoneId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_type="
      @agent_type.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", computer_name="
      @computer_name.inspect(io)
      io << ", instance_status="
      @instance_status.inspect(io)
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", managed_status="
      @managed_status.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", platform_type="
      @platform_type.inspect(io)
      io << ", platform_name="
      @platform_name.inspect(io)
      io << ", platform_version="
      @platform_version.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", source_type="
      @source_type.inspect(io)
      io << ", source_id="
      @source_id.inspect(io)
      io << ", source_location="
      @source_location.inspect(io)
      io << ", availability_zone="
      @availability_zone.inspect(io)
      io << ", availability_zone_id="
      @availability_zone_id.inspect(io)
      io << ">"
    end
  end

  # Describes a filter for a specific list of managed nodes.
  class InstanceInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The managed node ID.
    member instance_id : ::String, "InstanceId"

    # Connection status of SSM Agent.
    #
    # **Note:**
    #
    # The status `Inactive` has been deprecated and is no longer in use.
    member ping_status : (AWS::SSM::PingStatus | ::String), "PingStatus", converter: AWS::SSM::Converters::PingStatus

    # The date and time when the agent last pinged the Systems Manager
    # service.
    member last_ping_date_time : ::Time, "LastPingDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The version of SSM Agent running on your Linux managed node.
    member agent_version : ::String, "AgentVersion"

    # Indicates whether the latest version of SSM Agent is running on your
    # Linux managed node. This field doesn't indicate whether or not the
    # latest version is installed on Windows managed nodes, because some
    # older versions of Windows Server use the EC2Config service to process
    # Systems Manager requests.
    member is_latest_version : ::Bool, "IsLatestVersion"

    # The operating system platform type.
    member platform_type : (AWS::SSM::PlatformType | ::String), "PlatformType", converter: AWS::SSM::Converters::PlatformType

    # The name of the operating system platform running on your managed
    # node.
    member platform_name : ::String, "PlatformName"

    # The version of the OS platform running on your managed node.
    member platform_version : ::String, "PlatformVersion"

    # The activation ID created by Amazon Web Services Systems Manager when
    # the server or virtual machine (VM) was registered.
    member activation_id : ::String, "ActivationId"

    # The role assigned to an Amazon EC2 instance configured with a Systems
    # Manager Quick Setup host management configuration or the role assigned
    # to an on-premises managed node.
    #
    # This call doesn't return the IAM role for *unmanaged* Amazon EC2
    # instances (instances not configured for Systems Manager). To retrieve
    # the role for an unmanaged instance, use the Amazon EC2
    # `DescribeInstances` operation. For information, see
    # [DescribeInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeInstances.html)
    # in the *Amazon EC2 API Reference* or
    # [describe-instances](https://docs.aws.amazon.com/cli/latest/reference/ec2/describe-instances.html)
    # in the *Amazon Web Services CLI Command Reference*.
    member iam_role : ::String, "IamRole"

    # The date the server or VM was registered with Amazon Web Services as a
    # managed node.
    member registration_date : ::Time, "RegistrationDate", converter: AWS::JSON::EpochSecondsConverter

    # The type of instance. Instances are either EC2 instances or managed
    # instances.
    member resource_type : (AWS::SSM::ResourceType | ::String), "ResourceType", converter: AWS::SSM::Converters::ResourceType

    # The name assigned to an on-premises server, edge device, or virtual
    # machine (VM) when it is activated as a Systems Manager managed node.
    # The name is specified as the `DefaultInstanceName` property using the
    # CreateActivation command. It is applied to the managed node by
    # specifying the Activation Code and Activation ID when you install SSM
    # Agent on the node, as explained in [How to install SSM Agent on hybrid
    # Linux
    # nodes](https://docs.aws.amazon.com/systems-manager/latest/userguide/hybrid-multicloud-ssm-agent-install-linux.html)
    # and [How to install SSM Agent on hybrid Windows Server
    # nodes](https://docs.aws.amazon.com/systems-manager/latest/userguide/hybrid-multicloud-ssm-agent-install-windows.html).
    # To retrieve the `Name` tag of an EC2 instance, use the Amazon EC2
    # `DescribeInstances` operation. For information, see
    # [DescribeInstances](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeInstances.html)
    # in the *Amazon EC2 API Reference* or
    # [describe-instances](https://docs.aws.amazon.com/cli/latest/reference/ec2/describe-instances.html)
    # in the *Amazon Web Services CLI Command Reference*.
    member name : ::String, "Name"

    # The IP address of the managed node.
    member ip_address : ::String, "IPAddress"

    # The fully qualified host name of the managed node.
    member computer_name : ::String, "ComputerName"

    # The status of the association.
    member association_status : ::String, "AssociationStatus"

    # The date the association was last run.
    member last_association_execution_date : ::Time, "LastAssociationExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # The last date the association was successfully run.
    member last_successful_association_execution_date : ::Time, "LastSuccessfulAssociationExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # Information about the association.
    member association_overview : AWS::SSM::InstanceAggregatedAssociationOverview, "AssociationOverview"

    # The ID of the source resource. For IoT Greengrass devices, `SourceId`
    # is the Thing name.
    member source_id : ::String, "SourceId"

    # The type of the source resource. For IoT Greengrass devices,
    # `SourceType` is `AWS::IoT::Thing`. For Azure Virtual Machines,
    # `SourceType` is `Microsoft.Compute/virtualMachines`. For Google Cloud
    # Platform (GCP) Compute Engine Virtual Machines, `SourceType` is
    # `compute.googleapis.com/Instance`.
    member source_type : (AWS::SSM::SourceType | ::String), "SourceType", converter: AWS::SSM::Converters::SourceType

    # The location of the source resource in the third-party cloud
    # environment.
    member source_location : ::String, "SourceLocation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", ping_status="
      @ping_status.inspect(io)
      io << ", last_ping_date_time="
      @last_ping_date_time.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", is_latest_version="
      @is_latest_version.inspect(io)
      io << ", platform_type="
      @platform_type.inspect(io)
      io << ", platform_name="
      @platform_name.inspect(io)
      io << ", platform_version="
      @platform_version.inspect(io)
      io << ", activation_id="
      @activation_id.inspect(io)
      io << ", iam_role="
      @iam_role.inspect(io)
      io << ", registration_date="
      @registration_date.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", computer_name="
      @computer_name.inspect(io)
      io << ", association_status="
      @association_status.inspect(io)
      io << ", last_association_execution_date="
      @last_association_execution_date.inspect(io)
      io << ", last_successful_association_execution_date="
      @last_successful_association_execution_date.inspect(io)
      io << ", association_overview="
      @association_overview.inspect(io)
      io << ", source_id="
      @source_id.inspect(io)
      io << ", source_type="
      @source_type.inspect(io)
      io << ", source_location="
      @source_location.inspect(io)
      io << ">"
    end
  end

  # Describes a filter for a specific list of managed nodes. You can filter
  # node information by using tags. You specify tags by using a key-value
  # mapping.
  #
  # Use this operation instead of the
  # DescribeInstanceInformationRequest$InstanceInformationFilterList method.
  # The `InstanceInformationFilterList` method is a legacy method and
  # doesn't support tags.
  class InstanceInformationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member key : (AWS::SSM::InstanceInformationFilterKey | ::String), "key", converter: AWS::SSM::Converters::InstanceInformationFilterKey, required: true

    # **Required.**
    # The filter values.
    member value_set : ::Array(::String), "valueSet", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::InstanceInformationFilterKey, InstanceInformationFilterKey,
    {InstanceIds, "InstanceIds", ""},
    {AgentVersion, "AgentVersion", ""},
    {PingStatus, "PingStatus", ""},
    {PlatformTypes, "PlatformTypes", ""},
    {ActivationIds, "ActivationIds", ""},
    {IamRole, "IamRole", ""},
    {ResourceType, "ResourceType", ""},
    {AssociationStatus, "AssociationStatus", ""},
  )

  # The filters to describe or get information about your managed nodes.
  class InstanceInformationStringFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filter key name to describe your managed nodes.
    #
    # Valid filter key values: ActivationIds | AgentVersion |
    # AssociationStatus | IamRole | InstanceIds | PingStatus | PlatformTypes
    # | ResourceType | SourceIds | SourceTypes | "tag-key" |
    # "tag:`{keyname}`
    #
    # - Valid values for the `AssociationStatus` filter key: Success |
    #   Pending | Failed
    # - Valid values for the `PingStatus` filter key: Online |
    #   ConnectionLost | Inactive (deprecated)
    # - Valid values for the `PlatformTypes` filter key: Windows | Linux |
    #   MacOS
    # - Valid values for the `ResourceType` filter key: EC2Instance |
    #   ManagedInstance
    # - Valid values for the `SourceType` filter key: AWS::EC2::Instance |
    #   AWS::SSM::ManagedInstance | AWS::IoT::Thing |
    #   Microsoft.Compute/virtualMachines | compute.googleapis.com/Instance
    # - Valid tag examples: `Key=tag-key,Values=Purpose` |
    #   `Key=tag:Purpose,Values=Test`.
    member key : ::String, "Key", required: true

    # **Required.**
    # The filter values.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Defines the high-level patch compliance state for a managed node,
  # providing information about the number of installed, missing, not
  # applicable, and failed patches along with metadata about the operation
  # when this information was gathered for the managed node.
  class InstancePatchState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the managed node the high-level patch compliance information
    # was collected for.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The name of the patch group the managed node belongs to.
    member patch_group : ::String, "PatchGroup", required: true

    # **Required.**
    # The ID of the patch baseline used to patch the managed node.
    member baseline_id : ::String, "BaselineId", required: true

    # **Required.**
    # The time the most recent patching operation was started on the managed
    # node.
    member operation_start_time : ::Time, "OperationStartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the most recent patching operation completed on the managed
    # node.
    member operation_end_time : ::Time, "OperationEndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of patching operation that was performed: or
    #
    # - `SCAN` assesses the patch compliance state.
    # - `INSTALL` installs missing patches.
    member operation : (AWS::SSM::PatchOperationType | ::String), "Operation", converter: AWS::SSM::Converters::PatchOperationType, required: true

    # The ID of the patch baseline snapshot used during the patching
    # operation when this compliance data was collected.
    member snapshot_id : ::String, "SnapshotId"

    # An https URL or an Amazon Simple Storage Service (Amazon S3)
    # path-style URL to a list of patches to be installed. This patch
    # installation list, which you maintain in an S3 bucket in YAML format
    # and specify in the SSM document `AWS-RunPatchBaseline`, overrides the
    # patches specified by the default patch baseline.
    #
    # For more information about the `InstallOverrideList` parameter, see
    # [SSM Command document for patching:
    # `AWS-RunPatchBaseline`](https://docs.aws.amazon.com/systems-manager/latest/userguide/patch-manager-about-aws-runpatchbaseline.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member install_override_list : ::String, "InstallOverrideList"

    # Placeholder information. This field will always be empty in the
    # current release of the service.
    member owner_information : ::String, "OwnerInformation"

    # The number of patches from the patch baseline that are installed on
    # the managed node.
    member installed_count : ::Int32, "InstalledCount", default: 0

    # The number of patches not specified in the patch baseline that are
    # installed on the managed node.
    member installed_other_count : ::Int32, "InstalledOtherCount", default: 0

    # The number of patches installed by Patch Manager since the last time
    # the managed node was rebooted.
    member installed_pending_reboot_count : ::Int32, "InstalledPendingRebootCount"

    # The number of patches installed on a managed node that are specified
    # in a `RejectedPatches` list. Patches with a status of
    # `InstalledRejected` were typically installed before they were added to
    # a `RejectedPatches` list.
    #
    # **Note:**
    #
    # If `ALLOW_AS_DEPENDENCY` is the specified option for
    # `RejectedPatchesAction`, the value of `InstalledRejectedCount` will
    # always be `0` (zero).
    member installed_rejected_count : ::Int32, "InstalledRejectedCount"

    # The number of patches from the patch baseline that are applicable for
    # the managed node but aren't currently installed.
    member missing_count : ::Int32, "MissingCount", default: 0

    # The number of patches from the patch baseline that were attempted to
    # be installed during the last patching operation, but failed to
    # install.
    member failed_count : ::Int32, "FailedCount", default: 0

    # The number of patches beyond the supported limit of
    # `NotApplicableCount` that aren't reported by name to Inventory.
    # Inventory is a tool in Amazon Web Services Systems Manager.
    member unreported_not_applicable_count : ::Int32, "UnreportedNotApplicableCount"

    # The number of patches from the patch baseline that aren't applicable
    # for the managed node and therefore aren't installed on the node. This
    # number may be truncated if the list of patch names is very large. The
    # number of patches beyond this limit are reported in
    # `UnreportedNotApplicableCount`.
    member not_applicable_count : ::Int32, "NotApplicableCount", default: 0

    # The number of security-related patches that are available but not
    # approved because they didn't meet the patch baseline requirements. For
    # example, an updated version of a patch might have been released before
    # the specified auto-approval period was over.
    #
    # Applies to Windows Server managed nodes only.
    member available_security_update_count : ::Int32, "AvailableSecurityUpdateCount"

    # The time of the last attempt to patch the managed node with `NoReboot`
    # specified as the reboot option.
    member last_no_reboot_install_operation_time : ::Time, "LastNoRebootInstallOperationTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the reboot option specified in the patch baseline.
    #
    # **Note:**
    #
    # Reboot options apply to `Install` operations only. Reboots aren't
    # attempted for Patch Manager `Scan` operations.
    #
    # - `RebootIfNeeded`: Patch Manager tries to reboot the managed node if
    #   it installed any patches, or if any patches are detected with a
    #   status of `InstalledPendingReboot`.
    # - `NoReboot`: Patch Manager attempts to install missing packages
    #   without trying to reboot the system. Patches installed with this
    #   option are assigned a status of `InstalledPendingReboot`. These
    #   patches might not be in effect until a reboot is performed.
    member reboot_option : (AWS::SSM::RebootOption | ::String), "RebootOption", converter: AWS::SSM::Converters::RebootOption

    # The number of patches per node that are specified as `Critical` for
    # compliance reporting in the patch baseline aren't installed. These
    # patches might be missing, have failed installation, were rejected, or
    # were installed but awaiting a required managed node reboot. The status
    # of these managed nodes is `NON_COMPLIANT`.
    member critical_non_compliant_count : ::Int32, "CriticalNonCompliantCount"

    # The number of patches per node that are specified as `Security` in a
    # patch advisory aren't installed. These patches might be missing, have
    # failed installation, were rejected, or were installed but awaiting a
    # required managed node reboot. The status of these managed nodes is
    # `NON_COMPLIANT`.
    member security_non_compliant_count : ::Int32, "SecurityNonCompliantCount"

    # The number of patches per node that are specified as other than
    # `Critical` or `Security` but aren't compliant with the patch baseline.
    # The status of these managed nodes is `NON_COMPLIANT`.
    member other_non_compliant_count : ::Int32, "OtherNonCompliantCount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_id="
      @instance_id.inspect(io)
      io << ", patch_group="
      @patch_group.inspect(io)
      io << ", baseline_id="
      @baseline_id.inspect(io)
      io << ", operation_start_time="
      @operation_start_time.inspect(io)
      io << ", operation_end_time="
      @operation_end_time.inspect(io)
      io << ", operation="
      @operation.inspect(io)
      io << ", snapshot_id="
      @snapshot_id.inspect(io)
      io << ", install_override_list="
      @install_override_list.inspect(io)
      io << ", owner_information="
      io << "[REDACTED]"
      io << ", installed_count="
      @installed_count.inspect(io)
      io << ", installed_other_count="
      @installed_other_count.inspect(io)
      io << ", installed_pending_reboot_count="
      @installed_pending_reboot_count.inspect(io)
      io << ", installed_rejected_count="
      @installed_rejected_count.inspect(io)
      io << ", missing_count="
      @missing_count.inspect(io)
      io << ", failed_count="
      @failed_count.inspect(io)
      io << ", unreported_not_applicable_count="
      @unreported_not_applicable_count.inspect(io)
      io << ", not_applicable_count="
      @not_applicable_count.inspect(io)
      io << ", available_security_update_count="
      @available_security_update_count.inspect(io)
      io << ", last_no_reboot_install_operation_time="
      @last_no_reboot_install_operation_time.inspect(io)
      io << ", reboot_option="
      @reboot_option.inspect(io)
      io << ", critical_non_compliant_count="
      @critical_non_compliant_count.inspect(io)
      io << ", security_non_compliant_count="
      @security_non_compliant_count.inspect(io)
      io << ", other_non_compliant_count="
      @other_non_compliant_count.inspect(io)
      io << ">"
    end
  end

  # Defines a filter used in DescribeInstancePatchStatesForPatchGroup to
  # scope down the information returned by the API.
  #
  # **Example**: To filter for all managed nodes in a patch group having
  # more than three patches with a `FailedCount` status, use the following
  # for the filter:
  #
  # - Value for `Key`: `FailedCount`
  # - Value for `Type`: `GreaterThan`
  # - Value for `Values`: `3`
  class InstancePatchStateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key for the filter. Supported values include the following:
    #
    # - `InstalledCount`
    # - `InstalledOtherCount`
    # - `InstalledPendingRebootCount`
    # - `InstalledRejectedCount`
    # - `MissingCount`
    # - `FailedCount`
    # - `UnreportedNotApplicableCount`
    # - `NotApplicableCount`
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for the filter. Must be an integer greater than or equal to
    # 0.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The type of comparison that should be performed for the value.
    member type_ : (AWS::SSM::InstancePatchStateOperatorType | ::String), "Type", converter: AWS::SSM::Converters::InstancePatchStateOperatorType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::InstancePatchStateOperatorType, InstancePatchStateOperatorType,
    {Equal, "Equal", ""},
    {NotEqual, "NotEqual", ""},
    {LessThan, "LessThan", ""},
    {GreaterThan, "GreaterThan", ""},
  )

  # An object containing various properties of a managed node.
  class InstanceProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value of the EC2 `Name` tag associated with the node. If a `Name`
    # tag hasn't been applied to the node, this value is blank.
    member name : ::String, "Name"

    # The ID of the managed node.
    member instance_id : ::String, "InstanceId"

    # The instance type of the managed node. For example, t3.large.
    member instance_type : ::String, "InstanceType"

    # The instance profile attached to the node. If an instance profile
    # isn't attached to the node, this value is blank.
    member instance_role : ::String, "InstanceRole"

    # The name of the key pair associated with the node. If a key pair
    # isnt't associated with the node, this value is blank.
    member key_name : ::String, "KeyName"

    # The current state of the node.
    member instance_state : ::String, "InstanceState"

    # The CPU architecture of the node. For example, `x86_64`.
    member architecture : ::String, "Architecture"

    # The public IPv4 address assigned to the node. If a public IPv4 address
    # isn't assigned to the node, this value is blank.
    member ip_address : ::String, "IPAddress"

    # The timestamp for when the node was launched.
    member launch_time : ::Time, "LaunchTime", converter: AWS::JSON::EpochSecondsConverter

    # Connection status of the SSM Agent on the managed node.
    member ping_status : (AWS::SSM::PingStatus | ::String), "PingStatus", converter: AWS::SSM::Converters::PingStatus

    # The date and time when the SSM Agent last pinged the Systems Manager
    # service.
    member last_ping_date_time : ::Time, "LastPingDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The version of SSM Agent running on your managed node.
    member agent_version : ::String, "AgentVersion"

    # The operating system platform type of the managed node. For example,
    # Windows Server or Amazon Linux 2.
    member platform_type : (AWS::SSM::PlatformType | ::String), "PlatformType", converter: AWS::SSM::Converters::PlatformType

    # The name of the operating system platform running on your managed
    # node.
    member platform_name : ::String, "PlatformName"

    # The version of the OS platform running on your managed node.
    member platform_version : ::String, "PlatformVersion"

    # The activation ID created by Systems Manager when the server or
    # virtual machine (VM) was registered
    member activation_id : ::String, "ActivationId"

    # The IAM role used in the hybrid activation to register the node with
    # Systems Manager.
    member iam_role : ::String, "IamRole"

    # The date the node was registered with Systems Manager.
    member registration_date : ::Time, "RegistrationDate", converter: AWS::JSON::EpochSecondsConverter

    # The type of managed node.
    member resource_type : ::String, "ResourceType"

    # The fully qualified host name of the managed node.
    member computer_name : ::String, "ComputerName"

    # The status of the State Manager association applied to the managed
    # node.
    member association_status : ::String, "AssociationStatus"

    # The date the association was last run.
    member last_association_execution_date : ::Time, "LastAssociationExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    # The last date the association was successfully run.
    member last_successful_association_execution_date : ::Time, "LastSuccessfulAssociationExecutionDate", converter: AWS::JSON::EpochSecondsConverter

    member association_overview : AWS::SSM::InstanceAggregatedAssociationOverview, "AssociationOverview"

    # The ID of the source resource.
    member source_id : ::String, "SourceId"

    # The type of the source resource. Valid values: `AWS::EC2::Instance` |
    # `AWS::SSM::ManagedInstance` | `AWS::IoT::Thing` |
    # `Microsoft.Compute/virtualMachines` |
    # `compute.googleapis.com/Instance`.
    member source_type : (AWS::SSM::SourceType | ::String), "SourceType", converter: AWS::SSM::Converters::SourceType

    # The location of the source resource in the third-party cloud
    # environment.
    member source_location : ::String, "SourceLocation"

    # The Availability Zone where the managed node is located.
    member availability_zone : ::String, "AvailabilityZone"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", instance_id="
      @instance_id.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", instance_role="
      @instance_role.inspect(io)
      io << ", key_name="
      @key_name.inspect(io)
      io << ", instance_state="
      @instance_state.inspect(io)
      io << ", architecture="
      @architecture.inspect(io)
      io << ", ip_address="
      io << "[REDACTED]"
      io << ", launch_time="
      @launch_time.inspect(io)
      io << ", ping_status="
      @ping_status.inspect(io)
      io << ", last_ping_date_time="
      @last_ping_date_time.inspect(io)
      io << ", agent_version="
      @agent_version.inspect(io)
      io << ", platform_type="
      @platform_type.inspect(io)
      io << ", platform_name="
      @platform_name.inspect(io)
      io << ", platform_version="
      @platform_version.inspect(io)
      io << ", activation_id="
      @activation_id.inspect(io)
      io << ", iam_role="
      @iam_role.inspect(io)
      io << ", registration_date="
      @registration_date.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", computer_name="
      @computer_name.inspect(io)
      io << ", association_status="
      @association_status.inspect(io)
      io << ", last_association_execution_date="
      @last_association_execution_date.inspect(io)
      io << ", last_successful_association_execution_date="
      @last_successful_association_execution_date.inspect(io)
      io << ", association_overview="
      @association_overview.inspect(io)
      io << ", source_id="
      @source_id.inspect(io)
      io << ", source_type="
      @source_type.inspect(io)
      io << ", source_location="
      @source_location.inspect(io)
      io << ", availability_zone="
      @availability_zone.inspect(io)
      io << ">"
    end
  end

  # Describes a filter for a specific list of managed nodes. You can filter
  # node information by using tags. You specify tags by using a key-value
  # mapping.
  class InstancePropertyFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member key : (AWS::SSM::InstancePropertyFilterKey | ::String), "key", converter: AWS::SSM::Converters::InstancePropertyFilterKey, required: true

    # **Required.**
    # The filter values.
    member value_set : ::Array(::String), "valueSet", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::InstancePropertyFilterKey, InstancePropertyFilterKey,
    {InstanceIds, "InstanceIds", ""},
    {AgentVersion, "AgentVersion", ""},
    {PingStatus, "PingStatus", ""},
    {PlatformTypes, "PlatformTypes", ""},
    {DocumentName, "DocumentName", ""},
    {ActivationIds, "ActivationIds", ""},
    {IamRole, "IamRole", ""},
    {ResourceType, "ResourceType", ""},
    {AssociationStatus, "AssociationStatus", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::InstancePropertyFilterOperator, InstancePropertyFilterOperator,
    {Equal, "Equal", ""},
    {NotEqual, "NotEqual", ""},
    {BeginWith, "BeginWith", ""},
    {LessThan, "LessThan", ""},
    {GreaterThan, "GreaterThan", ""},
  )

  # The filters to describe or get information about your managed nodes.
  class InstancePropertyStringFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filter key name to describe your managed nodes.
    member key : ::String, "Key", required: true

    # **Required.**
    # The filter key name to describe your managed nodes.
    member values : ::Array(::String), "Values", required: true

    # The operator used by the filter call.
    member operator : (AWS::SSM::InstancePropertyFilterOperator | ::String), "Operator", converter: AWS::SSM::Converters::InstancePropertyFilterOperator

    define_shape_methods
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An error occurred on the server side.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "Message"
  end

  struct InvalidActivationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The activation isn't valid. The activation might have been deleted, or
  # the ActivationId and the ActivationCode don't match.
  class InvalidActivation < ServiceError
    json_error InvalidActivationPayload, message: message, message_key: "Message"
  end

  struct InvalidActivationIdPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The activation ID isn't valid. Verify that you entered the correct
  # ActivationId or ActivationCode and try again.
  class InvalidActivationId < ServiceError
    json_error InvalidActivationIdPayload, message: message, message_key: "Message"
  end

  struct InvalidAggregatorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified aggregator isn't valid for the group type. Verify that the
  # aggregator you provided is supported.
  class InvalidAggregatorException < ServiceError
    json_error InvalidAggregatorExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidAllowedPatternExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request doesn't meet the regular expression requirement.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request doesn't meet the regular expression requirement.
  class InvalidAllowedPatternException < ServiceError
    json_error InvalidAllowedPatternExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidAssociationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The association isn't valid or doesn't exist.
  class InvalidAssociation < ServiceError
    json_error InvalidAssociationPayload, message: message, message_key: "Message"
  end

  struct InvalidAssociationVersionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The version you specified isn't valid. Use ListAssociationVersions to
  # view all versions of an association according to the association ID. Or,
  # use the `$LATEST` parameter to view the latest version of the
  # association.
  class InvalidAssociationVersion < ServiceError
    json_error InvalidAssociationVersionPayload, message: message, message_key: "Message"
  end

  struct InvalidAutomationExecutionParametersExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The supplied parameters for invoking the specified Automation runbook
  # are incorrect. For example, they may not match the set of parameters
  # permitted for the specified Automation document.
  class InvalidAutomationExecutionParametersException < ServiceError
    json_error InvalidAutomationExecutionParametersExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidAutomationSignalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The signal isn't valid for the current Automation execution.
  class InvalidAutomationSignalException < ServiceError
    json_error InvalidAutomationSignalExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidAutomationStatusUpdateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified update status operation isn't valid.
  class InvalidAutomationStatusUpdateException < ServiceError
    json_error InvalidAutomationStatusUpdateExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidCommandIdPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The specified command ID isn't valid. Verify the ID and try again.
  class InvalidCommandId < ServiceError
    json_error InvalidCommandIdPayload
  end

  struct InvalidDeleteInventoryParametersExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more of the parameters specified for the delete operation isn't
  # valid. Verify all parameters and try again.
  class InvalidDeleteInventoryParametersException < ServiceError
    json_error InvalidDeleteInventoryParametersExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidDeletionIdExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The ID specified for the delete operation doesn't exist or isn't valid.
  # Verify the ID and try again.
  class InvalidDeletionIdException < ServiceError
    json_error InvalidDeletionIdExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidDocumentPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SSM document doesn't exist or the document isn't available to the
    # user. This exception can be issued by various API operations.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified SSM document doesn't exist.
  class InvalidDocument < ServiceError
    json_error InvalidDocumentPayload, message: message, message_key: "Message"
  end

  struct InvalidDocumentContentPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the validation error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The content for the document isn't valid.
  class InvalidDocumentContent < ServiceError
    json_error InvalidDocumentContentPayload, message: message, message_key: "Message"
  end

  struct InvalidDocumentOperationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You attempted to delete a document while it is still shared. You must
  # stop sharing the document before you can delete it.
  class InvalidDocumentOperation < ServiceError
    json_error InvalidDocumentOperationPayload, message: message, message_key: "Message"
  end

  struct InvalidDocumentSchemaVersionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The version of the document schema isn't supported.
  class InvalidDocumentSchemaVersion < ServiceError
    json_error InvalidDocumentSchemaVersionPayload, message: message, message_key: "Message"
  end

  struct InvalidDocumentTypePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The SSM document type isn't valid. Valid document types are described in
  # the `DocumentType` property.
  class InvalidDocumentType < ServiceError
    json_error InvalidDocumentTypePayload, message: message, message_key: "Message"
  end

  struct InvalidDocumentVersionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The document version isn't valid or doesn't exist.
  class InvalidDocumentVersion < ServiceError
    json_error InvalidDocumentVersionPayload, message: message, message_key: "Message"
  end

  struct InvalidFilterPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The filter name isn't valid. Verify that you entered the correct name
  # and try again.
  class InvalidFilter < ServiceError
    json_error InvalidFilterPayload, message: message, message_key: "Message"
  end

  struct InvalidFilterKeyPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The specified key isn't valid.
  class InvalidFilterKey < ServiceError
    json_error InvalidFilterKeyPayload
  end

  struct InvalidFilterOptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The specified filter option isn't valid. Valid options are Equals and
    # BeginsWith. For Path filter, valid options are Recursive and OneLevel.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified filter option isn't valid. Valid options are Equals and
  # BeginsWith. For Path filter, valid options are Recursive and OneLevel.
  class InvalidFilterOption < ServiceError
    json_error InvalidFilterOptionPayload, message: message, message_key: "message"
  end

  struct InvalidFilterValuePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The filter value isn't valid. Verify the value and try again.
  class InvalidFilterValue < ServiceError
    json_error InvalidFilterValuePayload, message: message, message_key: "Message"
  end

  struct InvalidInstanceIdPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The following problems can cause this exception:
  #
  # - You don't have permission to access the managed node.
  # - Amazon Web Services Systems Manager Agent (SSM Agent) isn't running.
  #   Verify that SSM Agent is running.
  # - SSM Agent isn't registered with the SSM endpoint. Try reinstalling SSM
  #   Agent.
  # - The managed node isn't in a valid state. Valid states are: `Running`,
  #   `Pending`, `Stopped`, and `Stopping`. Invalid states are:
  #   `Shutting-down` and `Terminated`.
  class InvalidInstanceId < ServiceError
    json_error InvalidInstanceIdPayload, message: message, message_key: "Message"
  end

  struct InvalidInstanceInformationFilterValuePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified filter value isn't valid.
  class InvalidInstanceInformationFilterValue < ServiceError
    json_error InvalidInstanceInformationFilterValuePayload, message: message, message_key: "message"
  end

  struct InvalidInstancePropertyFilterValuePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified filter value isn't valid.
  class InvalidInstancePropertyFilterValue < ServiceError
    json_error InvalidInstancePropertyFilterValuePayload, message: message, message_key: "message"
  end

  struct InvalidInventoryGroupExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified inventory group isn't valid.
  class InvalidInventoryGroupException < ServiceError
    json_error InvalidInventoryGroupExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidInventoryItemContextExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You specified invalid keys or values in the `Context` attribute for
  # `InventoryItem`. Verify the keys and values, and try again.
  class InvalidInventoryItemContextException < ServiceError
    json_error InvalidInventoryItemContextExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidInventoryRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request isn't valid.
  class InvalidInventoryRequestException < ServiceError
    json_error InvalidInventoryRequestExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidItemContentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_name : ::String, "TypeName"

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more content items isn't valid.
  class InvalidItemContentException < ServiceError
    json_error InvalidItemContentExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidKeyIdPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The query key ID isn't valid.
  class InvalidKeyId < ServiceError
    json_error InvalidKeyIdPayload, message: message, message_key: "message"
  end

  struct InvalidNextTokenPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified token isn't valid.
  class InvalidNextToken < ServiceError
    json_error InvalidNextTokenPayload, message: message, message_key: "Message"
  end

  struct InvalidNotificationConfigPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more configuration items isn't valid. Verify that a valid Amazon
  # Resource Name (ARN) was provided for an Amazon Simple Notification
  # Service topic.
  class InvalidNotificationConfig < ServiceError
    json_error InvalidNotificationConfigPayload, message: message, message_key: "Message"
  end

  struct InvalidOptionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The delete inventory option specified isn't valid. Verify the option and
  # try again.
  class InvalidOptionException < ServiceError
    json_error InvalidOptionExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidOutputFolderPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The S3 bucket doesn't exist.
  class InvalidOutputFolder < ServiceError
    json_error InvalidOutputFolderPayload
  end

  struct InvalidOutputLocationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The output location isn't valid or doesn't exist.
  class InvalidOutputLocation < ServiceError
    json_error InvalidOutputLocationPayload
  end

  struct InvalidParametersPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You must specify values for all required parameters in the Amazon Web
  # Services Systems Manager document (SSM document). You can only supply
  # values to parameters defined in the SSM document.
  class InvalidParameters < ServiceError
    json_error InvalidParametersPayload, message: message, message_key: "Message"
  end

  struct InvalidPermissionTypePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The permission type isn't supported. *Share* is the only supported
  # permission type.
  class InvalidPermissionType < ServiceError
    json_error InvalidPermissionTypePayload, message: message, message_key: "Message"
  end

  struct InvalidPluginNamePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The plugin name isn't valid.
  class InvalidPluginName < ServiceError
    json_error InvalidPluginNamePayload
  end

  struct InvalidPolicyAttributeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A policy attribute or its value is invalid.
  class InvalidPolicyAttributeException < ServiceError
    json_error InvalidPolicyAttributeExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPolicyTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The policy type isn't supported. Parameter Store supports the following
  # policy types: Expiration, ExpirationNotification, and
  # NoChangeNotification.
  class InvalidPolicyTypeException < ServiceError
    json_error InvalidPolicyTypeExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidResourceIdPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The resource ID isn't valid. Verify that you entered the correct ID and
  # try again.
  class InvalidResourceId < ServiceError
    json_error InvalidResourceIdPayload
  end

  struct InvalidResourceTypePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The resource type isn't valid. For example, if you are attempting to tag
  # an EC2 instance, the instance must be a registered managed node.
  class InvalidResourceType < ServiceError
    json_error InvalidResourceTypePayload
  end

  struct InvalidResultAttributeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified inventory item result attribute isn't valid.
  class InvalidResultAttributeException < ServiceError
    json_error InvalidResultAttributeExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidRolePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The role name can't contain invalid characters. Also verify that you
  # specified an IAM role for notifications that includes the required trust
  # policy. For information about configuring the IAM role for Run Command
  # notifications, see [Monitoring Systems Manager status changes using
  # Amazon SNS
  # notifications](https://docs.aws.amazon.com/systems-manager/latest/userguide/monitoring-sns-notifications.html)
  # in the *Amazon Web Services Systems Manager User Guide*.
  class InvalidRole < ServiceError
    json_error InvalidRolePayload, message: message, message_key: "Message"
  end

  struct InvalidSchedulePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The schedule is invalid. Verify your cron or rate expression and try
  # again.
  class InvalidSchedule < ServiceError
    json_error InvalidSchedulePayload, message: message, message_key: "Message"
  end

  struct InvalidTagPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified tag key or value isn't valid.
  class InvalidTag < ServiceError
    json_error InvalidTagPayload, message: message, message_key: "Message"
  end

  struct InvalidTargetPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The target isn't valid or doesn't exist. It might not be configured for
  # Systems Manager or you might not have permission to perform the
  # operation.
  class InvalidTarget < ServiceError
    json_error InvalidTargetPayload, message: message, message_key: "Message"
  end

  struct InvalidTargetMapsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # TargetMap parameter isn't valid.
  class InvalidTargetMaps < ServiceError
    json_error InvalidTargetMapsPayload, message: message, message_key: "Message"
  end

  struct InvalidTypeNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The parameter type name isn't valid.
  class InvalidTypeNameException < ServiceError
    json_error InvalidTypeNameExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidUpdatePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The update isn't valid.
  class InvalidUpdate < ServiceError
    json_error InvalidUpdatePayload, message: message, message_key: "Message"
  end

  # Specifies the inventory type and attribute for the aggregation
  # execution.
  class InventoryAggregator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inventory type and attribute name for aggregation.
    member expression : ::String, "Expression"

    # Nested aggregators to further refine aggregation for an inventory
    # type.
    member aggregators : ::Array(AWS::SSM::InventoryAggregator), "Aggregators"

    # A user-defined set of one or more filters on which to aggregate
    # inventory data. Groups return a count of resources that match and
    # don't match the specified criteria.
    member groups : ::Array(AWS::SSM::InventoryGroup), "Groups"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::InventoryAttributeDataType, InventoryAttributeDataType,
    {String, "string", ""},
    {Number, "number", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::InventoryDeletionStatus, InventoryDeletionStatus,
    {InProgress, "InProgress", ""},
    {Complete, "Complete", ""},
  )

  # Status information returned by the `DeleteInventory` operation.
  class InventoryDeletionStatusItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deletion ID returned by the `DeleteInventory` operation.
    member deletion_id : ::String, "DeletionId"

    # The name of the inventory data type.
    member type_name : ::String, "TypeName"

    # The UTC timestamp when the delete operation started.
    member deletion_start_time : ::Time, "DeletionStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the operation. Possible values are InProgress and
    # Complete.
    member last_status : (AWS::SSM::InventoryDeletionStatus | ::String), "LastStatus", converter: AWS::SSM::Converters::InventoryDeletionStatus

    # Information about the status.
    member last_status_message : ::String, "LastStatusMessage"

    # Information about the delete operation. For more information about
    # this summary, see [Understanding the delete inventory
    # summary](https://docs.aws.amazon.com/systems-manager/latest/userguide/inventory-custom.html#delete-custom-inventory)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member deletion_summary : AWS::SSM::InventoryDeletionSummary, "DeletionSummary"

    # The UTC timestamp of when the last status report.
    member last_status_update_time : ::Time, "LastStatusUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about the delete operation.
  class InventoryDeletionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of items to delete. This count doesn't change during
    # the delete operation.
    member total_count : ::Int32, "TotalCount", default: 0

    # Remaining number of items to delete.
    member remaining_count : ::Int32, "RemainingCount", default: 0

    # A list of counts and versions for deleted items.
    member summary_items : ::Array(AWS::SSM::InventoryDeletionSummaryItem), "SummaryItems"

    define_shape_methods
  end

  # Either a count, remaining count, or a version number in a delete
  # inventory summary.
  class InventoryDeletionSummaryItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inventory type version.
    member version : ::String, "Version"

    # A count of the number of deleted items.
    member count : ::Int32, "Count", default: 0

    # The remaining number of items to delete.
    member remaining_count : ::Int32, "RemainingCount", default: 0

    define_shape_methods
  end

  # One or more filters. Use a filter to return a more specific list of
  # results.
  #
  # **Example formats for the `aws ssm get-inventory` command:**
  #
  # `--filters
  # Key=AWS:InstanceInformation.AgentType,Values=amazon-ssm-agent,Type=Equal`
  #
  # `--filters
  # Key=AWS:InstanceInformation.AgentVersion,Values=3.3.2299.0,Type=Equal`
  #
  # `--filters
  # Key=AWS:InstanceInformation.ComputerName,Values=ip-192.0.2.0.us-east-2.compute.internal,Type=Equal`
  #
  # `--filters
  # Key=AWS:InstanceInformation.InstanceId,Values=i-0a4cd6ceffEXAMPLE,i-1a2b3c4d5e6EXAMPLE,Type=Equal`
  #
  # `--filters
  # Key=AWS:InstanceInformation.InstanceStatus,Values=Active,Type=Equal`
  #
  # `--filters
  # Key=AWS:InstanceInformation.IpAddress,Values=198.51.100.0,Type=Equal`
  #
  # `--filters Key=AWS:InstanceInformation.PlatformName,Values="Amazon
  # Linux",Type=Equal`
  #
  # `--filters
  # Key=AWS:InstanceInformation.PlatformType,Values=Linux,Type=Equal`
  #
  # `--filters
  # Key=AWS:InstanceInformation.PlatformVersion,Values=2023,Type=BeginWith`
  #
  # `--filters
  # Key=AWS:InstanceInformation.ResourceType,Values=EC2Instance,Type=Equal`
  class InventoryFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter key.
    member key : ::String, "Key", required: true

    # **Required.**
    # Inventory filter values.
    member values : ::Array(::String), "Values", required: true

    # The type of filter.
    #
    # **Note:**
    #
    # The `Exists` filter must be used with aggregators. For more
    # information, see [Aggregating inventory
    # data](https://docs.aws.amazon.com/systems-manager/latest/userguide/inventory-aggregate.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member type_ : (AWS::SSM::InventoryQueryOperatorType | ::String), "Type", converter: AWS::SSM::Converters::InventoryQueryOperatorType

    define_shape_methods
  end

  # A user-defined set of one or more filters on which to aggregate
  # inventory data. Groups return a count of resources that match and don't
  # match the specified criteria.
  class InventoryGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the group.
    member name : ::String, "Name", required: true

    # **Required.**
    # Filters define the criteria for the group. The `matchingCount` field
    # displays the number of resources that match the criteria. The
    # `notMatchingCount` field displays the number of resources that don't
    # match the criteria.
    member filters : ::Array(AWS::SSM::InventoryFilter), "Filters", required: true

    define_shape_methods
  end

  # Information collected from managed nodes based on your inventory policy
  # document
  class InventoryItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the inventory type. Default inventory item type names
    # start with `AWS`. Custom inventory type names will start with Custom.
    # Default inventory item types include the following:
    # `AWS:AWSComponent`, `AWS:Application`, `AWS:InstanceInformation`,
    # `AWS:Network`, and `AWS:WindowsUpdate`.
    member type_name : ::String, "TypeName", required: true

    # **Required.**
    # The schema version for the inventory item.
    member schema_version : ::String, "SchemaVersion", required: true

    # **Required.**
    # The time the inventory information was collected.
    member capture_time : ::String, "CaptureTime", required: true

    # MD5 hash of the inventory item type contents. The content hash is used
    # to determine whether to update inventory information. The PutInventory
    # API doesn't update the inventory item type contents if the MD5 hash
    # hasn't changed since last update.
    member content_hash : ::String, "ContentHash"

    # The inventory data of the inventory type.
    member content : ::Array(::Hash(::String, ::String)), "Content"

    # A map of associated properties for a specified inventory type. For
    # example, with this attribute, you can specify the `ExecutionId`,
    # `ExecutionType`, `ComplianceType` properties of the
    # `AWS:ComplianceItem` type.
    member context : ::Hash(::String, ::String), "Context"

    define_shape_methods
  end

  # Attributes are the entries within the inventory item content. It
  # contains name and value.
  class InventoryItemAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the inventory item attribute.
    member name : ::String, "Name", required: true

    # **Required.**
    # The data type of the inventory item attribute.
    member data_type : (AWS::SSM::InventoryAttributeDataType | ::String), "DataType", converter: AWS::SSM::Converters::InventoryAttributeDataType, required: true

    define_shape_methods
  end

  # The inventory item schema definition. Users can use this to compose
  # inventory query filters.
  class InventoryItemSchema
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the inventory type. Default inventory item type names
    # start with Amazon Web Services. Custom inventory type names will start
    # with Custom. Default inventory item types include the following:
    # `AWS:AWSComponent`, `AWS:Application`, `AWS:InstanceInformation`,
    # `AWS:Network`, and `AWS:WindowsUpdate`.
    member type_name : ::String, "TypeName", required: true

    # **Required.**
    # The schema attributes for inventory. This contains data type and
    # attribute name.
    member attributes : ::Array(AWS::SSM::InventoryItemAttribute), "Attributes", required: true

    # The schema version for the inventory item.
    member version : ::String, "Version"

    # The alias name of the inventory type. The alias name is used for
    # display purposes.
    member display_name : ::String, "DisplayName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::InventoryQueryOperatorType, InventoryQueryOperatorType,
    {Equal, "Equal", ""},
    {NotEqual, "NotEqual", ""},
    {BeginWith, "BeginWith", ""},
    {LessThan, "LessThan", ""},
    {GreaterThan, "GreaterThan", ""},
    {Exists, "Exists", ""},
  )

  # Inventory query results.
  class InventoryResultEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the inventory result entity. For example, for managed node
    # inventory the result will be the managed node ID. For EC2 instance
    # inventory, the result will be the instance ID.
    member id : ::String, "Id"

    # The data section in the inventory result entity JSON.
    member data : ::Hash(::String, AWS::SSM::InventoryResultItem), "Data"

    define_shape_methods
  end

  # The inventory result item.
  class InventoryResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the inventory result item type.
    member type_name : ::String, "TypeName", required: true

    # **Required.**
    # The schema version for the inventory result item/
    member schema_version : ::String, "SchemaVersion", required: true

    # **Required.**
    # Contains all the inventory data of the item type. Results include
    # attribute names and values.
    member content : ::Array(::Hash(::String, ::String)), "Content", required: true

    # The time inventory item data was captured.
    member capture_time : ::String, "CaptureTime"

    # MD5 hash of the inventory item type contents. The content hash is used
    # to determine whether to update inventory information. The PutInventory
    # API doesn't update the inventory item type contents if the MD5 hash
    # hasn't changed since last update.
    member content_hash : ::String, "ContentHash"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::InventorySchemaDeleteOption, InventorySchemaDeleteOption,
    {DisableSchema, "DisableSchema", ""},
    {DeleteSchema, "DeleteSchema", ""},
  )

  struct InvocationDoesNotExistPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The command ID and managed node ID you specified didn't match any
  # invocations. Verify the command ID and the managed node ID and try
  # again.
  class InvocationDoesNotExist < ServiceError
    json_error InvocationDoesNotExistPayload
  end

  struct ItemContentMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_name : ::String, "TypeName"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The inventory item has invalid content.
  class ItemContentMismatchException < ServiceError
    json_error ItemContentMismatchExceptionPayload, message: message, message_key: "Message"
  end

  struct ItemSizeLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_name : ::String, "TypeName"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The inventory item size has exceeded the size limit.
  class ItemSizeLimitExceededException < ServiceError
    json_error ItemSizeLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class LabelParameterVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The parameter name on which you want to attach one or more labels.
    #
    # **Note:**
    #
    # You can't enter the Amazon Resource Name (ARN) for a parameter, only
    # the parameter name itself.
    member name : ::String, "Name", required: true

    # The specific version of the parameter on which you want to attach one
    # or more labels. If no version is specified, the system attaches the
    # label to the latest version.
    member parameter_version : ::Int64, "ParameterVersion"

    # **Required.**
    # One or more labels to attach to the specified parameter version.
    member labels : ::Array(::String), "Labels", required: true

    define_shape_methods
  end

  class LabelParameterVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The label doesn't meet the requirements. For information about
    # parameter label requirements, see [Working with parameter
    # labels](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-paramstore-labels.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member invalid_labels : ::Array(::String), "InvalidLabels"

    # The version of the parameter that has been labeled.
    member parameter_version : ::Int64, "ParameterVersion", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::LastResourceDataSyncStatus, LastResourceDataSyncStatus,
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
    {Inprogress, "InProgress", ""},
  )

  class ListAssociationVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The association ID for which you want to view all versions.
    member association_id : ::String, "AssociationId", required: true

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssociationVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about all versions of the association for the specified
    # association ID.
    member association_versions : ::Array(AWS::SSM::AssociationVersionInfo), "AssociationVersions"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association_versions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more filters. Use a filter to return a more specific list of
    # results.
    #
    # **Note:**
    #
    # Filtering associations using the `InstanceID` attribute only returns
    # legacy associations created using the `InstanceID` attribute.
    # Associations targeting the managed node that are part of the Target
    # Attributes `ResourceGroup` or `Tags` aren't returned.
    member association_filter_list : ::Array(AWS::SSM::AssociationFilter), "AssociationFilterList"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The associations.
    member associations : ::Array(AWS::SSM::Association), "Associations"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCloudConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of items to return for this call.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # One or more filters to limit the cloud connectors returned in the
    # response.
    member filters : ::Array(AWS::SSM::CloudConnectorFilter), "Filters"

    define_shape_methods
  end

  class ListCloudConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of cloud connector summary objects.
    member cloud_connectors : ::Array(AWS::SSM::CloudConnectorSummary), "CloudConnectors"

    # The token to use when requesting the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCommandInvocationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (Optional) The invocations for a specific command ID.
    member command_id : ::String, "CommandId"

    # (Optional) The command execution details for a specific managed node
    # ID.
    member instance_id : ::String, "InstanceId"

    # (Optional) The maximum number of items to return for this call. The
    # call also returns a token that you can specify in a subsequent call to
    # get the next set of results.
    member max_results : ::Int32, "MaxResults"

    # (Optional) The token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "NextToken"

    # (Optional) One or more filters. Use a filter to return a more specific
    # list of results.
    member filters : ::Array(AWS::SSM::CommandFilter), "Filters"

    # (Optional) If set this returns the response of the command executions
    # and any command output. The default value is `false`.
    member details : ::Bool, "Details"

    define_shape_methods
  end

  class ListCommandInvocationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (Optional) A list of all invocations.
    member command_invocations : ::Array(AWS::SSM::CommandInvocation), "CommandInvocations"

    # (Optional) The token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListCommandsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (Optional) If provided, lists only the specified command.
    member command_id : ::String, "CommandId"

    # (Optional) Lists commands issued against this managed node ID.
    #
    # **Note:**
    #
    # You can't specify a managed node ID in the same command that you
    # specify `Status` = `Pending`. This is because the command hasn't
    # reached the managed node yet.
    member instance_id : ::String, "InstanceId"

    # (Optional) The maximum number of items to return for this call. The
    # call also returns a token that you can specify in a subsequent call to
    # get the next set of results.
    member max_results : ::Int32, "MaxResults"

    # (Optional) The token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "NextToken"

    # (Optional) One or more filters. Use a filter to return a more specific
    # list of results.
    member filters : ::Array(AWS::SSM::CommandFilter), "Filters"

    define_shape_methods
  end

  class ListCommandsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # (Optional) The list of commands requested by the user.
    member commands : ::Array(AWS::SSM::Command), "Commands"

    # (Optional) The token for the next set of items to return. (You
    # received this token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " commands="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListComplianceItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more compliance filters. Use a filter to return a more specific
    # list of results.
    member filters : ::Array(AWS::SSM::ComplianceStringFilter), "Filters"

    # The ID for the resources from which to get compliance information.
    # Currently, you can only specify one resource ID.
    member resource_ids : ::Array(::String), "ResourceIds"

    # The type of resource from which to get compliance information.
    # Currently, the only supported resource type is `ManagedInstance`.
    member resource_types : ::Array(::String), "ResourceTypes"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListComplianceItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of compliance information for the specified resource ID.
    member compliance_items : ::Array(AWS::SSM::ComplianceItem), "ComplianceItems"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListComplianceSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more compliance or inventory filters. Use a filter to return a
    # more specific list of results.
    member filters : ::Array(AWS::SSM::ComplianceStringFilter), "Filters"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. Currently, you
    # can specify null or 50. The call also returns a token that you can
    # specify in a subsequent call to get the next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListComplianceSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of compliant and non-compliant summary counts based on
    # compliance types. For example, this call returns State Manager
    # associations, patches, or custom compliance types according to the
    # filter criteria that you specified.
    member compliance_summary_items : ::Array(AWS::SSM::ComplianceSummaryItem), "ComplianceSummaryItems"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDocumentMetadataHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the change template.
    member name : ::String, "Name", required: true

    # The version of the change template.
    member document_version : ::String, "DocumentVersion"

    # **Required.**
    # The type of data for which details are being requested. Currently, the
    # only supported value is `DocumentReviews`.
    member metadata : (AWS::SSM::DocumentMetadataEnum | ::String), "Metadata", converter: AWS::SSM::Converters::DocumentMetadataEnum, required: true

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDocumentMetadataHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the change template.
    member name : ::String, "Name"

    # The version of the change template.
    member document_version : ::String, "DocumentVersion"

    # The user ID of the person in the organization who requested the review
    # of the change template.
    member author : ::String, "Author"

    # Information about the response to the change template approval
    # request.
    member metadata : AWS::SSM::DocumentMetadataResponseInfo, "Metadata"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDocumentVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the document. You can specify an Amazon Resource Name
    # (ARN).
    member name : ::String, "Name", required: true

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDocumentVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The document versions.
    member document_versions : ::Array(AWS::SSM::DocumentVersionInfo), "DocumentVersions"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDocumentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This data type is deprecated. Instead, use `Filters`.
    member document_filter_list : ::Array(AWS::SSM::DocumentFilter), "DocumentFilterList"

    # One or more `DocumentKeyValuesFilter` objects. Use a filter to return
    # a more specific list of results. For keys, you can specify one or more
    # key-value pair tags that have been applied to a document. Other valid
    # keys include `Owner`, `Name`, `PlatformTypes`, `DocumentType`,
    # `TargetType`, and `CloudProviders`. For example, to return documents
    # you own use `Key=Owner,Values=Self`. To specify a custom key-value
    # pair, use the format `Key=tag:tagName,Values=valueName`.
    #
    # **Note:**
    #
    # This API operation only supports filtering documents by using a single
    # tag key and one or more tag values. For example:
    # `Key=tag:tagName,Values=valueName1,valueName2`
    member filters : ::Array(AWS::SSM::DocumentKeyValuesFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDocumentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the SSM documents.
    member document_identifiers : ::Array(AWS::SSM::DocumentIdentifier), "DocumentIdentifiers"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInventoryEntriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The managed node ID for which you want inventory information.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The type of inventory item for which you want information.
    member type_name : ::String, "TypeName", required: true

    # One or more filters. Use a filter to return a more specific list of
    # results.
    member filters : ::Array(AWS::SSM::InventoryFilter), "Filters"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListInventoryEntriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of inventory item returned by the request.
    member type_name : ::String, "TypeName"

    # The managed node ID targeted by the request to query inventory
    # information.
    member instance_id : ::String, "InstanceId"

    # The inventory schema version used by the managed nodes.
    member schema_version : ::String, "SchemaVersion"

    # The time that inventory information was collected for the managed
    # nodes.
    member capture_time : ::String, "CaptureTime"

    # A list of inventory items on the managed nodes.
    member entries : ::Array(::Hash(::String, ::String)), "Entries"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNodesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Web Services managed resource data sync to
    # retrieve information about.
    #
    # For cross-account/cross-Region configurations, this parameter is
    # required, and the name of the supported resource data sync is
    # `AWS-QuickSetup-ManagedNode`.
    #
    # For single account/single-Region configurations, the parameter is not
    # required.
    member sync_name : ::String, "SyncName"

    # One or more filters. Use a filter to return a more specific list of
    # managed nodes.
    member filters : ::Array(AWS::SSM::NodeFilter), "Filters"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListNodesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of managed nodes that match the specified filter criteria.
    member nodes : ::Array(AWS::SSM::Node), "Nodes"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " nodes="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListNodesSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Web Services managed resource data sync to
    # retrieve information about.
    #
    # For cross-account/cross-Region configurations, this parameter is
    # required, and the name of the supported resource data sync is
    # `AWS-QuickSetup-ManagedNode`.
    #
    # For single account/single-Region configurations, the parameter is not
    # required.
    member sync_name : ::String, "SyncName"

    # One or more filters. Use a filter to generate a summary that matches
    # your specified filter criteria.
    member filters : ::Array(AWS::SSM::NodeFilter), "Filters"

    # **Required.**
    # Specify one or more aggregators to return a count of managed nodes
    # that match that expression. For example, a count of managed nodes by
    # operating system.
    member aggregators : ::Array(AWS::SSM::NodeAggregator), "Aggregators", required: true

    # The token for the next set of items to return. (You received this
    # token from a previous call.) The call also returns a token that you
    # can specify in a subsequent call to get the next set of results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListNodesSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A collection of objects reporting information about your managed
    # nodes, such as the count of nodes by operating system.
    member summary : ::Array(::Hash(::String, ::String)), "Summary"

    # The token to use when requesting the next set of items. If there are
    # no additional items to return, the string is empty.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOpsItemEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more OpsItem filters. Use a filter to return a more specific
    # list of results.
    member filters : ::Array(AWS::SSM::OpsItemEventFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOpsItemEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    # A list of event information for the specified OpsItems.
    member summaries : ::Array(AWS::SSM::OpsItemEventSummary), "Summaries"

    define_shape_methods
  end

  class ListOpsItemRelatedItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the OpsItem for which you want to list all related-item
    # resources.
    member ops_item_id : ::String, "OpsItemId"

    # One or more OpsItem filters. Use a filter to return a more specific
    # list of results.
    member filters : ::Array(AWS::SSM::OpsItemRelatedItemsFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOpsItemRelatedItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    # A list of related-item resources for the specified OpsItem.
    member summaries : ::Array(AWS::SSM::OpsItemRelatedItemSummary), "Summaries"

    define_shape_methods
  end

  class ListOpsMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more filters to limit the number of OpsMetadata objects
    # returned by the call.
    member filters : ::Array(AWS::SSM::OpsMetadataFilter), "Filters"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOpsMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of OpsMetadata objects.
    member ops_metadata_list : ::Array(AWS::SSM::OpsMetadata), "OpsMetadataList"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceComplianceSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more filters. Use a filter to return a more specific list of
    # results.
    member filters : ::Array(AWS::SSM::ComplianceStringFilter), "Filters"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListResourceComplianceSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary count for specified or targeted managed nodes. Summary count
    # includes information about compliant and non-compliant State Manager
    # associations, patch status, or custom items according to the filter
    # criteria that you specify.
    member resource_compliance_summary_items : ::Array(AWS::SSM::ResourceComplianceSummaryItem), "ResourceComplianceSummaryItems"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceDataSyncRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # View a list of resource data syncs according to the sync type. Specify
    # `SyncToDestination` to view resource data syncs that synchronize data
    # to an Amazon S3 bucket. Specify `SyncFromSource` to view resource data
    # syncs from Organizations or from multiple Amazon Web Services Regions.
    member sync_type : ::String, "SyncType"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListResourceDataSyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of your current resource data sync configurations and their
    # statuses.
    member resource_data_sync_items : ::Array(AWS::SSM::ResourceDataSyncItem), "ResourceDataSyncItems"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a list of tags for a specific resource type.
    member resource_type : (AWS::SSM::ResourceTypeForTagging | ::String), "ResourceType", converter: AWS::SSM::Converters::ResourceTypeForTagging, required: true

    # **Required.**
    # The resource ID for which you want to see a list of tags.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags.
    member tag_list : ::Array(AWS::SSM::Tag), "TagList"

    define_shape_methods
  end

  # Information about an Amazon Simple Storage Service (Amazon S3) bucket to
  # write managed node-level logs to.
  #
  # **Note:**
  #
  # `LoggingInfo` has been deprecated. To specify an Amazon Simple Storage
  # Service (Amazon S3) bucket to contain logs, instead use the
  # `OutputS3BucketName` and `OutputS3KeyPrefix` options in the
  # `TaskInvocationParameters` structure. For information about how Amazon
  # Web Services Systems Manager handles these options for the supported
  # maintenance window task types, see
  # MaintenanceWindowTaskInvocationParameters.
  class LoggingInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of an S3 bucket where execution logs are stored.
    member s3_bucket_name : ::String, "S3BucketName", required: true

    # **Required.**
    # The Amazon Web Services Region where the S3 bucket is located.
    member s3_region : ::String, "S3Region", required: true

    # (Optional) The S3 bucket subfolder.
    member s3_key_prefix : ::String, "S3KeyPrefix"

    define_shape_methods
  end

  # The parameters for an `AUTOMATION` task type.
  class MaintenanceWindowAutomationParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of an Automation runbook to use during task execution.
    member document_version : ::String, "DocumentVersion"

    # The parameters for the `AUTOMATION` task.
    #
    # For information about specifying and updating task parameters, see
    # RegisterTaskWithMaintenanceWindow and UpdateMaintenanceWindowTask.
    #
    # **Note:**
    #
    # `LoggingInfo` has been deprecated. To specify an Amazon Simple Storage
    # Service (Amazon S3) bucket to contain logs, instead use the
    # `OutputS3BucketName` and `OutputS3KeyPrefix` options in the
    # `TaskInvocationParameters` structure. For information about how Amazon
    # Web Services Systems Manager handles these options for the supported
    # maintenance window task types, see
    # MaintenanceWindowTaskInvocationParameters.
    #
    # `TaskParameters` has been deprecated. To specify parameters to pass to
    # a task when it runs, instead use the `Parameters` option in the
    # `TaskInvocationParameters` structure. For information about how
    # Systems Manager handles these options for the supported maintenance
    # window task types, see MaintenanceWindowTaskInvocationParameters.
    #
    # For `AUTOMATION` task types, Amazon Web Services Systems Manager
    # ignores any values specified for these parameters.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    define_shape_methods
  end

  # Describes the information about an execution of a maintenance window.
  class MaintenanceWindowExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window.
    member window_id : ::String, "WindowId"

    # The ID of the maintenance window execution.
    member window_execution_id : ::String, "WindowExecutionId"

    # The status of the execution.
    member status : (AWS::SSM::MaintenanceWindowExecutionStatus | ::String), "Status", converter: AWS::SSM::Converters::MaintenanceWindowExecutionStatus

    # The details explaining the status. Not available for all status
    # values.
    member status_details : ::String, "StatusDetails"

    # The time the execution started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the execution finished.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::MaintenanceWindowExecutionStatus, MaintenanceWindowExecutionStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {SkippedOverlapping, "SKIPPED_OVERLAPPING", ""},
  )

  # Information about a task execution performed as part of a maintenance
  # window execution.
  class MaintenanceWindowExecutionTaskIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window execution that ran the task.
    member window_execution_id : ::String, "WindowExecutionId"

    # The ID of the specific task execution in the maintenance window
    # execution.
    member task_execution_id : ::String, "TaskExecutionId"

    # The status of the task execution.
    member status : (AWS::SSM::MaintenanceWindowExecutionStatus | ::String), "Status", converter: AWS::SSM::Converters::MaintenanceWindowExecutionStatus

    # The details explaining the status of the task execution. Not available
    # for all status values.
    member status_details : ::String, "StatusDetails"

    # The time the task execution started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the task execution finished.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the task that ran.
    member task_arn : ::String, "TaskArn"

    # The type of task that ran.
    member task_type : (AWS::SSM::MaintenanceWindowTaskType | ::String), "TaskType", converter: AWS::SSM::Converters::MaintenanceWindowTaskType

    # The details for the CloudWatch alarm applied to your maintenance
    # window task.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    # The CloudWatch alarm that was invoked by the maintenance window task.
    member triggered_alarms : ::Array(AWS::SSM::AlarmStateInformation), "TriggeredAlarms"

    define_shape_methods
  end

  # Describes the information about a task invocation for a particular
  # target as part of a task execution performed as part of a maintenance
  # window execution.
  class MaintenanceWindowExecutionTaskInvocationIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window execution that ran the task.
    member window_execution_id : ::String, "WindowExecutionId"

    # The ID of the specific task execution in the maintenance window
    # execution.
    member task_execution_id : ::String, "TaskExecutionId"

    # The ID of the task invocation.
    member invocation_id : ::String, "InvocationId"

    # The ID of the action performed in the service that actually handled
    # the task invocation. If the task type is `RUN_COMMAND`, this value is
    # the command ID.
    member execution_id : ::String, "ExecutionId"

    # The task type.
    member task_type : (AWS::SSM::MaintenanceWindowTaskType | ::String), "TaskType", converter: AWS::SSM::Converters::MaintenanceWindowTaskType

    # The parameters that were provided for the invocation when it was run.
    member parameters : ::String, "Parameters"

    # The status of the task invocation.
    member status : (AWS::SSM::MaintenanceWindowExecutionStatus | ::String), "Status", converter: AWS::SSM::Converters::MaintenanceWindowExecutionStatus

    # The details explaining the status of the task invocation. Not
    # available for all status values.
    member status_details : ::String, "StatusDetails"

    # The time the invocation started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the invocation finished.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # User-provided value that was specified when the target was registered
    # with the maintenance window. This was also included in any Amazon
    # CloudWatch Events events raised during the task invocation.
    member owner_information : ::String, "OwnerInformation"

    # The ID of the target definition in this maintenance window the
    # invocation was performed for.
    member window_target_id : ::String, "WindowTargetId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_execution_id="
      @window_execution_id.inspect(io)
      io << ", task_execution_id="
      @task_execution_id.inspect(io)
      io << ", invocation_id="
      @invocation_id.inspect(io)
      io << ", execution_id="
      @execution_id.inspect(io)
      io << ", task_type="
      @task_type.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", status_details="
      @status_details.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", owner_information="
      io << "[REDACTED]"
      io << ", window_target_id="
      @window_target_id.inspect(io)
      io << ">"
    end
  end

  # Filter used in the request. Supported filter keys depend on the API
  # operation that includes the filter. API operations that use
  # `MaintenanceWindowFilter>` include the following:
  #
  # - DescribeMaintenanceWindowExecutions
  # - DescribeMaintenanceWindowExecutionTaskInvocations
  # - DescribeMaintenanceWindowExecutionTasks
  # - DescribeMaintenanceWindows
  # - DescribeMaintenanceWindowTargets
  # - DescribeMaintenanceWindowTasks
  class MaintenanceWindowFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the filter.
    member key : ::String, "Key"

    # The filter values.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  # Information about the maintenance window.
  class MaintenanceWindowIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window.
    member window_id : ::String, "WindowId"

    # The name of the maintenance window.
    member name : ::String, "Name"

    # A description of the maintenance window.
    member description : ::String, "Description"

    # Indicates whether the maintenance window is enabled.
    member enabled : ::Bool, "Enabled", default: false

    # The duration of the maintenance window in hours.
    member duration : ::Int32, "Duration"

    # The number of hours before the end of the maintenance window that
    # Amazon Web Services Systems Manager stops scheduling new tasks for
    # execution.
    member cutoff : ::Int32, "Cutoff", default: 0

    # The schedule of the maintenance window in the form of a cron or rate
    # expression.
    member schedule : ::String, "Schedule"

    # The time zone that the scheduled maintenance window executions are
    # based on, in Internet Assigned Numbers Authority (IANA) format.
    member schedule_timezone : ::String, "ScheduleTimezone"

    # The number of days to wait to run a maintenance window after the
    # scheduled cron expression date and time.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # The date and time, in ISO-8601 Extended format, for when the
    # maintenance window is scheduled to become inactive.
    member end_date : ::String, "EndDate"

    # The date and time, in ISO-8601 Extended format, for when the
    # maintenance window is scheduled to become active.
    member start_date : ::String, "StartDate"

    # The next time the maintenance window will actually run, taking into
    # account any specified times for the maintenance window to become
    # active or inactive.
    member next_execution_time : ::String, "NextExecutionTime"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", enabled="
      @enabled.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", cutoff="
      @cutoff.inspect(io)
      io << ", schedule="
      @schedule.inspect(io)
      io << ", schedule_timezone="
      @schedule_timezone.inspect(io)
      io << ", schedule_offset="
      @schedule_offset.inspect(io)
      io << ", end_date="
      @end_date.inspect(io)
      io << ", start_date="
      @start_date.inspect(io)
      io << ", next_execution_time="
      @next_execution_time.inspect(io)
      io << ">"
    end
  end

  # The maintenance window to which the specified target belongs.
  class MaintenanceWindowIdentityForTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window.
    member window_id : ::String, "WindowId"

    # The name of the maintenance window.
    member name : ::String, "Name"

    define_shape_methods
  end

  # The parameters for a `LAMBDA` task type.
  #
  # For information about specifying and updating task parameters, see
  # RegisterTaskWithMaintenanceWindow and UpdateMaintenanceWindowTask.
  #
  # **Note:**
  #
  # `LoggingInfo` has been deprecated. To specify an Amazon Simple Storage
  # Service (Amazon S3) bucket to contain logs, instead use the
  # `OutputS3BucketName` and `OutputS3KeyPrefix` options in the
  # `TaskInvocationParameters` structure. For information about how Amazon
  # Web Services Systems Manager handles these options for the supported
  # maintenance window task types, see
  # MaintenanceWindowTaskInvocationParameters.
  #
  # `TaskParameters` has been deprecated. To specify parameters to pass to a
  # task when it runs, instead use the `Parameters` option in the
  # `TaskInvocationParameters` structure. For information about how Systems
  # Manager handles these options for the supported maintenance window task
  # types, see MaintenanceWindowTaskInvocationParameters.
  #
  # For Lambda tasks, Systems Manager ignores any values specified for
  # TaskParameters and LoggingInfo.
  class MaintenanceWindowLambdaParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pass client-specific information to the Lambda function that you are
    # invoking. You can then process the client information in your Lambda
    # function as you choose through the context variable.
    member client_context : ::String, "ClientContext"

    # (Optional) Specify an Lambda function version or alias name. If you
    # specify a function version, the operation uses the qualified function
    # Amazon Resource Name (ARN) to invoke a specific Lambda function. If
    # you specify an alias name, the operation uses the alias ARN to invoke
    # the Lambda function version to which the alias points.
    member qualifier : ::String, "Qualifier"

    # JSON to provide to your Lambda function as input.
    member payload : ::Bytes, "Payload", converter: AWS::JSON::Base64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_context="
      @client_context.inspect(io)
      io << ", qualifier="
      @qualifier.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::MaintenanceWindowResourceType, MaintenanceWindowResourceType,
    {Instance, "INSTANCE", ""},
    {ResourceGroup, "RESOURCE_GROUP", ""},
  )

  # The parameters for a `RUN_COMMAND` task type.
  #
  # For information about specifying and updating task parameters, see
  # RegisterTaskWithMaintenanceWindow and UpdateMaintenanceWindowTask.
  #
  # **Note:**
  #
  # `LoggingInfo` has been deprecated. To specify an Amazon Simple Storage
  # Service (Amazon S3) bucket to contain logs, instead use the
  # `OutputS3BucketName` and `OutputS3KeyPrefix` options in the
  # `TaskInvocationParameters` structure. For information about how Amazon
  # Web Services Systems Manager handles these options for the supported
  # maintenance window task types, see
  # MaintenanceWindowTaskInvocationParameters.
  #
  # `TaskParameters` has been deprecated. To specify parameters to pass to a
  # task when it runs, instead use the `Parameters` option in the
  # `TaskInvocationParameters` structure. For information about how Systems
  # Manager handles these options for the supported maintenance window task
  # types, see MaintenanceWindowTaskInvocationParameters.
  #
  # For `RUN_COMMAND` tasks, Systems Manager uses specified values for
  # `TaskParameters` and `LoggingInfo` only if no values are specified for
  # `TaskInvocationParameters`.
  class MaintenanceWindowRunCommandParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the commands to run.
    member comment : ::String, "Comment"

    member cloud_watch_output_config : AWS::SSM::CloudWatchOutputConfig, "CloudWatchOutputConfig"

    # The SHA-256 or SHA-1 hash created by the system when the document was
    # created. SHA-1 hashes have been deprecated.
    member document_hash : ::String, "DocumentHash"

    # SHA-256 or SHA-1. SHA-1 hashes have been deprecated.
    member document_hash_type : (AWS::SSM::DocumentHashType | ::String), "DocumentHashType", converter: AWS::SSM::Converters::DocumentHashType

    # The Amazon Web Services Systems Manager document (SSM document)
    # version to use in the request. You can specify `$DEFAULT`, `$LATEST`,
    # or a specific version number. If you run commands by using the Amazon
    # Web Services CLI, then you must escape the first two options by using
    # a backslash. If you specify a version number, then you don't need to
    # use the backslash. For example:
    #
    # `--document-version "\$DEFAULT"`
    #
    # `--document-version "\$LATEST"`
    #
    # `--document-version "3"`
    member document_version : ::String, "DocumentVersion"

    # Configurations for sending notifications about command status changes
    # on a per-managed node basis.
    member notification_config : AWS::SSM::NotificationConfig, "NotificationConfig"

    # The name of the Amazon Simple Storage Service (Amazon S3) bucket.
    member output_s3_bucket_name : ::String, "OutputS3BucketName"

    # The S3 bucket subfolder.
    member output_s3_key_prefix : ::String, "OutputS3KeyPrefix"

    # The parameters for the `RUN_COMMAND` task execution.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # The Amazon Resource Name (ARN) of the IAM service role for Amazon Web
    # Services Systems Manager to assume when running a maintenance window
    # task. If you do not specify a service role ARN, Systems Manager uses a
    # service-linked role in your account. If no appropriate service-linked
    # role for Systems Manager exists in your account, it is created when
    # you run `RegisterTaskWithMaintenanceWindow`.
    #
    # However, for an improved security posture, we strongly recommend
    # creating a custom policy and custom service role for running your
    # maintenance window tasks. The policy can be crafted to provide only
    # the permissions needed for your particular maintenance window tasks.
    # For more information, see [Setting up Maintenance
    # Windows](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-maintenance-permissions.html)
    # in the in the *Amazon Web Services Systems Manager User Guide*.
    member service_role_arn : ::String, "ServiceRoleArn"

    # If this time is reached and the command hasn't already started
    # running, it doesn't run.
    member timeout_seconds : ::Int32, "TimeoutSeconds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comment="
      @comment.inspect(io)
      io << ", cloud_watch_output_config="
      @cloud_watch_output_config.inspect(io)
      io << ", document_hash="
      @document_hash.inspect(io)
      io << ", document_hash_type="
      @document_hash_type.inspect(io)
      io << ", document_version="
      @document_version.inspect(io)
      io << ", notification_config="
      @notification_config.inspect(io)
      io << ", output_s3_bucket_name="
      @output_s3_bucket_name.inspect(io)
      io << ", output_s3_key_prefix="
      @output_s3_key_prefix.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", service_role_arn="
      @service_role_arn.inspect(io)
      io << ", timeout_seconds="
      @timeout_seconds.inspect(io)
      io << ">"
    end
  end

  # The parameters for a `STEP_FUNCTIONS` task.
  #
  # For information about specifying and updating task parameters, see
  # RegisterTaskWithMaintenanceWindow and UpdateMaintenanceWindowTask.
  #
  # **Note:**
  #
  # `LoggingInfo` has been deprecated. To specify an Amazon Simple Storage
  # Service (Amazon S3) bucket to contain logs, instead use the
  # `OutputS3BucketName` and `OutputS3KeyPrefix` options in the
  # `TaskInvocationParameters` structure. For information about how Amazon
  # Web Services Systems Manager handles these options for the supported
  # maintenance window task types, see
  # MaintenanceWindowTaskInvocationParameters.
  #
  # `TaskParameters` has been deprecated. To specify parameters to pass to a
  # task when it runs, instead use the `Parameters` option in the
  # `TaskInvocationParameters` structure. For information about how Systems
  # Manager handles these options for the supported maintenance window task
  # types, see MaintenanceWindowTaskInvocationParameters.
  #
  # For Step Functions tasks, Systems Manager ignores any values specified
  # for `TaskParameters` and `LoggingInfo`.
  class MaintenanceWindowStepFunctionsParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inputs for the `STEP_FUNCTIONS` task.
    member input : ::String, "Input"

    # The name of the `STEP_FUNCTIONS` task.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " input="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  # The target registered with the maintenance window.
  class MaintenanceWindowTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window to register the target with.
    member window_id : ::String, "WindowId"

    # The ID of the target.
    member window_target_id : ::String, "WindowTargetId"

    # The type of target that is being registered with the maintenance
    # window.
    member resource_type : (AWS::SSM::MaintenanceWindowResourceType | ::String), "ResourceType", converter: AWS::SSM::Converters::MaintenanceWindowResourceType

    # The targets, either managed nodes or tags.
    #
    # Specify managed nodes using the following format:
    #
    # `Key=instanceids,Values=,`
    #
    # Tags are specified using the following format:
    #
    # `Key=,Values=`.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # A user-provided value that will be included in any Amazon CloudWatch
    # Events events that are raised while running tasks for these targets in
    # this maintenance window.
    member owner_information : ::String, "OwnerInformation"

    # The name for the maintenance window target.
    member name : ::String, "Name"

    # A description for the target.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", window_target_id="
      @window_target_id.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", owner_information="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about a task defined for a maintenance window.
  class MaintenanceWindowTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window where the task is registered.
    member window_id : ::String, "WindowId"

    # The task ID.
    member window_task_id : ::String, "WindowTaskId"

    # The resource that the task uses during execution. For `RUN_COMMAND`
    # and `AUTOMATION` task types, `TaskArn` is the Amazon Web Services
    # Systems Manager (SSM document) name or ARN. For `LAMBDA` tasks, it's
    # the function name or ARN. For `STEP_FUNCTIONS` tasks, it's the state
    # machine ARN.
    #
    # **Note:**
    #
    # Maintenance Window does not validate the TaskArn when you register a
    # task. A successful registration does not guarantee that the TaskArn is
    # valid.
    member task_arn : ::String, "TaskArn"

    # The type of task.
    member type_ : (AWS::SSM::MaintenanceWindowTaskType | ::String), "Type", converter: AWS::SSM::Converters::MaintenanceWindowTaskType

    # The targets (either managed nodes or tags). Managed nodes are
    # specified using `Key=instanceids,Values=,`. Tags are specified using
    # `Key=,Values=`.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The parameters that should be passed to the task when it is run.
    #
    # **Note:**
    #
    # `TaskParameters` has been deprecated. To specify parameters to pass to
    # a task when it runs, instead use the `Parameters` option in the
    # `TaskInvocationParameters` structure. For information about how
    # Systems Manager handles these options for the supported maintenance
    # window task types, see MaintenanceWindowTaskInvocationParameters.
    member task_parameters : ::Hash(::String, AWS::SSM::MaintenanceWindowTaskParameterValueExpression), "TaskParameters"

    # The priority of the task in the maintenance window. The lower the
    # number, the higher the priority. Tasks that have the same priority are
    # scheduled in parallel.
    member priority : ::Int32, "Priority", default: 0

    # Information about an S3 bucket to write task-level logs to.
    #
    # **Note:**
    #
    # `LoggingInfo` has been deprecated. To specify an Amazon Simple Storage
    # Service (Amazon S3) bucket to contain logs, instead use the
    # `OutputS3BucketName` and `OutputS3KeyPrefix` options in the
    # `TaskInvocationParameters` structure. For information about how Amazon
    # Web Services Systems Manager handles these options for the supported
    # maintenance window task types, see
    # MaintenanceWindowTaskInvocationParameters.
    member logging_info : AWS::SSM::LoggingInfo, "LoggingInfo"

    # The Amazon Resource Name (ARN) of the IAM service role for Amazon Web
    # Services Systems Manager to assume when running a maintenance window
    # task. If you do not specify a service role ARN, Systems Manager uses a
    # service-linked role in your account. If no appropriate service-linked
    # role for Systems Manager exists in your account, it is created when
    # you run `RegisterTaskWithMaintenanceWindow`.
    #
    # However, for an improved security posture, we strongly recommend
    # creating a custom policy and custom service role for running your
    # maintenance window tasks. The policy can be crafted to provide only
    # the permissions needed for your particular maintenance window tasks.
    # For more information, see [Setting up Maintenance
    # Windows](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-maintenance-permissions.html)
    # in the in the *Amazon Web Services Systems Manager User Guide*.
    member service_role_arn : ::String, "ServiceRoleArn"

    # The maximum number of targets this task can be run for, in parallel.
    #
    # **Note:**
    #
    # Although this element is listed as "Required: No", a value can be
    # omitted only when you are registering or updating a [targetless
    # task](https://docs.aws.amazon.com/systems-manager/latest/userguide/maintenance-windows-targetless-tasks.html)
    # You must provide a value in all other cases.
    #
    # For maintenance window tasks without a target specified, you can't
    # supply a value for this option. Instead, the system inserts a
    # placeholder value of `1`. This value doesn't affect the running of
    # your task.
    member max_concurrency : ::String, "MaxConcurrency"

    # The maximum number of errors allowed before this task stops being
    # scheduled.
    #
    # **Note:**
    #
    # Although this element is listed as "Required: No", a value can be
    # omitted only when you are registering or updating a [targetless
    # task](https://docs.aws.amazon.com/systems-manager/latest/userguide/maintenance-windows-targetless-tasks.html)
    # You must provide a value in all other cases.
    #
    # For maintenance window tasks without a target specified, you can't
    # supply a value for this option. Instead, the system inserts a
    # placeholder value of `1`. This value doesn't affect the running of
    # your task.
    member max_errors : ::String, "MaxErrors"

    # The task name.
    member name : ::String, "Name"

    # A description of the task.
    member description : ::String, "Description"

    # The specification for whether tasks should continue to run after the
    # cutoff time specified in the maintenance windows is reached.
    member cutoff_behavior : (AWS::SSM::MaintenanceWindowTaskCutoffBehavior | ::String), "CutoffBehavior", converter: AWS::SSM::Converters::MaintenanceWindowTaskCutoffBehavior

    # The details for the CloudWatch alarm applied to your maintenance
    # window task.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", window_task_id="
      @window_task_id.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", task_parameters="
      io << "[REDACTED]"
      io << ", priority="
      @priority.inspect(io)
      io << ", logging_info="
      @logging_info.inspect(io)
      io << ", service_role_arn="
      @service_role_arn.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", cutoff_behavior="
      @cutoff_behavior.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::MaintenanceWindowTaskCutoffBehavior, MaintenanceWindowTaskCutoffBehavior,
    {ContinueTask, "CONTINUE_TASK", ""},
    {CancelTask, "CANCEL_TASK", ""},
  )

  # The parameters for task execution.
  class MaintenanceWindowTaskInvocationParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameters for a `RUN_COMMAND` task type.
    member run_command : AWS::SSM::MaintenanceWindowRunCommandParameters, "RunCommand"

    # The parameters for an `AUTOMATION` task type.
    member automation : AWS::SSM::MaintenanceWindowAutomationParameters, "Automation"

    # The parameters for a `STEP_FUNCTIONS` task type.
    member step_functions : AWS::SSM::MaintenanceWindowStepFunctionsParameters, "StepFunctions"

    # The parameters for a `LAMBDA` task type.
    member lambda : AWS::SSM::MaintenanceWindowLambdaParameters, "Lambda"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " run_command="
      io << "[REDACTED]"
      io << ", automation="
      @automation.inspect(io)
      io << ", step_functions="
      io << "[REDACTED]"
      io << ", lambda="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Defines the values for a task parameter.
  class MaintenanceWindowTaskParameterValueExpression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This field contains an array of 0 or more strings, each 1 to 255
    # characters in length.
    member values : ::Array(::String), "Values"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " values="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::MaintenanceWindowTaskType, MaintenanceWindowTaskType,
    {RunCommand, "RUN_COMMAND", ""},
    {Automation, "AUTOMATION", ""},
    {StepFunctions, "STEP_FUNCTIONS", ""},
    {Lambda, "LAMBDA", ""},
  )

  struct MalformedResourcePolicyDocumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified policy document is malformed or invalid, or excessive
  # `PutResourcePolicy` or `DeleteResourcePolicy` calls have been made.
  class MalformedResourcePolicyDocumentException < ServiceError
    json_error MalformedResourcePolicyDocumentExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ManagedStatus, ManagedStatus,
    {All, "All", ""},
    {Managed, "Managed", ""},
    {Unmanaged, "Unmanaged", ""},
  )

  struct MaxDocumentSizeExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The size limit of a document is 64 KB.
  class MaxDocumentSizeExceeded < ServiceError
    json_error MaxDocumentSizeExceededPayload, message: message, message_key: "Message"
  end

  # Metadata to assign to an Application Manager application.
  class MetadataValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Metadata value to assign to an Application Manager application.
    member value : ::String, "Value"

    define_shape_methods
  end

  class ModifyDocumentPermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the document that you want to share.
    member name : ::String, "Name", required: true

    # **Required.**
    # The permission type for the document. The permission type can be
    # *Share*.
    member permission_type : (AWS::SSM::DocumentPermissionType | ::String), "PermissionType", converter: AWS::SSM::Converters::DocumentPermissionType, required: true

    # The Amazon Web Services users that should have access to the document.
    # The account IDs can either be a group of account IDs or *All*. You
    # must specify a value for this parameter or the `AccountIdsToRemove`
    # parameter.
    member account_ids_to_add : ::Array(::String), "AccountIdsToAdd"

    # The Amazon Web Services users that should no longer have access to the
    # document. The Amazon Web Services user can either be a group of
    # account IDs or *All*. This action has a higher priority than
    # `AccountIdsToAdd`. If you specify an ID to add and the same ID to
    # remove, the system removes access to the document. You must specify a
    # value for this parameter or the `AccountIdsToAdd` parameter.
    member account_ids_to_remove : ::Array(::String), "AccountIdsToRemove"

    # (Optional) The version of the document to share. If it isn't
    # specified, the system choose the `Default` version to share.
    member shared_document_version : ::String, "SharedDocumentVersion"

    define_shape_methods
  end

  class ModifyDocumentPermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct NoLongerSupportedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested operation is no longer supported by Systems Manager.
  class NoLongerSupportedException < ServiceError
    json_error NoLongerSupportedExceptionPayload, message: message, message_key: "Message"
  end

  # Details about an individual managed node.
  class Node
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The UTC timestamp for when the managed node data was last captured.
    member capture_time : ::Time, "CaptureTime", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the managed node.
    member id : ::String, "Id"

    # Information about the ownership of the managed node.
    member owner : AWS::SSM::NodeOwnerInfo, "Owner"

    # The Amazon Web Services Region that a managed node was created in or
    # assigned to.
    member region : ::String, "Region"

    # Information about the type of node.
    member node_type : AWS::SSM::NodeType::Type, "NodeType", converter: AWS::SSM::NodeType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " capture_time="
      @capture_time.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", owner="
      @owner.inspect(io)
      io << ", region="
      @region.inspect(io)
      io << ", node_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # One or more aggregators for viewing counts of nodes using different
  # dimensions.
  class NodeAggregator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The aggregator type for limiting a node summary. Currently, only
    # `Count` is supported.
    member aggregator_type : (AWS::SSM::NodeAggregatorType | ::String), "AggregatorType", converter: AWS::SSM::Converters::NodeAggregatorType, required: true

    # **Required.**
    # The data type name to use for viewing counts of nodes. Currently, only
    # `Instance` is supported.
    member type_name : (AWS::SSM::NodeTypeName | ::String), "TypeName", converter: AWS::SSM::Converters::NodeTypeName, required: true

    # **Required.**
    # The name of a node attribute on which to limit the count of nodes.
    member attribute_name : (AWS::SSM::NodeAttributeName | ::String), "AttributeName", converter: AWS::SSM::Converters::NodeAttributeName, required: true

    # Information about aggregators used to refine a node summary.
    member aggregators : ::Array(AWS::SSM::NodeAggregator), "Aggregators"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::NodeAggregatorType, NodeAggregatorType,
    {Count, "Count", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::NodeAttributeName, NodeAttributeName,
    {AgentVersion, "AgentVersion", ""},
    {PlatformName, "PlatformName", ""},
    {PlatformType, "PlatformType", ""},
    {PlatformVersion, "PlatformVersion", ""},
    {Region, "Region", ""},
    {ResourceType, "ResourceType", ""},
    {SourceType, "SourceType", ""},
    {AvailabilityZone, "AvailabilityZone", ""},
  )

  # The filters for the operation.
  class NodeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member key : (AWS::SSM::NodeFilterKey | ::String), "Key", converter: AWS::SSM::Converters::NodeFilterKey, required: true

    # **Required.**
    # A filter value supported by the specified key. For example, for the
    # key `PlatformType`, supported values include `Linux` and `Windows`.
    member values : ::Array(::String), "Values", required: true

    # The type of filter operator.
    member type_ : (AWS::SSM::NodeFilterOperatorType | ::String), "Type", converter: AWS::SSM::Converters::NodeFilterOperatorType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::NodeFilterKey, NodeFilterKey,
    {AgentType, "AgentType", ""},
    {AgentVersion, "AgentVersion", ""},
    {ComputerName, "ComputerName", ""},
    {InstanceId, "InstanceId", ""},
    {InstanceStatus, "InstanceStatus", ""},
    {IpAddress, "IpAddress", ""},
    {ManagedStatus, "ManagedStatus", ""},
    {PlatformName, "PlatformName", ""},
    {PlatformType, "PlatformType", ""},
    {PlatformVersion, "PlatformVersion", ""},
    {ResourceType, "ResourceType", ""},
    {OrganizationalUnitId, "OrganizationalUnitId", ""},
    {OrganizationalUnitPath, "OrganizationalUnitPath", ""},
    {Region, "Region", ""},
    {AccountId, "AccountId", ""},
    {SourceType, "SourceType", ""},
    {SourceId, "SourceId", ""},
    {SourceLocation, "SourceLocation", ""},
    {AvailabilityZone, "AvailabilityZone", ""},
    {AvailabilityZoneId, "AvailabilityZoneId", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::NodeFilterOperatorType, NodeFilterOperatorType,
    {Equal, "Equal", ""},
    {NotEqual, "NotEqual", ""},
    {BeginWith, "BeginWith", ""},
  )

  # Information about ownership of a managed node.
  class NodeOwnerInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Amazon Web Services account that owns the managed node.
    member account_id : ::String, "AccountId"

    # The ID of the organization unit (OU) that the account is part of.
    member organizational_unit_id : ::String, "OrganizationalUnitId"

    # The path for the organizational unit (OU) that owns the managed node.
    # The path for the OU is built using the IDs of the organization, root,
    # and all OUs in the path down to and including the OU. For example:
    #
    # `o-a1b2c3d4e5/r-f6g7h8i9j0example/ou-ghi0-awsccccc/ou-jkl0-awsddddd/`
    member organizational_unit_path : ::String, "OrganizationalUnitPath"

    define_shape_methods
  end

  # Information about a managed node's type.
  module NodeType
    module Readers
      define_variant_readers(
        {as_instance, Variants::Instance, AWS::SSM::InstanceInfo},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about a specific managed node.
      class Instance
        getter value : AWS::SSM::InstanceInfo

        def initialize(@value : AWS::SSM::InstanceInfo)
        end

        include Readers
        override_variant_reader(as_instance, AWS::SSM::InstanceInfo)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::SSM::InstanceInfo.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Instance | Unknown

    define_variant_factories(
      {instance, Instance, AWS::SSM::InstanceInfo},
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
                 when "Instance" then Variants::Instance.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NodeType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NodeType",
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
              in Variants::Instance then "Instance"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("SSM::NodeType::Unknown"))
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
        pull.read_array { arr << ::AWS::SSM::NodeType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::SSM::NodeType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::SSM::NodeType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::SSM::NodeType.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::NodeTypeName, NodeTypeName,
    {Instance, "Instance", ""},
  )

  # A summary of resources that aren't compliant. The summary is organized
  # according to resource type.
  class NonCompliantSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of compliance items that aren't compliant.
    member non_compliant_count : ::Int32, "NonCompliantCount", default: 0

    # A summary of the non-compliance severity by compliance type
    member severity_summary : AWS::SSM::SeveritySummary, "SeveritySummary"

    define_shape_methods
  end

  # Configurations for sending notifications.
  class NotificationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Resource Name (ARN) for an Amazon Simple Notification
    # Service (Amazon SNS) topic. Run Command pushes notifications about
    # command status changes to this topic.
    member notification_arn : ::String, "NotificationArn"

    # The different events for which you can receive notifications. To learn
    # more about these events, see [Monitoring Systems Manager status
    # changes using Amazon SNS
    # notifications](https://docs.aws.amazon.com/systems-manager/latest/userguide/monitoring-sns-notifications.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member notification_events : ::Array((AWS::SSM::NotificationEvent | ::String)), "NotificationEvents", converter: ::JSON::ArrayConverter(AWS::SSM::Converters::NotificationEvent)

    # The type of notification.
    #
    # - `Command`: Receive notification when the status of a command
    #   changes.
    # - `Invocation`: For commands sent to multiple managed nodes, receive
    #   notification on a per-node basis when the status of a command
    #   changes.
    member notification_type : (AWS::SSM::NotificationType | ::String), "NotificationType", converter: AWS::SSM::Converters::NotificationType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::NotificationEvent, NotificationEvent,
    {All, "All", ""},
    {InProgress, "InProgress", ""},
    {Success, "Success", ""},
    {TimedOut, "TimedOut", ""},
    {Cancelled, "Cancelled", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::NotificationType, NotificationType,
    {Command, "Command", ""},
    {Invocation, "Invocation", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::OperatingSystem, OperatingSystem,
    {Windows, "WINDOWS", ""},
    {AmazonLinux, "AMAZON_LINUX", ""},
    {AmazonLinux2, "AMAZON_LINUX_2", ""},
    {AmazonLinux2022, "AMAZON_LINUX_2022", ""},
    {Ubuntu, "UBUNTU", ""},
    {RedhatEnterpriseLinux, "REDHAT_ENTERPRISE_LINUX", ""},
    {Suse, "SUSE", ""},
    {Centos, "CENTOS", ""},
    {OracleLinux, "ORACLE_LINUX", ""},
    {Debian, "DEBIAN", ""},
    {Macos, "MACOS", ""},
    {Raspbian, "RASPBIAN", ""},
    {RockyLinux, "ROCKY_LINUX", ""},
    {AlmaLinux, "ALMA_LINUX", ""},
    {AmazonLinux2023, "AMAZON_LINUX_2023", ""},
  )

  # One or more aggregators for viewing counts of OpsData using different
  # dimensions such as `Source`, `CreatedTime`, or `Source and CreatedTime`,
  # to name a few.
  class OpsAggregator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Either a `Range` or `Count` aggregator for limiting an OpsData
    # summary.
    member aggregator_type : ::String, "AggregatorType"

    # The data type name to use for viewing counts of OpsData.
    member type_name : ::String, "TypeName"

    # The name of an OpsData attribute on which to limit the count of
    # OpsData.
    member attribute_name : ::String, "AttributeName"

    # The aggregator value.
    member values : ::Hash(::String, ::String), "Values"

    # The aggregator filters.
    member filters : ::Array(AWS::SSM::OpsFilter), "Filters"

    # A nested aggregator for viewing counts of OpsData.
    member aggregators : ::Array(AWS::SSM::OpsAggregator), "Aggregators"

    define_shape_methods
  end

  # The result of the query.
  class OpsEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The query ID.
    member id : ::String, "Id"

    # The data returned by the query.
    member data : ::Hash(::String, AWS::SSM::OpsEntityItem), "Data"

    define_shape_methods
  end

  # The OpsData summary.
  class OpsEntityItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time the OpsData was captured.
    member capture_time : ::String, "CaptureTime"

    # The details of an OpsData summary.
    member content : ::Array(::Hash(::String, ::String)), "Content"

    define_shape_methods
  end

  # A filter for viewing OpsData summaries.
  class OpsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member key : ::String, "Key", required: true

    # **Required.**
    # The filter value.
    member values : ::Array(::String), "Values", required: true

    # The type of filter.
    member type_ : (AWS::SSM::OpsFilterOperatorType | ::String), "Type", converter: AWS::SSM::Converters::OpsFilterOperatorType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::OpsFilterOperatorType, OpsFilterOperatorType,
    {Equal, "Equal", ""},
    {NotEqual, "NotEqual", ""},
    {BeginWith, "BeginWith", ""},
    {LessThan, "LessThan", ""},
    {GreaterThan, "GreaterThan", ""},
    {Exists, "Exists", ""},
  )

  # Operations engineers and IT professionals use Amazon Web Services
  # Systems Manager OpsCenter to view, investigate, and remediate
  # operational work items (OpsItems) impacting the performance and health
  # of their Amazon Web Services resources. OpsCenter is integrated with
  # Amazon EventBridge and Amazon CloudWatch. This means you can configure
  # these services to automatically create an OpsItem in OpsCenter when a
  # CloudWatch alarm enters the ALARM state or when EventBridge processes an
  # event from any Amazon Web Services service that publishes events.
  # Configuring Amazon CloudWatch alarms and EventBridge events to
  # automatically create OpsItems allows you to quickly diagnose and
  # remediate issues with Amazon Web Services resources from a single
  # console.
  #
  # To help you diagnose issues, each OpsItem includes contextually relevant
  # information such as the name and ID of the Amazon Web Services resource
  # that generated the OpsItem, alarm or event details, alarm history, and
  # an alarm timeline graph. For the Amazon Web Services resource, OpsCenter
  # aggregates information from Config, CloudTrail logs, and EventBridge, so
  # you don't have to navigate across multiple console pages during your
  # investigation. For more information, see [Amazon Web Services Systems
  # Manager
  # OpsCenter](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter.html)
  # in the *Amazon Web Services Systems Manager User Guide*.
  class OpsItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the Amazon Web Services account that created the OpsItem.
    member created_by : ::String, "CreatedBy"

    # The type of OpsItem. Systems Manager supports the following types of
    # OpsItems:
    #
    # - `/aws/issue` This type of OpsItem is used for default OpsItems
    #   created by OpsCenter.
    # - `/aws/changerequest` This type of OpsItem is used by Change Manager
    #   for reviewing and approving or rejecting change requests.
    # - `/aws/insight` This type of OpsItem is used by OpsCenter for
    #   aggregating and reporting on duplicate OpsItems.
    member ops_item_type : ::String, "OpsItemType"

    # The date and time the OpsItem was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The OpsItem description.
    member description : ::String, "Description"

    # The ARN of the Amazon Web Services account that last updated the
    # OpsItem.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time the OpsItem was last updated.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of an Amazon Simple Notification
    # Service (Amazon SNS) topic where notifications are sent when this
    # OpsItem is edited or changed.
    member notifications : ::Array(AWS::SSM::OpsItemNotification), "Notifications"

    # The importance of this OpsItem in relation to other OpsItems in the
    # system.
    member priority : ::Int32, "Priority"

    # One or more OpsItems that share something in common with the current
    # OpsItem. For example, related OpsItems can include OpsItems with
    # similar error messages, impacted resources, or statuses for the
    # impacted resource.
    member related_ops_items : ::Array(AWS::SSM::RelatedOpsItem), "RelatedOpsItems"

    # The OpsItem status. For more information, see [Editing OpsItem
    # details](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-working-with-OpsItems-editing-details.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member status : (AWS::SSM::OpsItemStatus | ::String), "Status", converter: AWS::SSM::Converters::OpsItemStatus

    # The ID of the OpsItem.
    member ops_item_id : ::String, "OpsItemId"

    # The version of this OpsItem. Each time the OpsItem is edited the
    # version number increments by one.
    member version : ::String, "Version"

    # A short heading that describes the nature of the OpsItem and the
    # impacted resource.
    member title : ::String, "Title"

    # The origin of the OpsItem, such as Amazon EC2 or Systems Manager. The
    # impacted resource is a subset of source.
    member source : ::String, "Source"

    # Operational data is custom data that provides useful reference details
    # about the OpsItem. For example, you can specify log files, error
    # strings, license keys, troubleshooting tips, or other relevant data.
    # You enter operational data as key-value pairs. The key has a maximum
    # length of 128 characters. The value has a maximum size of 20 KB.
    #
    # **Important:**
    #
    # Operational data keys *can't* begin with the following: `amazon`,
    # `aws`, `amzn`, `ssm`, `/amazon`, `/aws`, `/amzn`, `/ssm`.
    #
    # You can choose to make the data searchable by other users in the
    # account or you can restrict search access. Searchable data means that
    # all users with access to the OpsItem Overview page (as provided by the
    # DescribeOpsItems API operation) can view and search on the specified
    # data. Operational data that isn't searchable is only viewable by users
    # who have access to the OpsItem (as provided by the GetOpsItem API
    # operation).
    #
    # Use the `/aws/resources` key in OperationalData to specify a related
    # resource in the request. Use the `/aws/automations` key in
    # OperationalData to associate an Automation runbook with the OpsItem.
    # To view Amazon Web Services CLI example commands that use these keys,
    # see [Creating OpsItems
    # manually](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-manually-create-OpsItems.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member operational_data : ::Hash(::String, AWS::SSM::OpsItemDataValue), "OperationalData"

    # An OpsItem category. Category options include: Availability, Cost,
    # Performance, Recovery, Security.
    member category : ::String, "Category"

    # The severity of the OpsItem. Severity options range from 1 to 4.
    member severity : ::String, "Severity"

    # The time a runbook workflow started. Currently reported only for the
    # OpsItem type `/aws/changerequest`.
    member actual_start_time : ::Time, "ActualStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time a runbook workflow ended. Currently reported only for the
    # OpsItem type `/aws/changerequest`.
    member actual_end_time : ::Time, "ActualEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The time specified in a change request for a runbook workflow to
    # start. Currently supported only for the OpsItem type
    # `/aws/changerequest`.
    member planned_start_time : ::Time, "PlannedStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time specified in a change request for a runbook workflow to end.
    # Currently supported only for the OpsItem type `/aws/changerequest`.
    member planned_end_time : ::Time, "PlannedEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The OpsItem Amazon Resource Name (ARN).
    member ops_item_arn : ::String, "OpsItemArn"

    define_shape_methods
  end

  struct OpsItemAccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have permission to view OpsItems in the specified account.
  # Verify that your account is configured either as a Systems Manager
  # delegated administrator or that you are logged into the Organizations
  # management account.
  class OpsItemAccessDeniedException < ServiceError
    json_error OpsItemAccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct OpsItemAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member ops_item_id : ::String, "OpsItemId"

    define_shape_methods
  end

  # The OpsItem already exists.
  class OpsItemAlreadyExistsException < ServiceError
    json_error OpsItemAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct OpsItemConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified OpsItem is in the process of being deleted.
  class OpsItemConflictException < ServiceError
    json_error OpsItemConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::OpsItemDataType, OpsItemDataType,
    {SearchableString, "SearchableString", ""},
    {String, "String", ""},
  )

  # An object that defines the value of the key and its type in the
  # OperationalData map.
  class OpsItemDataValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value of the OperationalData key.
    member value : ::String, "Value"

    # The type of key-value pair. Valid types include `SearchableString` and
    # `String`.
    member type_ : (AWS::SSM::OpsItemDataType | ::String), "Type", converter: AWS::SSM::Converters::OpsItemDataType

    define_shape_methods
  end

  # Describes a filter for a specific list of OpsItem events. You can filter
  # event information by using tags. You specify tags by using a key-value
  # pair mapping.
  class OpsItemEventFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter key. Currently, the only supported value is
    # `OpsItemId`.
    member key : (AWS::SSM::OpsItemEventFilterKey | ::String), "Key", converter: AWS::SSM::Converters::OpsItemEventFilterKey, required: true

    # **Required.**
    # The values for the filter, consisting of one or more OpsItem IDs.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The operator used by the filter call. Currently, the only supported
    # value is `Equal`.
    member operator : (AWS::SSM::OpsItemEventFilterOperator | ::String), "Operator", converter: AWS::SSM::Converters::OpsItemEventFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::OpsItemEventFilterKey, OpsItemEventFilterKey,
    {OpsitemId, "OpsItemId", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::OpsItemEventFilterOperator, OpsItemEventFilterOperator,
    {Equal, "Equal", ""},
  )

  # Summary information about an OpsItem event or that associated an OpsItem
  # with a related item.
  class OpsItemEventSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the OpsItem.
    member ops_item_id : ::String, "OpsItemId"

    # The ID of the OpsItem event.
    member event_id : ::String, "EventId"

    # The source of the OpsItem event.
    member source : ::String, "Source"

    # The type of information provided as a detail.
    member detail_type : ::String, "DetailType"

    # Specific information about the OpsItem event.
    member detail : ::String, "Detail"

    # Information about the user or resource that created the OpsItem event.
    member created_by : AWS::SSM::OpsItemIdentity, "CreatedBy"

    # The date and time the OpsItem event was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes an OpsItem filter.
  class OpsItemFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member key : (AWS::SSM::OpsItemFilterKey | ::String), "Key", converter: AWS::SSM::Converters::OpsItemFilterKey, required: true

    # **Required.**
    # The filter value.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The operator used by the filter call.
    member operator : (AWS::SSM::OpsItemFilterOperator | ::String), "Operator", converter: AWS::SSM::Converters::OpsItemFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::OpsItemFilterKey, OpsItemFilterKey,
    {Status, "Status", ""},
    {CreatedBy, "CreatedBy", ""},
    {Source, "Source", ""},
    {Priority, "Priority", ""},
    {Title, "Title", ""},
    {OpsitemId, "OpsItemId", ""},
    {CreatedTime, "CreatedTime", ""},
    {LastModifiedTime, "LastModifiedTime", ""},
    {ActualStartTime, "ActualStartTime", ""},
    {ActualEndTime, "ActualEndTime", ""},
    {PlannedStartTime, "PlannedStartTime", ""},
    {PlannedEndTime, "PlannedEndTime", ""},
    {OperationalData, "OperationalData", ""},
    {OperationalDataKey, "OperationalDataKey", ""},
    {OperationalDataValue, "OperationalDataValue", ""},
    {ResourceId, "ResourceId", ""},
    {AutomationId, "AutomationId", ""},
    {Category, "Category", ""},
    {Severity, "Severity", ""},
    {OpsitemType, "OpsItemType", ""},
    {AccessRequestRequesterArn, "AccessRequestByRequesterArn", ""},
    {AccessRequestRequesterId, "AccessRequestByRequesterId", ""},
    {AccessRequestApproverArn, "AccessRequestByApproverArn", ""},
    {AccessRequestApproverId, "AccessRequestByApproverId", ""},
    {AccessRequestSourceAccountId, "AccessRequestBySourceAccountId", ""},
    {AccessRequestSourceOpsItemId, "AccessRequestBySourceOpsItemId", ""},
    {AccessRequestSourceRegion, "AccessRequestBySourceRegion", ""},
    {AccessRequestIsReplica, "AccessRequestByIsReplica", ""},
    {AccessRequestTargetResourceId, "AccessRequestByTargetResourceId", ""},
    {ChangeRequestRequesterArn, "ChangeRequestByRequesterArn", ""},
    {ChangeRequestRequesterName, "ChangeRequestByRequesterName", ""},
    {ChangeRequestApproverArn, "ChangeRequestByApproverArn", ""},
    {ChangeRequestApproverName, "ChangeRequestByApproverName", ""},
    {ChangeRequestTemplate, "ChangeRequestByTemplate", ""},
    {ChangeRequestTargetsResourceGroup, "ChangeRequestByTargetsResourceGroup", ""},
    {InsightType, "InsightByType", ""},
    {AccountId, "AccountId", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::OpsItemFilterOperator, OpsItemFilterOperator,
    {Equal, "Equal", ""},
    {Contains, "Contains", ""},
    {GreaterThan, "GreaterThan", ""},
    {LessThan, "LessThan", ""},
  )

  # Information about the user or resource that created an OpsItem event.
  class OpsItemIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the IAM entity that created the
    # OpsItem event.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  struct OpsItemInvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member parameter_names : ::Array(::String), "ParameterNames"

    member message : ::String, "Message"

    define_shape_methods
  end

  # A specified parameter argument isn't valid. Verify the available
  # arguments and try again.
  class OpsItemInvalidParameterException < ServiceError
    json_error OpsItemInvalidParameterExceptionPayload, message: message, message_key: "Message"
  end

  struct OpsItemLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_types : ::Array(::String), "ResourceTypes"

    member limit : ::Int32, "Limit"

    member limit_type : ::String, "LimitType"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request caused OpsItems to exceed one or more quotas.
  class OpsItemLimitExceededException < ServiceError
    json_error OpsItemLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct OpsItemNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified OpsItem ID doesn't exist. Verify the ID and try again.
  class OpsItemNotFoundException < ServiceError
    json_error OpsItemNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # A notification about the OpsItem.
  class OpsItemNotification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of an Amazon Simple Notification
    # Service (Amazon SNS) topic where notifications are sent when this
    # OpsItem is edited or changed.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  struct OpsItemRelatedItemAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member resource_uri : ::String, "ResourceUri"

    member ops_item_id : ::String, "OpsItemId"

    define_shape_methods
  end

  # The Amazon Resource Name (ARN) is already associated with the OpsItem.
  class OpsItemRelatedItemAlreadyExistsException < ServiceError
    json_error OpsItemRelatedItemAlreadyExistsExceptionPayload, message: message, message_key: "Message"
  end

  struct OpsItemRelatedItemAssociationNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The association wasn't found using the parameters you specified in the
  # call. Verify the information and try again.
  class OpsItemRelatedItemAssociationNotFoundException < ServiceError
    json_error OpsItemRelatedItemAssociationNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Summary information about related-item resources for an OpsItem.
  class OpsItemRelatedItemSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OpsItem ID.
    member ops_item_id : ::String, "OpsItemId"

    # The association ID.
    member association_id : ::String, "AssociationId"

    # The resource type.
    member resource_type : ::String, "ResourceType"

    # The association type.
    member association_type : ::String, "AssociationType"

    # The Amazon Resource Name (ARN) of the related-item resource.
    member resource_uri : ::String, "ResourceUri"

    member created_by : AWS::SSM::OpsItemIdentity, "CreatedBy"

    # The time the related-item association was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    member last_modified_by : AWS::SSM::OpsItemIdentity, "LastModifiedBy"

    # The time the related-item association was last updated.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes a filter for a specific list of related-item resources.
  class OpsItemRelatedItemsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter key. Supported values include `ResourceUri`,
    # `ResourceType`, or `AssociationId`.
    member key : (AWS::SSM::OpsItemRelatedItemsFilterKey | ::String), "Key", converter: AWS::SSM::Converters::OpsItemRelatedItemsFilterKey, required: true

    # **Required.**
    # The values for the filter.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The operator used by the filter call. The only supported operator is
    # `EQUAL`.
    member operator : (AWS::SSM::OpsItemRelatedItemsFilterOperator | ::String), "Operator", converter: AWS::SSM::Converters::OpsItemRelatedItemsFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::OpsItemRelatedItemsFilterKey, OpsItemRelatedItemsFilterKey,
    {ResourceType, "ResourceType", ""},
    {AssociationId, "AssociationId", ""},
    {ResourceUri, "ResourceUri", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::OpsItemRelatedItemsFilterOperator, OpsItemRelatedItemsFilterOperator,
    {Equal, "Equal", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::OpsItemStatus, OpsItemStatus,
    {Open, "Open", ""},
    {InProgress, "InProgress", ""},
    {Resolved, "Resolved", ""},
    {Pending, "Pending", ""},
    {TimedOut, "TimedOut", ""},
    {Cancelling, "Cancelling", ""},
    {Cancelled, "Cancelled", ""},
    {Failed, "Failed", ""},
    {CompletedWithSuccess, "CompletedWithSuccess", ""},
    {CompletedWithFailure, "CompletedWithFailure", ""},
    {Scheduled, "Scheduled", ""},
    {RunbookInProgress, "RunbookInProgress", ""},
    {PendingChangeCalendarOverride, "PendingChangeCalendarOverride", ""},
    {ChangeCalendarOverrideApproved, "ChangeCalendarOverrideApproved", ""},
    {ChangeCalendarOverrideRejected, "ChangeCalendarOverrideRejected", ""},
    {PendingApproval, "PendingApproval", ""},
    {Approved, "Approved", ""},
    {Revoked, "Revoked", ""},
    {Rejected, "Rejected", ""},
    {Closed, "Closed", ""},
  )

  # A count of OpsItems.
  class OpsItemSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the IAM entity that created the
    # OpsItem.
    member created_by : ::String, "CreatedBy"

    # The date and time the OpsItem was created.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the IAM entity that created the
    # OpsItem.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time the OpsItem was last updated.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The importance of this OpsItem in relation to other OpsItems in the
    # system.
    member priority : ::Int32, "Priority"

    # The impacted Amazon Web Services resource.
    member source : ::String, "Source"

    # The OpsItem status.
    member status : (AWS::SSM::OpsItemStatus | ::String), "Status", converter: AWS::SSM::Converters::OpsItemStatus

    # The ID of the OpsItem.
    member ops_item_id : ::String, "OpsItemId"

    # A short heading that describes the nature of the OpsItem and the
    # impacted resource.
    member title : ::String, "Title"

    # Operational data is custom data that provides useful reference details
    # about the OpsItem.
    member operational_data : ::Hash(::String, AWS::SSM::OpsItemDataValue), "OperationalData"

    # A list of OpsItems by category.
    member category : ::String, "Category"

    # A list of OpsItems by severity.
    member severity : ::String, "Severity"

    # The type of OpsItem. Systems Manager supports the following types of
    # OpsItems:
    #
    # - `/aws/issue` This type of OpsItem is used for default OpsItems
    #   created by OpsCenter.
    # - `/aws/changerequest` This type of OpsItem is used by Change Manager
    #   for reviewing and approving or rejecting change requests.
    # - `/aws/insight` This type of OpsItem is used by OpsCenter for
    #   aggregating and reporting on duplicate OpsItems.
    member ops_item_type : ::String, "OpsItemType"

    # The time a runbook workflow started. Currently reported only for the
    # OpsItem type `/aws/changerequest`.
    member actual_start_time : ::Time, "ActualStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time a runbook workflow ended. Currently reported only for the
    # OpsItem type `/aws/changerequest`.
    member actual_end_time : ::Time, "ActualEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The time specified in a change request for a runbook workflow to
    # start. Currently supported only for the OpsItem type
    # `/aws/changerequest`.
    member planned_start_time : ::Time, "PlannedStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time specified in a change request for a runbook workflow to end.
    # Currently supported only for the OpsItem type `/aws/changerequest`.
    member planned_end_time : ::Time, "PlannedEndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Operational metadata for an application in Application Manager.
  class OpsMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Application Manager application.
    member resource_id : ::String, "ResourceId"

    # The Amazon Resource Name (ARN) of the OpsMetadata Object or blob.
    member ops_metadata_arn : ::String, "OpsMetadataArn"

    # The date the OpsMetadata object was last updated.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The user name who last updated the OpsMetadata object.
    member last_modified_user : ::String, "LastModifiedUser"

    # The date the OpsMetadata objects was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct OpsMetadataAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An OpsMetadata object already exists for the selected resource.
  class OpsMetadataAlreadyExistsException < ServiceError
    json_error OpsMetadataAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  # A filter to limit the number of OpsMetadata objects displayed.
  class OpsMetadataFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A filter key.
    member key : ::String, "Key", required: true

    # **Required.**
    # A filter value.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  struct OpsMetadataInvalidArgumentExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # One of the arguments passed is invalid.
  class OpsMetadataInvalidArgumentException < ServiceError
    json_error OpsMetadataInvalidArgumentExceptionPayload, message: message, message_key: "message"
  end

  struct OpsMetadataKeyLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The OpsMetadata object exceeds the maximum number of OpsMetadata keys
  # that you can assign to an application in Application Manager.
  class OpsMetadataKeyLimitExceededException < ServiceError
    json_error OpsMetadataKeyLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct OpsMetadataLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your account reached the maximum number of OpsMetadata objects allowed
  # by Application Manager. The maximum is 200 OpsMetadata objects. Delete
  # one or more OpsMetadata object and try again.
  class OpsMetadataLimitExceededException < ServiceError
    json_error OpsMetadataLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct OpsMetadataNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The OpsMetadata object doesn't exist.
  class OpsMetadataNotFoundException < ServiceError
    json_error OpsMetadataNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct OpsMetadataTooManyUpdatesExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The system is processing too many concurrent updates. Wait a few moments
  # and try again.
  class OpsMetadataTooManyUpdatesException < ServiceError
    json_error OpsMetadataTooManyUpdatesExceptionPayload, message: message, message_key: "message"
  end

  # The OpsItem data type to return.
  class OpsResultAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the data type. Valid value: `AWS:OpsItem`,
    # `AWS:EC2InstanceInformation`, `AWS:OpsItemTrendline`, or
    # `AWS:ComplianceSummary`.
    member type_name : ::String, "TypeName", required: true

    define_shape_methods
  end

  # Information about the source where the association execution details are
  # stored.
  class OutputSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the output source, for example the URL of an S3 bucket.
    member output_source_id : ::String, "OutputSourceId"

    # The type of source where the association execution details are stored,
    # for example, Amazon S3.
    member output_source_type : ::String, "OutputSourceType"

    define_shape_methods
  end

  # An Amazon Web Services Systems Manager parameter in Parameter Store.
  class Parameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter.
    member name : ::String, "Name"

    # The type of parameter. Valid values include the following: `String`,
    # `StringList`, and `SecureString`.
    #
    # **Note:**
    #
    # If type is `StringList`, the system returns a comma-separated string
    # with no spaces between commas in the `Value` field.
    member type_ : (AWS::SSM::ParameterType | ::String), "Type", converter: AWS::SSM::Converters::ParameterType

    # The parameter value.
    #
    # **Note:**
    #
    # If type is `StringList`, the system returns a comma-separated string
    # with no spaces between commas in the `Value` field.
    member value : ::String, "Value"

    # The parameter version.
    member version : ::Int64, "Version", default: 0_i64

    # Either the version number or the label used to retrieve the parameter
    # value. Specify selectors by using one of the following formats:
    #
    # parameter_name:version
    #
    # parameter_name:label
    member selector : ::String, "Selector"

    # Applies to parameters that reference information in other Amazon Web
    # Services services. `SourceResult` is the raw result or response from
    # the source.
    member source_result : ::String, "SourceResult"

    # Date the parameter was last changed or updated and the parameter
    # version was created.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the parameter.
    member arn : ::String, "ARN"

    # The data type of the parameter, such as `text`, `aws:ec2:image`, or
    # `json`. The default is `text`. For the list of data types, see the
    # `DataType` parameter of `PutParameter`.
    member data_type : ::String, "DataType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", version="
      @version.inspect(io)
      io << ", selector="
      @selector.inspect(io)
      io << ", source_result="
      @source_result.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", data_type="
      @data_type.inspect(io)
      io << ">"
    end
  end

  struct ParameterAlreadyExistsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The parameter already exists. You can't create duplicate parameters.
  class ParameterAlreadyExists < ServiceError
    json_error ParameterAlreadyExistsPayload, message: message, message_key: "message"
  end

  # Information about parameter usage.
  class ParameterHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the parameter.
    member name : ::String, "Name"

    # The type of parameter used.
    member type_ : (AWS::SSM::ParameterType | ::String), "Type", converter: AWS::SSM::Converters::ParameterType

    # The alias of the Key Management Service (KMS) key used to encrypt the
    # parameter. Applies to `SecureString` parameters only
    member key_id : ::String, "KeyId"

    # Date the parameter was last changed or updated.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # Amazon Resource Name (ARN) of the Amazon Web Services user who last
    # changed the parameter.
    member last_modified_user : ::String, "LastModifiedUser"

    # Information about the parameter.
    member description : ::String, "Description"

    # The parameter value.
    member value : ::String, "Value"

    # Parameter names can include the following letters and symbols.
    #
    # a-zA-Z0-9_.-
    member allowed_pattern : ::String, "AllowedPattern"

    # The parameter version.
    member version : ::Int64, "Version", default: 0_i64

    # Labels assigned to the parameter version.
    member labels : ::Array(::String), "Labels"

    # The parameter tier.
    member tier : (AWS::SSM::ParameterTier | ::String), "Tier", converter: AWS::SSM::Converters::ParameterTier

    # Information about the policies assigned to a parameter.
    #
    # [Assigning parameter
    # policies](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-policies.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member policies : ::Array(AWS::SSM::ParameterInlinePolicy), "Policies"

    # The data type of the parameter, such as `text`, `aws:ec2:image`, or
    # `json`. The default is `text`. For the list of data types, see the
    # `DataType` parameter of `PutParameter`.
    member data_type : ::String, "DataType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", key_id="
      @key_id.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", last_modified_user="
      @last_modified_user.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", allowed_pattern="
      @allowed_pattern.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", labels="
      @labels.inspect(io)
      io << ", tier="
      @tier.inspect(io)
      io << ", policies="
      @policies.inspect(io)
      io << ", data_type="
      @data_type.inspect(io)
      io << ">"
    end
  end

  # One or more policies assigned to a parameter.
  class ParameterInlinePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON text of the policy.
    member policy_text : ::String, "PolicyText"

    # The type of policy. Parameter Store, a tool in Amazon Web Services
    # Systems Manager, supports the following policy types: Expiration,
    # ExpirationNotification, and NoChangeNotification.
    member policy_type : ::String, "PolicyType"

    # The status of the policy. Policies report the following statuses:
    # Pending (the policy hasn't been enforced or applied yet), Finished
    # (the policy was applied), Failed (the policy wasn't applied), or
    # InProgress (the policy is being applied now).
    member policy_status : ::String, "PolicyStatus"

    define_shape_methods
  end

  struct ParameterLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have exceeded the number of parameters for this Amazon Web Services
  # account. Delete one or more parameters and try again.
  class ParameterLimitExceeded < ServiceError
    json_error ParameterLimitExceededPayload, message: message, message_key: "message"
  end

  struct ParameterMaxVersionLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Parameter Store retains the 100 most recently created versions of a
  # parameter. After this number of versions has been created, Parameter
  # Store deletes the oldest version when a new one is created. However, if
  # the oldest version has a *label* attached to it, Parameter Store won't
  # delete the version and instead presents this error message:
  #
  # `An error occurred (ParameterMaxVersionLimitExceeded) when calling the
  # PutParameter operation: You attempted to create a new version of
  # parameter-name by calling the PutParameter API with the overwrite flag.
  # Version version-number, the oldest version, can't be deleted because it
  # has a label associated with it. Move the label to another version of the
  # parameter, and try again.`
  #
  # This safeguard is to prevent parameter versions with mission critical
  # labels assigned to them from being deleted. To continue creating new
  # parameters, first move the label from the oldest version of the
  # parameter to a newer one for use in your operations. For information
  # about moving parameter labels, see [Move a parameter label
  # (console)](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-paramstore-labels.html#sysman-paramstore-labels-console-move)
  # or [Move a parameter label
  # (CLI)](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-paramstore-labels.html#sysman-paramstore-labels-cli-move)
  # in the *Amazon Web Services Systems Manager User Guide*.
  class ParameterMaxVersionLimitExceeded < ServiceError
    json_error ParameterMaxVersionLimitExceededPayload, message: message, message_key: "message"
  end

  # Metadata includes information like the Amazon Resource Name (ARN) of the
  # last user to update the parameter and the date and time the parameter
  # was last used.
  class ParameterMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter name.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the parameter.
    member arn : ::String, "ARN"

    # The type of parameter. Valid parameter types include the following:
    # `String`, `StringList`, and `SecureString`.
    member type_ : (AWS::SSM::ParameterType | ::String), "Type", converter: AWS::SSM::Converters::ParameterType

    # The alias of the Key Management Service (KMS) key used to encrypt the
    # parameter. Applies to `SecureString` parameters only.
    member key_id : ::String, "KeyId"

    # Date the parameter was last changed or updated.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # Amazon Resource Name (ARN) of the Amazon Web Services user who last
    # changed the parameter.
    member last_modified_user : ::String, "LastModifiedUser"

    # Description of the parameter actions.
    member description : ::String, "Description"

    # A parameter name can include only the following letters and symbols.
    #
    # a-zA-Z0-9_.-
    member allowed_pattern : ::String, "AllowedPattern"

    # The parameter version.
    member version : ::Int64, "Version", default: 0_i64

    # The parameter tier.
    member tier : (AWS::SSM::ParameterTier | ::String), "Tier", converter: AWS::SSM::Converters::ParameterTier

    # A list of policies associated with a parameter.
    member policies : ::Array(AWS::SSM::ParameterInlinePolicy), "Policies"

    # The data type of the parameter, such as `text`, `aws:ec2:image`, or
    # `json`. The default is `text`. For the list of data types, see the
    # `DataType` parameter of `PutParameter`.
    member data_type : ::String, "DataType"

    define_shape_methods
  end

  struct ParameterNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The parameter couldn't be found. Verify the name and try again.
  #
  # **Note:**
  #
  # For the `DeleteParameter` and `GetParameter` actions, if the specified
  # parameter doesn't exist, the `ParameterNotFound` exception is *not*
  # recorded in CloudTrail event logs.
  class ParameterNotFound < ServiceError
    json_error ParameterNotFoundPayload, message: message, message_key: "message"
  end

  struct ParameterPatternMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parameter name isn't valid.
    member message : ::String, "message"

    define_shape_methods
  end

  # The parameter name isn't valid.
  class ParameterPatternMismatchException < ServiceError
    json_error ParameterPatternMismatchExceptionPayload, message: message, message_key: "message"
  end

  # One or more filters. Use a filter to return a more specific list of
  # results.
  class ParameterStringFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    #
    # The `ParameterStringFilter` object is used by the DescribeParameters
    # and GetParametersByPath API operations. However, not all of the
    # pattern values listed for `Key` can be used with both operations.
    #
    # For `DescribeParameters`, all of the listed patterns are valid except
    # `Label`.
    #
    # For `GetParametersByPath`, the following patterns listed for `Key`
    # aren't valid: `tag`, `DataType`, `Name`, `Path`, and `Tier`.
    #
    # For examples of Amazon Web Services CLI commands demonstrating valid
    # parameter filter constructions, see [Searching for Systems Manager
    # parameters](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-search.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member key : ::String, "Key", required: true

    # For all filters used with DescribeParameters, valid options include
    # `Equals` and `BeginsWith`. The `Name` filter additionally supports the
    # `Contains` option. (Exception: For filters using the key `Path`, valid
    # options include `Recursive` and `OneLevel`.)
    #
    # For filters used with GetParametersByPath, valid options include
    # `Equals` and `BeginsWith`. (Exception: For filters using `Label` as
    # the Key name, the only valid option is `Equals`.)
    member option : ::String, "Option"

    # The value you want to search for.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ParameterTier, ParameterTier,
    {Standard, "Standard", ""},
    {Advanced, "Advanced", ""},
    {IntelligentTiering, "Intelligent-Tiering", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::ParameterType, ParameterType,
    {String, "String", ""},
    {StringList, "StringList", ""},
    {SecureString, "SecureString", ""},
  )

  struct ParameterVersionLabelLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A parameter version can have a maximum of ten labels.
  class ParameterVersionLabelLimitExceeded < ServiceError
    json_error ParameterVersionLabelLimitExceededPayload, message: message, message_key: "message"
  end

  struct ParameterVersionNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter version wasn't found. Verify the parameter name
  # and version, and try again.
  class ParameterVersionNotFound < ServiceError
    json_error ParameterVersionNotFoundPayload, message: message, message_key: "message"
  end

  # This data type is deprecated. Instead, use ParameterStringFilter.
  class ParametersFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member key : (AWS::SSM::ParametersFilterKey | ::String), "Key", converter: AWS::SSM::Converters::ParametersFilterKey, required: true

    # **Required.**
    # The filter values.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ParametersFilterKey, ParametersFilterKey,
    {Name, "Name", ""},
    {Type, "Type", ""},
    {KeyId, "KeyId", ""},
  )

  # A detailed status of the parent step.
  class ParentStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of a step execution.
    member step_execution_id : ::String, "StepExecutionId"

    # The name of the step.
    member step_name : ::String, "StepName"

    # The name of the automation action.
    member action : ::String, "Action"

    # The current repetition of the loop represented by an integer.
    member iteration : ::Int32, "Iteration"

    # The current value of the specified iterator in the loop.
    member iterator_value : ::String, "IteratorValue"

    define_shape_methods
  end

  # Represents metadata about a patch.
  class Patch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the patch. Applies to Windows patches only.
    #
    # **Note:**
    #
    # This ID isn't the same as the Microsoft Knowledge Base ID.
    member id : ::String, "Id"

    # The date the patch was released.
    member release_date : ::Time, "ReleaseDate", converter: AWS::JSON::EpochSecondsConverter

    # The title of the patch.
    member title : ::String, "Title"

    # The description of the patch.
    member description : ::String, "Description"

    # The URL where more information can be obtained about the patch.
    member content_url : ::String, "ContentUrl"

    # The name of the vendor providing the patch.
    member vendor : ::String, "Vendor"

    # The product family the patch is applicable for. For example, `Windows`
    # or `Amazon Linux 2`.
    member product_family : ::String, "ProductFamily"

    # The specific product the patch is applicable for. For example,
    # `WindowsServer2016` or `AmazonLinux2018.03`.
    member product : ::String, "Product"

    # The classification of the patch. For example, `SecurityUpdates`,
    # `Updates`, or `CriticalUpdates`.
    member classification : ::String, "Classification"

    # The severity of the patch, such as `Critical`, `Important`, or
    # `Moderate`. Applies to Windows patches only.
    member msrc_severity : ::String, "MsrcSeverity"

    # The Microsoft Knowledge Base ID of the patch. Applies to Windows
    # patches only.
    member kb_number : ::String, "KbNumber"

    # The ID of the Microsoft Security Response Center (MSRC) bulletin the
    # patch is related to. For example, `MS14-045`. Applies to Windows
    # patches only.
    member msrc_number : ::String, "MsrcNumber"

    # The language of the patch if it's language-specific.
    member language : ::String, "Language"

    # The Advisory ID of the patch. For example, `RHSA-2020:3779`. Applies
    # to Linux-based managed nodes only.
    member advisory_ids : ::Array(::String), "AdvisoryIds"

    # The Bugzilla ID of the patch. For example, `1600646`. Applies to
    # Linux-based managed nodes only.
    member bugzilla_ids : ::Array(::String), "BugzillaIds"

    # The Common Vulnerabilities and Exposures (CVE) ID of the patch. For
    # example, `CVE-2011-3192`. Applies to Linux-based managed nodes only.
    member cve_ids : ::Array(::String), "CVEIds"

    # The name of the patch. Applies to Linux-based managed nodes only.
    member name : ::String, "Name"

    # The epoch of the patch. For example in
    # `pkg-example-EE-20180914-2.2.amzn1.noarch`, the epoch value is
    # `20180914-2`. Applies to Linux-based managed nodes only.
    member epoch : ::Int32, "Epoch", default: 0

    # The version number of the patch. For example, in
    # `example-pkg-1.710.10-2.7.abcd.x86_64`, the version number is
    # indicated by `-1`. Applies to Linux-based managed nodes only.
    member version : ::String, "Version"

    # The particular release of a patch. For example, in
    # `pkg-example-EE-20180914-2.2.amzn1.noarch`, the release is `2.amaz1`.
    # Applies to Linux-based managed nodes only.
    member release : ::String, "Release"

    # The architecture of the patch. For example, in
    # `example-pkg-0.710.10-2.7.abcd.x86_64`, the architecture is indicated
    # by `x86_64`. Applies to Linux-based managed nodes only.
    member arch : ::String, "Arch"

    # The severity level of the patch. For example, `CRITICAL` or
    # `MODERATE`.
    member severity : ::String, "Severity"

    # The source patch repository for the operating system and version, such
    # as `trusty-security` for Ubuntu Server 14.04 LTE and `focal-security`
    # for Ubuntu Server 20.04 LTE. Applies to Linux-based managed nodes
    # only.
    member repository : ::String, "Repository"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::PatchAction, PatchAction,
    {AllowAsDependency, "ALLOW_AS_DEPENDENCY", ""},
    {Block, "BLOCK", ""},
  )

  # Defines the basic information about a patch baseline.
  class PatchBaselineIdentity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the patch baseline.
    member baseline_id : ::String, "BaselineId"

    # The name of the patch baseline.
    member baseline_name : ::String, "BaselineName"

    # Defines the operating system the patch baseline applies to. The
    # default value is `WINDOWS`.
    member operating_system : (AWS::SSM::OperatingSystem | ::String), "OperatingSystem", converter: AWS::SSM::Converters::OperatingSystem

    # The description of the patch baseline.
    member baseline_description : ::String, "BaselineDescription"

    # Indicates whether this is the default baseline. Amazon Web Services
    # Systems Manager supports creating multiple default patch baselines.
    # For example, you can create a default patch baseline for each
    # operating system.
    member default_baseline : ::Bool, "DefaultBaseline", default: false

    define_shape_methods
  end

  # Information about the state of a patch on a particular managed node as
  # it relates to the patch baseline used to patch the node.
  class PatchComplianceData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the patch.
    member title : ::String, "Title", required: true

    # **Required.**
    # The operating system-specific ID of the patch.
    member kb_id : ::String, "KBId", required: true

    # **Required.**
    # The classification of the patch, such as `SecurityUpdates`, `Updates`,
    # and `CriticalUpdates`.
    member classification : ::String, "Classification", required: true

    # **Required.**
    # The severity of the patch such as `Critical`, `Important`, and
    # `Moderate`.
    member severity : ::String, "Severity", required: true

    # **Required.**
    # The state of the patch on the managed node, such as INSTALLED or
    # FAILED.
    #
    # For descriptions of each patch state, see [About patch
    # compliance](https://docs.aws.amazon.com/systems-manager/latest/userguide/compliance-about.html#compliance-monitor-patch)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member state : (AWS::SSM::PatchComplianceDataState | ::String), "State", converter: AWS::SSM::Converters::PatchComplianceDataState, required: true

    # **Required.**
    # The date/time the patch was installed on the managed node. Not all
    # operating systems provide this level of information.
    member installed_time : ::Time, "InstalledTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The IDs of one or more Common Vulnerabilities and Exposure (CVE)
    # issues that are resolved by the patch.
    #
    # **Note:**
    #
    # Currently, CVE ID values are reported only for patches with a status
    # of `Missing` or `Failed`.
    member cve_ids : ::String, "CVEIds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::PatchComplianceDataState, PatchComplianceDataState,
    {Installed, "INSTALLED", ""},
    {InstalledOther, "INSTALLED_OTHER", ""},
    {InstalledPendingReboot, "INSTALLED_PENDING_REBOOT", ""},
    {InstalledRejected, "INSTALLED_REJECTED", ""},
    {Missing, "MISSING", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
    {Failed, "FAILED", ""},
    {AvailableSecurityUpdate, "AVAILABLE_SECURITY_UPDATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::PatchComplianceLevel, PatchComplianceLevel,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {Informational, "INFORMATIONAL", ""},
    {Unspecified, "UNSPECIFIED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::PatchComplianceStatus, PatchComplianceStatus,
    {Compliant, "COMPLIANT", ""},
    {NonCompliant, "NON_COMPLIANT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::PatchDeploymentStatus, PatchDeploymentStatus,
    {Approved, "APPROVED", ""},
    {PendingApproval, "PENDING_APPROVAL", ""},
    {ExplicitApproved, "EXPLICIT_APPROVED", ""},
    {ExplicitRejected, "EXPLICIT_REJECTED", ""},
  )

  # Defines which patches should be included in a patch baseline.
  #
  # A patch filter consists of a key and a set of values. The filter key is
  # a patch property. For example, the available filter keys for `WINDOWS`
  # are `PATCH_SET`, `PRODUCT`, `PRODUCT_FAMILY`, `CLASSIFICATION`, and
  # `MSRC_SEVERITY`.
  #
  # The filter values define a matching criterion for the patch property
  # indicated by the key. For example, if the filter key is `PRODUCT` and
  # the filter values are `["Office 2013", "Office 2016"]`, then the filter
  # accepts all patches where product name is either "Office 2013" or
  # "Office 2016". The filter values can be exact values for the patch
  # property given as a key, or a wildcard (*), which matches all values.
  #
  # You can view lists of valid values for the patch properties by running
  # the `DescribePatchProperties` command. For information about which patch
  # properties can be used with each major operating system, see
  # DescribePatchProperties.
  class PatchFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key for the filter.
    #
    # Run the DescribePatchProperties command to view lists of valid keys
    # for each operating system type.
    member key : (AWS::SSM::PatchFilterKey | ::String), "Key", converter: AWS::SSM::Converters::PatchFilterKey, required: true

    # **Required.**
    # The value for the filter key.
    #
    # Run the DescribePatchProperties command to view lists of valid values
    # for each key based on operating system type.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # A set of patch filters, typically used for approval rules.
  class PatchFilterGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The set of patch filters that make up the group.
    member patch_filters : ::Array(AWS::SSM::PatchFilter), "PatchFilters", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::PatchFilterKey, PatchFilterKey,
    {Arch, "ARCH", ""},
    {AdvisoryId, "ADVISORY_ID", ""},
    {BugzillaId, "BUGZILLA_ID", ""},
    {PatchSet, "PATCH_SET", ""},
    {Product, "PRODUCT", ""},
    {ProductFamily, "PRODUCT_FAMILY", ""},
    {Classification, "CLASSIFICATION", ""},
    {CveId, "CVE_ID", ""},
    {Epoch, "EPOCH", ""},
    {MsrcSeverity, "MSRC_SEVERITY", ""},
    {Name, "NAME", ""},
    {PatchId, "PATCH_ID", ""},
    {Section, "SECTION", ""},
    {Priority, "PRIORITY", ""},
    {Repository, "REPOSITORY", ""},
    {Release, "RELEASE", ""},
    {Severity, "SEVERITY", ""},
    {Security, "SECURITY", ""},
    {Version, "VERSION", ""},
  )

  # The mapping between a patch group and the patch baseline the patch group
  # is registered with.
  class PatchGroupPatchBaselineMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the patch group registered with the patch baseline.
    member patch_group : ::String, "PatchGroup"

    # The patch baseline the patch group is registered with.
    member baseline_identity : AWS::SSM::PatchBaselineIdentity, "BaselineIdentity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::PatchOperationType, PatchOperationType,
    {Scan, "Scan", ""},
    {Install, "Install", ""},
  )

  # Defines a filter used in Patch Manager APIs. Supported filter keys
  # depend on the API operation that includes the filter. Patch Manager API
  # operations that use `PatchOrchestratorFilter` include the following:
  #
  # - DescribeAvailablePatches
  # - DescribeInstancePatches
  # - DescribePatchBaselines
  # - DescribePatchGroups
  class PatchOrchestratorFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key for the filter.
    member key : ::String, "Key"

    # The value for the filter.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::PatchProperty, PatchProperty,
    {Product, "PRODUCT", ""},
    {PatchProductFamily, "PRODUCT_FAMILY", ""},
    {PatchClassification, "CLASSIFICATION", ""},
    {PatchMsrcSeverity, "MSRC_SEVERITY", ""},
    {PatchPriority, "PRIORITY", ""},
    {PatchSeverity, "SEVERITY", ""},
  )

  # Defines an approval rule for a patch baseline.
  class PatchRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The patch filter group that defines the criteria for the rule.
    member patch_filter_group : AWS::SSM::PatchFilterGroup, "PatchFilterGroup", required: true

    # A compliance severity level for all approved patches in a patch
    # baseline.
    member compliance_level : (AWS::SSM::PatchComplianceLevel | ::String), "ComplianceLevel", converter: AWS::SSM::Converters::PatchComplianceLevel

    # The number of days after the release date of each patch matched by the
    # rule that the patch is marked as approved in the patch baseline. For
    # example, a value of `7` means that patches are approved seven days
    # after they are released.
    #
    # Patch Manager evaluates patch release dates using Coordinated
    # Universal Time (UTC). If a patch is released at `2025-11-09T18:00:00Z`
    # and `ApproveAfterDays` is set to `7`, the patch will be approved after
    # `2025-11-16T18:00:00Z`.
    #
    # This parameter is marked as `Required: No`, but your request must
    # include a value for either `ApproveAfterDays` or `ApproveUntilDate`.
    #
    # Not supported for Debian Server or Ubuntu Server.
    #
    # **Important:**
    #
    # Use caution when setting this value for Windows Server patch
    # baselines. Because patch updates that are replaced by later updates
    # are removed, setting too broad a value for this parameter can result
    # in crucial patches not being installed. For more information, see the
    # **Windows Server** tab in the topic [How security patches are
    # selected](https://docs.aws.amazon.com/systems-manager/latest/userguide/patch-manager-selecting-patches.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member approve_after_days : ::Int32, "ApproveAfterDays"

    # The cutoff date for auto approval of released patches. Any patches
    # released on or before this date are installed automatically.
    #
    # Enter dates in the format `YYYY-MM-DD`. For example, `2025-11-16`.
    #
    # Patch Manager evaluates patch release dates using Coordinated
    # Universal Time (UTC). If you enter the date `2025-11-16`, patches
    # released between `2025-11-16T00:00:00Z` and `2025-11-16T23:59:59Z`
    # will be included in the approval.
    #
    # This parameter is marked as `Required: No`, but your request must
    # include a value for either `ApproveUntilDate` or `ApproveAfterDays`.
    #
    # Not supported for Debian Server or Ubuntu Server.
    #
    # **Important:**
    #
    # Use caution when setting this value for Windows Server patch
    # baselines. Because patch updates that are replaced by later updates
    # are removed, setting too broad a value for this parameter can result
    # in crucial patches not being installed. For more information, see the
    # **Windows Server** tab in the topic [How security patches are
    # selected](https://docs.aws.amazon.com/systems-manager/latest/userguide/patch-manager-selecting-patches.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member approve_until_date : ::String, "ApproveUntilDate"

    # For managed nodes identified by the approval rule filters, enables a
    # patch baseline to apply non-security updates available in the
    # specified repository. The default value is `false`. Applies to Linux
    # managed nodes only.
    member enable_non_security : ::Bool, "EnableNonSecurity"

    define_shape_methods
  end

  # A set of rules defining the approval rules for a patch baseline.
  class PatchRuleGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The rules that make up the rule group.
    member patch_rules : ::Array(AWS::SSM::PatchRule), "PatchRules", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::PatchSet, PatchSet,
    {Os, "OS", ""},
    {Application, "APPLICATION", ""},
  )

  # Information about the patches to use to update the managed nodes,
  # including target operating systems and source repository. Applies to
  # Linux managed nodes only.
  class PatchSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name specified to identify the patch source.
    member name : ::String, "Name", required: true

    # **Required.**
    # The specific operating system versions a patch repository applies to,
    # such as "Ubuntu16.04", "AmazonLinux2016.09",
    # "RedhatEnterpriseLinux7.2" or "Suse12.7". For lists of supported
    # product values, see PatchFilter.
    member products : ::Array(::String), "Products", required: true

    # **Required.**
    # The value of the repo configuration.
    #
    # **Example for yum repositories**
    #
    # `[main]`
    #
    # `name=MyCustomRepository`
    #
    # `baseurl=https://my-custom-repository`
    #
    # `enabled=1`
    #
    # For information about other options available for your yum repository
    # configuration, see
    # [dnf.conf(5)](https://man7.org/linux/man-pages/man5/dnf.conf.5.html)
    # on the *man7.org* website.
    #
    # **Examples for Ubuntu Server and Debian Server**
    #
    # `deb http://security.ubuntu.com/ubuntu jammy main`
    #
    # `deb https://site.example.com/debian distribution component1
    # component2 component3`
    #
    # Repo information for Ubuntu Server repositories must be specifed in a
    # single line. For more examples and information, see [jammy (5)
    # sources.list.5.gz](https://manpages.ubuntu.com/manpages/jammy/man5/sources.list.5.html)
    # on the *Ubuntu Server Manuals* website and [sources.list
    # format](https://wiki.debian.org/SourcesList#sources.list_format) on
    # the *Debian Wiki*.
    member configuration : ::String, "Configuration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", products="
      @products.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about the approval status of a patch.
  class PatchStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The approval status of a patch.
    member deployment_status : (AWS::SSM::PatchDeploymentStatus | ::String), "DeploymentStatus", converter: AWS::SSM::Converters::PatchDeploymentStatus

    # The compliance severity level for a patch.
    member compliance_level : (AWS::SSM::PatchComplianceLevel | ::String), "ComplianceLevel", converter: AWS::SSM::Converters::PatchComplianceLevel

    # The date the patch was approved (or will be approved if the status is
    # `PENDING_APPROVAL`).
    member approval_date : ::Time, "ApprovalDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::PingStatus, PingStatus,
    {Online, "Online", ""},
    {ConnectionLost, "ConnectionLost", ""},
    {Inactive, "Inactive", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::PlatformType, PlatformType,
    {Windows, "Windows", ""},
    {Linux, "Linux", ""},
    {Macos, "MacOS", ""},
  )

  struct PoliciesLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You specified more than the maximum number of allowed policies for the
  # parameter. The maximum is 10.
  class PoliciesLimitExceededException < ServiceError
    json_error PoliciesLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # An aggregate of step execution statuses displayed in the Amazon Web
  # Services Systems Manager console for a multi-Region and multi-account
  # Automation execution.
  class ProgressCounters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of steps run in all specified Amazon Web Services
    # Regions and Amazon Web Services accounts for the current Automation
    # execution.
    member total_steps : ::Int32, "TotalSteps", default: 0

    # The total number of steps that successfully completed in all specified
    # Amazon Web Services Regions and Amazon Web Services accounts for the
    # current Automation execution.
    member success_steps : ::Int32, "SuccessSteps", default: 0

    # The total number of steps that failed to run in all specified Amazon
    # Web Services Regions and Amazon Web Services accounts for the current
    # Automation execution.
    member failed_steps : ::Int32, "FailedSteps", default: 0

    # The total number of steps that the system cancelled in all specified
    # Amazon Web Services Regions and Amazon Web Services accounts for the
    # current Automation execution.
    member cancelled_steps : ::Int32, "CancelledSteps", default: 0

    # The total number of steps that timed out in all specified Amazon Web
    # Services Regions and Amazon Web Services accounts for the current
    # Automation execution.
    member timed_out_steps : ::Int32, "TimedOutSteps", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::Provider, Provider,
    {Azure, "Azure", ""},
    {Gcp, "GCP", ""},
  )

  class PutComplianceItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specify an ID for this resource. For a managed node, this is the node
    # ID.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # Specify the type of resource. `ManagedInstance` is currently the only
    # supported resource type.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # Specify the compliance type. For example, specify Association (for a
    # State Manager association), Patch, or Custom:`string`.
    member compliance_type : ::String, "ComplianceType", required: true

    # **Required.**
    # A summary of the call execution that includes an execution ID, the
    # type of execution (for example, `Command`), and the date/time of the
    # execution using a datetime object that is saved in the following
    # format: `yyyy-MM-dd'T'HH:mm:ss'Z'`
    member execution_summary : AWS::SSM::ComplianceExecutionSummary, "ExecutionSummary", required: true

    # **Required.**
    # Information about the compliance as defined by the resource type. For
    # example, for a patch compliance type, `Items` includes information
    # about the PatchSeverity, Classification, and so on.
    member items : ::Array(AWS::SSM::ComplianceItemEntry), "Items", required: true

    # MD5 or SHA-256 content hash. The content hash is used to determine if
    # existing information should be overwritten or ignored. If the content
    # hashes match, the request to put compliance information is ignored.
    member item_content_hash : ::String, "ItemContentHash"

    # The mode for uploading compliance items. You can specify `COMPLETE` or
    # `PARTIAL`. In `COMPLETE` mode, the system overwrites all existing
    # compliance information for the resource. You must provide a full list
    # of compliance items each time you send the request.
    #
    # In `PARTIAL` mode, the system overwrites compliance information for a
    # specific association. The association must be configured with
    # `SyncCompliance` set to `MANUAL`. By default, all requests use
    # `COMPLETE` mode.
    #
    # **Note:**
    #
    # This attribute is only valid for association compliance.
    member upload_type : (AWS::SSM::ComplianceUploadType | ::String), "UploadType", converter: AWS::SSM::Converters::ComplianceUploadType

    define_shape_methods
  end

  class PutComplianceItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutInventoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An managed node ID where you want to add or update inventory items.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The inventory items that you want to add or update on managed nodes.
    member items : ::Array(AWS::SSM::InventoryItem), "Items", required: true

    define_shape_methods
  end

  class PutInventoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  class PutParameterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified name of the parameter that you want to create or
    # update.
    #
    # **Note:**
    #
    # You can't enter the Amazon Resource Name (ARN) for a parameter, only
    # the parameter name itself.
    #
    # The fully qualified name includes the complete hierarchy of the
    # parameter path and name. For parameters in a hierarchy, you must
    # include a leading forward slash character (/) when you create or
    # reference a parameter. For example: `/Dev/DBServer/MySQL/db-string13`
    #
    # Naming Constraints:
    #
    # - Parameter names are case sensitive.
    # - A parameter name must be unique within an Amazon Web Services Region
    # - A parameter name can't be prefixed with "`aws`" or "`ssm`"
    #   (case-insensitive).
    # - Parameter names can include only the following symbols and letters:
    #   `a-zA-Z0-9_.-` In addition, the slash character ( / ) is used to
    #   delineate hierarchies in parameter names. For example:
    #   `/Dev/Production/East/Project-ABC/MyParameter`
    # - Parameter names can't contain spaces. The service removes any spaces
    #   specified for the beginning or end of a parameter name. If the
    #   specified name for a parameter contains spaces between characters,
    #   the request fails with a `ValidationException` error.
    # - Parameter hierarchies are limited to a maximum depth of fifteen
    #   levels.
    #
    # For additional information about valid values for parameter names, see
    # [Creating Systems Manager
    # parameters](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-paramstore-su-create.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # **Note:**
    #
    # The reported maximum length of 2048 characters for a parameter name
    # includes 1037 characters that are reserved for internal use by Systems
    # Manager. The maximum length for a parameter name that you specify is
    # 1011 characters.
    #
    # This count of 1011 characters includes the characters in the ARN that
    # precede the name you specify. This ARN length will vary depending on
    # your partition and Region. For example, the following 45 characters
    # count toward the 1011 character maximum for a parameter created in the
    # US East (Ohio) Region:
    # `arn:aws:ssm:us-east-2:111122223333:parameter/`.
    member name : ::String, "Name", required: true

    # Information about the parameter that you want to add to the system.
    # Optional but recommended.
    #
    # **Important:**
    #
    # Don't enter personally identifiable information in this field.
    member description : ::String, "Description"

    # **Required.**
    # The parameter value that you want to add to the system. Standard
    # parameters have a value limit of 4 KB. Advanced parameters have a
    # value limit of 8 KB.
    #
    # **Note:**
    #
    # Parameters can't be referenced or nested in the values of other
    # parameters. You can't include values wrapped in double brackets `{{}}`
    # or `{{ssm:parameter-name}}` in a parameter value.
    member value : ::String, "Value", required: true

    # The type of parameter that you want to create.
    #
    # **Note:**
    #
    # `SecureString` isn't currently supported for CloudFormation templates.
    #
    # Items in a `StringList` must be separated by a comma (,). You can't
    # use other punctuation or special character to escape items in the
    # list. If you have a parameter value that requires a comma, then use
    # the `String` data type.
    #
    # **Important:**
    #
    # Specifying a parameter type isn't required when updating a parameter.
    # You must specify a parameter type when creating a parameter.
    member type_ : (AWS::SSM::ParameterType | ::String), "Type", converter: AWS::SSM::Converters::ParameterType

    # The Key Management Service (KMS) ID that you want to use to encrypt a
    # parameter. Use a custom key for better security. Required for
    # parameters that use the `SecureString` data type.
    #
    # If you don't specify a key ID, the system uses the default key
    # associated with your Amazon Web Services account, which is not as
    # secure as using a custom key.
    #
    # - To use a custom KMS key, choose the `SecureString` data type with
    #   the `Key ID` parameter.
    member key_id : ::String, "KeyId"

    # Overwrite an existing parameter. The default value is `false`.
    member overwrite : ::Bool, "Overwrite"

    # A regular expression used to validate the parameter value. For
    # example, for String types with values restricted to numbers, you can
    # specify the following: AllowedPattern=^\d+$
    member allowed_pattern : ::String, "AllowedPattern"

    # Optional metadata that you assign to a resource. Tags enable you to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment. For example, you might want to tag a Systems Manager
    # parameter to identify the type of resource to which it applies, the
    # environment, or the type of configuration data referenced by the
    # parameter. In this case, you could specify the following key-value
    # pairs:
    #
    # - `Key=Resource,Value=S3bucket`
    # - `Key=OS,Value=Windows`
    # - `Key=ParameterType,Value=LicenseKey`
    #
    # **Note:**
    #
    # To add tags to an existing Systems Manager parameter, use the
    # AddTagsToResource operation.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    # The parameter tier to assign to a parameter.
    #
    # Parameter Store offers a standard tier and an advanced tier for
    # parameters. Standard parameters have a content size limit of 4 KB and
    # can't be configured to use parameter policies. You can create a
    # maximum of 10,000 standard parameters for each Region in an Amazon Web
    # Services account. Standard parameters are offered at no additional
    # cost.
    #
    # Advanced parameters have a content size limit of 8 KB and can be
    # configured to use parameter policies. You can create a maximum of
    # 100,000 advanced parameters for each Region in an Amazon Web Services
    # account. Advanced parameters incur a charge. For more information, see
    # [Managing parameter
    # tiers](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-advanced-parameters.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # You can change a standard parameter to an advanced parameter any time.
    # But you can't revert an advanced parameter to a standard parameter.
    # Reverting an advanced parameter to a standard parameter would result
    # in data loss because the system would truncate the size of the
    # parameter from 8 KB to 4 KB. Reverting would also remove any policies
    # attached to the parameter. Lastly, advanced parameters use a different
    # form of encryption than standard parameters.
    #
    # If you no longer need an advanced parameter, or if you no longer want
    # to incur charges for an advanced parameter, you must delete it and
    # recreate it as a new standard parameter.
    #
    # **Using the Default Tier Configuration**
    #
    # In `PutParameter` requests, you can specify the tier to create the
    # parameter in. Whenever you specify a tier in the request, Parameter
    # Store creates or updates the parameter according to that request.
    # However, if you don't specify a tier in a request, Parameter Store
    # assigns the tier based on the current Parameter Store default tier
    # configuration.
    #
    # The default tier when you begin using Parameter Store is the
    # standard-parameter tier. If you use the advanced-parameter tier, you
    # can specify one of the following as the default:
    #
    # - **Advanced**: With this option, Parameter Store evaluates all
    #   requests as advanced parameters.
    # - **Intelligent-Tiering**: With this option, Parameter Store evaluates
    #   each request to determine if the parameter is standard or advanced.
    #   If the request doesn't include any options that require an advanced
    #   parameter, the parameter is created in the standard-parameter tier.
    #   If one or more options requiring an advanced parameter are included
    #   in the request, Parameter Store create a parameter in the
    #   advanced-parameter tier. This approach helps control your
    #   parameter-related costs by always creating standard parameters
    #   unless an advanced parameter is necessary.
    #
    # Options that require an advanced parameter include the following:
    #
    # - The content size of the parameter is more than 4 KB.
    # - The parameter uses a parameter policy.
    # - The parameter uses the `url`, `json`, or `jsonc` data type.
    # - More than 10,000 parameters already exist in your Amazon Web
    #   Services account in the current Amazon Web Services Region.
    #
    # For more information about configuring the default tier option, see
    # [Specifying a default parameter
    # tier](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-advanced-parameters.html#ps-default-tier)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member tier : (AWS::SSM::ParameterTier | ::String), "Tier", converter: AWS::SSM::Converters::ParameterTier

    # One or more policies to apply to a parameter. This operation takes a
    # JSON array. Parameter Store, a tool in Amazon Web Services Systems
    # Manager supports the following policy types:
    #
    # Expiration: This policy deletes the parameter after it expires. When
    # you create the policy, you specify the expiration date. You can update
    # the expiration date and time by updating the policy. Updating the
    # *parameter* doesn't affect the expiration date and time. When the
    # expiration time is reached, Parameter Store deletes the parameter.
    #
    # ExpirationNotification: This policy initiates an event in Amazon
    # CloudWatch Events that notifies you about the expiration. By using
    # this policy, you can receive notification before or after the
    # expiration time is reached, in units of days or hours.
    #
    # NoChangeNotification: This policy initiates a CloudWatch Events event
    # if a parameter hasn't been modified for a specified period of time.
    # This policy type is useful when, for example, a secret needs to be
    # changed within a period of time, but it hasn't been changed.
    #
    # All existing policies are preserved until you send new policies or an
    # empty policy. For more information about parameter policies, see
    # [Assigning parameter
    # policies](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-policies.html).
    member policies : ::String, "Policies"

    # The data type of the parameter value. Parameter Store validates the
    # value against the data type when you create or update the parameter.
    # The default is `text`, which performs no validation.
    #
    # **The following data type values are supported.**
    #
    # - `text`
    # - `aws:ec2:image`
    # - `aws:ssm:integration`
    # - `aws:region`
    # - `aws:account:id`
    # - `boolean`
    # - `integer`
    # - `float`
    # - `binary`
    # - `hostname`
    # - `email`
    # - `ipv4-address`
    # - `ipv6-address`
    # - `url`
    # - `json`
    # - `jsonc`
    #
    # For more information about the supported data types, see [Working with
    # parameter data types in Parameter
    # Store](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-data-types.html).
    #
    # **Note:**
    #
    # Regardless of a parameter's data type, the Parameter Store API
    # operations that retrieve parameters, such as `GetParameter`,
    # `GetParameters`, and `GetParametersByPath`, return the parameter value
    # as a string. For example, if a parameter has the data type `integer`
    # and the value `443`, `GetParameter` returns the value as the string
    # `"443"`. Convert the value to the type your application needs after
    # you retrieve it.
    #
    # When you create a `String` parameter and specify `aws:ec2:image`,
    # Amazon Web Services Systems Manager validates the parameter value is
    # in the required format, such as `ami-12345abcdeEXAMPLE`, and that the
    # specified AMI is available in your Amazon Web Services account.
    #
    # **Note:**
    #
    # If the action is successful, the service sends back an HTTP 200
    # response which indicates a successful `PutParameter` call for all
    # cases except for data type `aws:ec2:image`. If you call `PutParameter`
    # with `aws:ec2:image` data type, a successful HTTP 200 response does
    # not guarantee that your parameter was successfully created or updated.
    # The `aws:ec2:image` value is validated asynchronously, and the
    # `PutParameter` call returns before the validation is complete. If you
    # submit an invalid AMI value, the PutParameter operation will return
    # success, but the asynchronous validation will fail and the parameter
    # will not be created or updated. To monitor whether your
    # `aws:ec2:image` parameters are created successfully, see [Setting up
    # notifications or trigger actions based on Parameter Store
    # events](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-paramstore-cwe.html).
    # For more information about AMI format validation , see [Native
    # parameter support for Amazon Machine Image
    # IDs](https://docs.aws.amazon.com/systems-manager/latest/userguide/parameter-store-ec2-aliases.html).
    member data_type : ::String, "DataType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", key_id="
      @key_id.inspect(io)
      io << ", overwrite="
      @overwrite.inspect(io)
      io << ", allowed_pattern="
      @allowed_pattern.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", tier="
      @tier.inspect(io)
      io << ", policies="
      @policies.inspect(io)
      io << ", data_type="
      @data_type.inspect(io)
      io << ">"
    end
  end

  class PutParameterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The new version number of a parameter. If you edit a parameter value,
    # Parameter Store automatically creates a new version and assigns this
    # new version a unique ID. You can reference a parameter version ID in
    # API operations or in Systems Manager documents (SSM documents). By
    # default, if you don't specify a specific version, the system returns
    # the latest parameter value when a parameter is called.
    member version : ::Int64, "Version", default: 0_i64

    # The tier assigned to the parameter.
    member tier : (AWS::SSM::ParameterTier | ::String), "Tier", converter: AWS::SSM::Converters::ParameterTier

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the resource to which you want to attach
    # a policy.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A policy you want to associate with a resource.
    member policy : ::String, "Policy", required: true

    # The policy ID.
    member policy_id : ::String, "PolicyId"

    # ID of the current policy version. The hash helps to prevent a
    # situation where multiple users attempt to overwrite a policy. You must
    # provide this hash when updating or deleting a policy.
    member policy_hash : ::String, "PolicyHash"

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy ID. To update a policy, you must specify `PolicyId` and
    # `PolicyHash`.
    member policy_id : ::String, "PolicyId"

    # ID of the current policy version.
    member policy_hash : ::String, "PolicyHash"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::RebootOption, RebootOption,
    {RebootIfNeeded, "RebootIfNeeded", ""},
    {NoReboot, "NoReboot", ""},
  )

  class RegisterDefaultHostManagementConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The permission model that determines how the IAM role for Default Host
    # Management Configuration is provided.
    #
    # The permission model can be one of the following values:
    #
    # SERVICE_MANAGED
    #
    # Amazon Web Services Systems Manager creates and manages the role on
    # your behalf.
    #
    # SELF_MANAGED
    #
    # You provide the role to register in `RoleArn`.
    member permission_model : (AWS::SSM::DHMCPermissionModel | ::String), "PermissionModel", converter: AWS::SSM::Converters::DHMCPermissionModel, required: true

    # The Amazon Resource Name (ARN) of the self-managed IAM role that you
    # register for Default Host Management Configuration. The requirement
    # for this value depends on the permission model:
    #
    # - If `PermissionModel` is `SELF_MANAGED`, this value is required.
    # - If `PermissionModel` is `SERVICE_MANAGED`, this value must not be
    #   set.
    member role_arn : ::String, "RoleArn"

    # Specifies whether to override the role that is currently registered
    # for Default Host Management Configuration. The default is `false`,
    # which acts as a guardrail against accidentally replacing an existing
    # configuration. Set this to `true` to replace the currently registered
    # role.
    member overwrite : ::Bool, "Overwrite"

    define_shape_methods
  end

  class RegisterDefaultHostManagementConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the IAM role registered for Default
    # Host Management Configuration. The value depends on the permission
    # model:
    #
    # SERVICE_MANAGED
    #
    # The ARN of the role that Amazon Web Services Systems Manager created
    # in the IAM reserved path.
    #
    # SELF_MANAGED
    #
    # The `RoleArn` that you provided.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class RegisterDefaultPatchBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the patch baseline that should be the default patch
    # baseline.
    member baseline_id : ::String, "BaselineId", required: true

    define_shape_methods
  end

  class RegisterDefaultPatchBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the default patch baseline.
    member baseline_id : ::String, "BaselineId"

    define_shape_methods
  end

  class RegisterPatchBaselineForPatchGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the patch baseline to register with the patch group.
    member baseline_id : ::String, "BaselineId", required: true

    # **Required.**
    # The name of the patch group to be registered with the patch baseline.
    member patch_group : ::String, "PatchGroup", required: true

    define_shape_methods
  end

  class RegisterPatchBaselineForPatchGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the patch baseline the patch group was registered with.
    member baseline_id : ::String, "BaselineId"

    # The name of the patch group registered with the patch baseline.
    member patch_group : ::String, "PatchGroup"

    define_shape_methods
  end

  class RegisterTargetWithMaintenanceWindowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window the target should be registered with.
    member window_id : ::String, "WindowId", required: true

    # **Required.**
    # The type of target being registered with the maintenance window.
    member resource_type : (AWS::SSM::MaintenanceWindowResourceType | ::String), "ResourceType", converter: AWS::SSM::Converters::MaintenanceWindowResourceType, required: true

    # **Required.**
    # The targets to register with the maintenance window. In other words,
    # the managed nodes to run commands on when the maintenance window runs.
    #
    # **Note:**
    #
    # If a single maintenance window task is registered with multiple
    # targets, its task invocations occur sequentially and not in parallel.
    # If your task must run on multiple targets at the same time, register a
    # task for each target individually and assign each task the same
    # priority level.
    #
    # You can specify targets using managed node IDs, resource group names,
    # or tags that have been applied to managed nodes.
    #
    # **Example 1**: Specify managed node IDs
    #
    # `Key=InstanceIds,Values=,,`
    #
    # **Example 2**: Use tag key-pairs applied to managed nodes
    #
    # `Key=tag:,Values=,`
    #
    # **Example 3**: Use tag-keys applied to managed nodes
    #
    # `Key=tag-key,Values=,`
    #
    # **Example 4**: Use resource group names
    #
    # `Key=resource-groups:Name,Values=`
    #
    # **Example 5**: Use filters for resource group types
    #
    # `Key=resource-groups:ResourceTypeFilters,Values=,`
    #
    # **Note:**
    #
    # For `Key=resource-groups:ResourceTypeFilters`, specify resource types
    # in the following format
    #
    # `Key=resource-groups:ResourceTypeFilters,Values=AWS::EC2::INSTANCE,AWS::EC2::VPC`
    #
    # For more information about these examples formats, including the best
    # use case for each one, see [Examples: Register targets with a
    # maintenance
    # window](https://docs.aws.amazon.com/systems-manager/latest/userguide/mw-cli-tutorial-targets-examples.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member targets : ::Array(AWS::SSM::Target), "Targets", required: true

    # User-provided value that will be included in any Amazon CloudWatch
    # Events events raised while running tasks for these targets in this
    # maintenance window.
    member owner_information : ::String, "OwnerInformation"

    # An optional name for the target.
    member name : ::String, "Name"

    # An optional description for the target.
    member description : ::String, "Description"

    # User-provided idempotency token.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", owner_information="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class RegisterTargetWithMaintenanceWindowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the target definition in this maintenance window.
    member window_target_id : ::String, "WindowTargetId"

    define_shape_methods
  end

  class RegisterTaskWithMaintenanceWindowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window the task should be added to.
    member window_id : ::String, "WindowId", required: true

    # The targets (either managed nodes or maintenance window targets).
    #
    # **Note:**
    #
    # One or more targets must be specified for maintenance window Run
    # Command-type tasks. Depending on the task, targets are optional for
    # other maintenance window task types (Automation, Lambda, and Step
    # Functions). For more information about running tasks that don't
    # specify targets, see [Registering maintenance window tasks without
    # targets](https://docs.aws.amazon.com/systems-manager/latest/userguide/maintenance-windows-targetless-tasks.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # Specify managed nodes using the following format:
    #
    # `Key=InstanceIds,Values=,`
    #
    # Specify maintenance window targets using the following format:
    #
    # `Key=WindowTargetIds,Values=,`
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # **Required.**
    # The ARN of the task to run.
    member task_arn : ::String, "TaskArn", required: true

    # The Amazon Resource Name (ARN) of the IAM service role for Amazon Web
    # Services Systems Manager to assume when running a maintenance window
    # task. If you do not specify a service role ARN, Systems Manager uses a
    # service-linked role in your account. If no appropriate service-linked
    # role for Systems Manager exists in your account, it is created when
    # you run `RegisterTaskWithMaintenanceWindow`.
    #
    # However, for an improved security posture, we strongly recommend
    # creating a custom policy and custom service role for running your
    # maintenance window tasks. The policy can be crafted to provide only
    # the permissions needed for your particular maintenance window tasks.
    # For more information, see [Setting up Maintenance
    # Windows](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-maintenance-permissions.html)
    # in the in the *Amazon Web Services Systems Manager User Guide*.
    member service_role_arn : ::String, "ServiceRoleArn"

    # **Required.**
    # The type of task being registered.
    member task_type : (AWS::SSM::MaintenanceWindowTaskType | ::String), "TaskType", converter: AWS::SSM::Converters::MaintenanceWindowTaskType, required: true

    # The parameters that should be passed to the task when it is run.
    #
    # **Note:**
    #
    # `TaskParameters` has been deprecated. To specify parameters to pass to
    # a task when it runs, instead use the `Parameters` option in the
    # `TaskInvocationParameters` structure. For information about how
    # Systems Manager handles these options for the supported maintenance
    # window task types, see MaintenanceWindowTaskInvocationParameters.
    member task_parameters : ::Hash(::String, AWS::SSM::MaintenanceWindowTaskParameterValueExpression), "TaskParameters"

    # The parameters that the task should use during execution. Populate
    # only the fields that match the task type. All other fields should be
    # empty.
    member task_invocation_parameters : AWS::SSM::MaintenanceWindowTaskInvocationParameters, "TaskInvocationParameters"

    # The priority of the task in the maintenance window, the lower the
    # number the higher the priority. Tasks in a maintenance window are
    # scheduled in priority order with tasks that have the same priority
    # scheduled in parallel.
    member priority : ::Int32, "Priority"

    # The maximum number of targets this task can be run for, in parallel.
    #
    # **Note:**
    #
    # Although this element is listed as "Required: No", a value can be
    # omitted only when you are registering or updating a [targetless
    # task](https://docs.aws.amazon.com/systems-manager/latest/userguide/maintenance-windows-targetless-tasks.html)
    # You must provide a value in all other cases.
    #
    # For maintenance window tasks without a target specified, you can't
    # supply a value for this option. Instead, the system inserts a
    # placeholder value of `1`. This value doesn't affect the running of
    # your task.
    member max_concurrency : ::String, "MaxConcurrency"

    # The maximum number of errors allowed before this task stops being
    # scheduled.
    #
    # **Note:**
    #
    # Although this element is listed as "Required: No", a value can be
    # omitted only when you are registering or updating a [targetless
    # task](https://docs.aws.amazon.com/systems-manager/latest/userguide/maintenance-windows-targetless-tasks.html)
    # You must provide a value in all other cases.
    #
    # For maintenance window tasks without a target specified, you can't
    # supply a value for this option. Instead, the system inserts a
    # placeholder value of `1`. This value doesn't affect the running of
    # your task.
    member max_errors : ::String, "MaxErrors"

    # A structure containing information about an Amazon Simple Storage
    # Service (Amazon S3) bucket to write managed node-level logs to.
    #
    # **Note:**
    #
    # `LoggingInfo` has been deprecated. To specify an Amazon Simple Storage
    # Service (Amazon S3) bucket to contain logs, instead use the
    # `OutputS3BucketName` and `OutputS3KeyPrefix` options in the
    # `TaskInvocationParameters` structure. For information about how Amazon
    # Web Services Systems Manager handles these options for the supported
    # maintenance window task types, see
    # MaintenanceWindowTaskInvocationParameters.
    member logging_info : AWS::SSM::LoggingInfo, "LoggingInfo"

    # An optional name for the task.
    member name : ::String, "Name"

    # An optional description for the task.
    member description : ::String, "Description"

    # User-provided idempotency token.
    member client_token : ::String, "ClientToken"

    # Indicates whether tasks should continue to run after the cutoff time
    # specified in the maintenance windows is reached.
    #
    # - `CONTINUE_TASK`: When the cutoff time is reached, any tasks that are
    #   running continue. The default value.
    # - `CANCEL_TASK`: For Automation, Lambda, Step Functions tasks: When
    #   the cutoff time is reached, any task invocations that are already
    #   running continue, but no new task invocations are started.
    # - For Run Command tasks: When the cutoff time is reached, the system
    #   sends a CancelCommand operation that attempts to cancel the command
    #   associated with the task. However, there is no guarantee that the
    #   command will be terminated and the underlying process stopped.
    #
    # The status for tasks that are not completed is `TIMED_OUT`.
    member cutoff_behavior : (AWS::SSM::MaintenanceWindowTaskCutoffBehavior | ::String), "CutoffBehavior", converter: AWS::SSM::Converters::MaintenanceWindowTaskCutoffBehavior

    # The CloudWatch alarm you want to apply to your maintenance window
    # task.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", service_role_arn="
      @service_role_arn.inspect(io)
      io << ", task_type="
      @task_type.inspect(io)
      io << ", task_parameters="
      io << "[REDACTED]"
      io << ", task_invocation_parameters="
      io << "[REDACTED]"
      io << ", priority="
      @priority.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", logging_info="
      @logging_info.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", cutoff_behavior="
      @cutoff_behavior.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ">"
    end
  end

  class RegisterTaskWithMaintenanceWindowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the task in the maintenance window.
    member window_task_id : ::String, "WindowTaskId"

    define_shape_methods
  end

  # Reserved for internal use.
  class RegistrationMetadataItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Reserved for internal use.
    member key : ::String, "Key", required: true

    # **Required.**
    # Reserved for internal use.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # An OpsItems that shares something in common with the current OpsItem.
  # For example, related OpsItems can include OpsItems with similar error
  # messages, impacted resources, or statuses for the impacted resource.
  class RelatedOpsItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of an OpsItem related to the current OpsItem.
    member ops_item_id : ::String, "OpsItemId", required: true

    define_shape_methods
  end

  class RemoveTagsFromResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of resource from which you want to remove a tag.
    #
    # **Note:**
    #
    # The `ManagedInstance` type for this API operation is only for
    # on-premises managed nodes. Specify the name of the managed node in the
    # following format: `mi-ID_number`. For example, `mi-1a2b3c4d5e6f`.
    member resource_type : (AWS::SSM::ResourceTypeForTagging | ::String), "ResourceType", converter: AWS::SSM::Converters::ResourceTypeForTagging, required: true

    # **Required.**
    # The ID of the resource from which you want to remove tags. For
    # example:
    #
    # ManagedInstance: mi-012345abcde
    #
    # MaintenanceWindow: mw-012345abcde
    #
    # `Automation`: `example-c160-4567-8519-012345abcde`
    #
    # PatchBaseline: pb-012345abcde
    #
    # OpsMetadata object: `ResourceID` for tagging is created from the
    # Amazon Resource Name (ARN) for the object. Specifically, `ResourceID`
    # is created from the strings that come after the word `opsmetadata` in
    # the ARN. For example, an OpsMetadata object with an ARN of
    # `arn:aws:ssm:us-east-2:1234567890:opsmetadata/aws/ssm/MyGroup/appmanager`
    # has a `ResourceID` of either `aws/ssm/MyGroup/appmanager` or
    # `/aws/ssm/MyGroup/appmanager`.
    #
    # For the Document and Parameter values, use the name of the resource.
    #
    # **Note:**
    #
    # The `ManagedInstance` type for this API operation is only for
    # on-premises managed nodes. Specify the name of the managed node in the
    # following format: mi-ID_number. For example, mi-1a2b3c4d5e6f.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # Tag keys that you want to remove from the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class RemoveTagsFromResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request body of the ResetServiceSetting API operation.
  class ResetServiceSettingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the service setting to reset. The
    # setting ID can be one of the following.
    #
    # - `/ssm/appmanager/appmanager-enabled`
    # - `/ssm/automation/customer-script-log-destination`
    # - `/ssm/automation/customer-script-log-group-name`
    # - /ssm/automation/enable-adaptive-concurrency
    # - `/ssm/documents/console/public-sharing-permission`
    # - `/ssm/managed-instance/activation-tier`
    # - `/ssm/managed-instance/default-ec2-instance-management-role`
    # - `/ssm/opsinsights/opscenter`
    # - `/ssm/parameter-store/default-parameter-tier`
    # - `/ssm/parameter-store/high-throughput-enabled`
    member setting_id : ::String, "SettingId", required: true

    define_shape_methods
  end

  # The result body of the ResetServiceSetting API operation.
  class ResetServiceSettingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current, effective service setting after calling the
    # ResetServiceSetting API operation.
    member service_setting : AWS::SSM::ServiceSetting, "ServiceSetting"

    define_shape_methods
  end

  # Information about targets that resolved during the Automation execution.
  class ResolvedTargets
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of parameter values sent to targets that resolved during the
    # Automation execution.
    member parameter_values : ::Array(::String), "ParameterValues"

    # A boolean value indicating whether the resolved target list is
    # truncated.
    member truncated : ::Bool, "Truncated", default: false

    define_shape_methods
  end

  # Compliance summary information for a specific resource.
  class ResourceComplianceSummaryItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The compliance type.
    member compliance_type : ::String, "ComplianceType"

    # The resource type.
    member resource_type : ::String, "ResourceType"

    # The resource ID.
    member resource_id : ::String, "ResourceId"

    # The compliance status for the resource.
    member status : (AWS::SSM::ComplianceStatus | ::String), "Status", converter: AWS::SSM::Converters::ComplianceStatus

    # The highest severity item found for the resource. The resource is
    # compliant for this item.
    member overall_severity : (AWS::SSM::ComplianceSeverity | ::String), "OverallSeverity", converter: AWS::SSM::Converters::ComplianceSeverity

    # Information about the execution.
    member execution_summary : AWS::SSM::ComplianceExecutionSummary, "ExecutionSummary"

    # A list of items that are compliant for the resource.
    member compliant_summary : AWS::SSM::CompliantSummary, "CompliantSummary"

    # A list of items that aren't compliant for the resource.
    member non_compliant_summary : AWS::SSM::NonCompliantSummary, "NonCompliantSummary"

    define_shape_methods
  end

  struct ResourceDataSyncAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member sync_name : ::String, "SyncName"

    define_shape_methods
  end

  # A sync configuration with the same name already exists.
  class ResourceDataSyncAlreadyExistsException < ServiceError
    json_error ResourceDataSyncAlreadyExistsExceptionPayload
  end

  # Information about the `AwsOrganizationsSource` resource data sync
  # source. A sync source of this type can synchronize data from
  # Organizations or, if an Amazon Web Services organization isn't present,
  # from multiple Amazon Web Services Regions.
  class ResourceDataSyncAwsOrganizationsSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # If an Amazon Web Services organization is present, this is either
    # `OrganizationalUnits` or `EntireOrganization`. For
    # `OrganizationalUnits`, the data is aggregated from a set of
    # organization units. For `EntireOrganization`, the data is aggregated
    # from the entire Amazon Web Services organization.
    member organization_source_type : ::String, "OrganizationSourceType", required: true

    # The Organizations organization units included in the sync.
    member organizational_units : ::Array(AWS::SSM::ResourceDataSyncOrganizationalUnit), "OrganizationalUnits"

    define_shape_methods
  end

  struct ResourceDataSyncConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Another `UpdateResourceDataSync` request is being processed. Wait a few
  # minutes and try again.
  class ResourceDataSyncConflictException < ServiceError
    json_error ResourceDataSyncConflictExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceDataSyncCountExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have exceeded the allowed maximum sync configurations.
  class ResourceDataSyncCountExceededException < ServiceError
    json_error ResourceDataSyncCountExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Synchronize Amazon Web Services Systems Manager Inventory data from
  # multiple Amazon Web Services accounts defined in Organizations to a
  # centralized Amazon S3 bucket. Data is synchronized to individual key
  # prefixes in the central bucket. Each key prefix represents a different
  # Amazon Web Services account ID.
  class ResourceDataSyncDestinationDataSharing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sharing data type. Only `Organization` is supported.
    member destination_data_sharing_type : ::String, "DestinationDataSharingType"

    define_shape_methods
  end

  struct ResourceDataSyncInvalidConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified sync configuration is invalid.
  class ResourceDataSyncInvalidConfigurationException < ServiceError
    json_error ResourceDataSyncInvalidConfigurationExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a resource data sync configuration, including its
  # current status and last successful sync.
  class ResourceDataSyncItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the resource data sync.
    member sync_name : ::String, "SyncName"

    # The type of resource data sync. If `SyncType` is `SyncToDestination`,
    # then the resource data sync synchronizes data to an S3 bucket. If the
    # `SyncType` is `SyncFromSource` then the resource data sync
    # synchronizes data from Organizations or from multiple Amazon Web
    # Services Regions.
    member sync_type : ::String, "SyncType"

    # Information about the source where the data was synchronized.
    member sync_source : AWS::SSM::ResourceDataSyncSourceWithState, "SyncSource"

    # Configuration information for the target S3 bucket.
    member s3_destination : AWS::SSM::ResourceDataSyncS3Destination, "S3Destination"

    # The last time the configuration attempted to sync (UTC).
    member last_sync_time : ::Time, "LastSyncTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time the sync operations returned a status of `SUCCESSFUL`
    # (UTC).
    member last_successful_sync_time : ::Time, "LastSuccessfulSyncTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the resource data sync was changed.
    member sync_last_modified_time : ::Time, "SyncLastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    # The status reported by the last sync.
    member last_status : (AWS::SSM::LastResourceDataSyncStatus | ::String), "LastStatus", converter: AWS::SSM::Converters::LastResourceDataSyncStatus

    # The date and time the configuration was created (UTC).
    member sync_created_time : ::Time, "SyncCreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The status message details reported by the last sync.
    member last_sync_status_message : ::String, "LastSyncStatusMessage"

    define_shape_methods
  end

  struct ResourceDataSyncNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member sync_name : ::String, "SyncName"

    member sync_type : ::String, "SyncType"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified sync name wasn't found.
  class ResourceDataSyncNotFoundException < ServiceError
    json_error ResourceDataSyncNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The Organizations organizational unit data source for the sync.
  class ResourceDataSyncOrganizationalUnit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Organizations unit ID data source for the sync.
    member organizational_unit_id : ::String, "OrganizationalUnitId"

    define_shape_methods
  end

  # Information about the target S3 bucket for the resource data sync.
  class ResourceDataSyncS3Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the S3 bucket where the aggregated data is stored.
    member bucket_name : ::String, "BucketName", required: true

    # **Required.**
    # A supported sync format. The following format is currently supported:
    # JsonSerDe
    member sync_format : (AWS::SSM::ResourceDataSyncS3Format | ::String), "SyncFormat", converter: AWS::SSM::Converters::ResourceDataSyncS3Format, required: true

    # **Required.**
    # The Amazon Web Services Region with the S3 bucket targeted by the
    # resource data sync.
    member region : ::String, "Region", required: true

    # An Amazon S3 prefix for the bucket.
    member prefix : ::String, "Prefix"

    # The ARN of an encryption key for a destination in Amazon S3. Must
    # belong to the same Region as the destination S3 bucket.
    member awskms_key_arn : ::String, "AWSKMSKeyARN"

    # Enables destination data sharing. By default, this field is `null`.
    member destination_data_sharing : AWS::SSM::ResourceDataSyncDestinationDataSharing, "DestinationDataSharing"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ResourceDataSyncS3Format, ResourceDataSyncS3Format,
    {JsonSerde, "JsonSerDe", ""},
  )

  # Information about the source of the data included in the resource data
  # sync.
  class ResourceDataSyncSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of data source for the resource data sync. `SourceType` is
    # either `AwsOrganizations` (if an organization is present in
    # Organizations) or `SingleAccountMultiRegions`.
    member source_type : ::String, "SourceType", required: true

    # **Required.**
    # The `SyncSource` Amazon Web Services Regions included in the resource
    # data sync.
    member source_regions : ::Array(::String), "SourceRegions", required: true

    # Information about the `AwsOrganizationsSource` resource data sync
    # source. A sync source of this type can synchronize data from
    # Organizations.
    member aws_organizations_source : AWS::SSM::ResourceDataSyncAwsOrganizationsSource, "AwsOrganizationsSource"

    # Whether to automatically synchronize and aggregate data from new
    # Amazon Web Services Regions when those Regions come online.
    member include_future_regions : ::Bool, "IncludeFutureRegions", default: false

    # When you create a resource data sync, if you choose one of the
    # Organizations options, then Systems Manager automatically enables all
    # OpsData sources in the selected Amazon Web Services Regions for all
    # Amazon Web Services accounts in your organization (or in the selected
    # organization units). For more information, see [Setting up Systems
    # Manager Explorer to display data from multiple accounts and
    # Regions](https://docs.aws.amazon.com/systems-manager/latest/userguide/Explorer-resource-data-sync.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member enable_all_ops_data_sources : ::Bool, "EnableAllOpsDataSources", default: false

    define_shape_methods
  end

  # The data type name for including resource data sync state. There are
  # four sync states:
  #
  # `OrganizationNotExists` (Your organization doesn't exist)
  #
  # `NoPermissions` (The system can't locate the service-linked role. This
  # role is automatically created when a user creates a resource data sync
  # in Amazon Web Services Systems Manager Explorer.)
  #
  # `InvalidOrganizationalUnit` (You specified or selected an invalid unit
  # in the resource data sync configuration.)
  #
  # `TrustedAccessDisabled` (You disabled Systems Manager access in the
  # organization in Organizations.)
  class ResourceDataSyncSourceWithState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of data source for the resource data sync. `SourceType` is
    # either `AwsOrganizations` (if an organization is present in
    # Organizations) or `singleAccountMultiRegions`.
    member source_type : ::String, "SourceType"

    # The field name in `SyncSource` for the
    # `ResourceDataSyncAwsOrganizationsSource` type.
    member aws_organizations_source : AWS::SSM::ResourceDataSyncAwsOrganizationsSource, "AwsOrganizationsSource"

    # The `SyncSource` Amazon Web Services Regions included in the resource
    # data sync.
    member source_regions : ::Array(::String), "SourceRegions"

    # Whether to automatically synchronize and aggregate data from new
    # Amazon Web Services Regions when those Regions come online.
    member include_future_regions : ::Bool, "IncludeFutureRegions", default: false

    # The data type name for including resource data sync state. There are
    # four sync states:
    #
    # `OrganizationNotExists`: Your organization doesn't exist.
    #
    # `NoPermissions`: The system can't locate the service-linked role. This
    # role is automatically created when a user creates a resource data sync
    # in Explorer.
    #
    # `InvalidOrganizationalUnit`: You specified or selected an invalid unit
    # in the resource data sync configuration.
    #
    # `TrustedAccessDisabled`: You disabled Systems Manager access in the
    # organization in Organizations.
    member state : ::String, "State"

    # When you create a resource data sync, if you choose one of the
    # Organizations options, then Systems Manager automatically enables all
    # OpsData sources in the selected Amazon Web Services Regions for all
    # Amazon Web Services accounts in your organization (or in the selected
    # organization units). For more information, see [Setting up Systems
    # Manager Explorer to display data from multiple accounts and
    # Regions](https://docs.aws.amazon.com/systems-manager/latest/userguide/Explorer-resource-data-sync.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member enable_all_ops_data_sources : ::Bool, "EnableAllOpsDataSources", default: false

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Error returned if an attempt is made to delete a patch baseline that is
  # registered for a patch group.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Error returned when the caller has exceeded the default resource quotas.
  # For example, too many maintenance windows or patch baselines have been
  # created.
  #
  # For information about resource quotas in Systems Manager, see [Systems
  # Manager service
  # quotas](https://docs.aws.amazon.com/general/latest/gr/ssm.html#limits_ssm)
  # in the *Amazon Web Services General Reference*.
  class ResourceLimitExceededException < ServiceError
    json_error ResourceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified parameter to be shared could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourcePolicyConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The hash provided in the call doesn't match the stored hash. This
  # exception is thrown when trying to update an obsolete policy version or
  # when multiple requests to update a policy are sent.
  class ResourcePolicyConflictException < ServiceError
    json_error ResourcePolicyConflictExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourcePolicyInvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member parameter_names : ::Array(::String), "ParameterNames"

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more parameters specified for the call aren't valid. Verify the
  # parameters and their values and try again.
  class ResourcePolicyInvalidParameterException < ServiceError
    json_error ResourcePolicyInvalidParameterExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourcePolicyLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member limit : ::Int32, "Limit"

    member limit_type : ::String, "LimitType"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The PutResourcePolicy API action enforces two limits. A policy can't be
  # greater than 1024 bytes in size. And only one policy can be attached to
  # `OpsItemGroup`. Verify these limits and try again.
  class ResourcePolicyLimitExceededException < ServiceError
    json_error ResourcePolicyLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourcePolicyNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # No policies with the specified policy ID and hash could be found.
  class ResourcePolicyNotFoundException < ServiceError
    json_error ResourcePolicyNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ResourceType, ResourceType,
    {ManagedInstance, "ManagedInstance", ""},
    {Ec2Instance, "EC2Instance", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::ResourceTypeForTagging, ResourceTypeForTagging,
    {Document, "Document", ""},
    {ManagedInstance, "ManagedInstance", ""},
    {MaintenanceWindow, "MaintenanceWindow", ""},
    {Parameter, "Parameter", ""},
    {PatchBaseline, "PatchBaseline", ""},
    {OpsItem, "OpsItem", ""},
    {Opsmetadata, "OpsMetadata", ""},
    {Automation, "Automation", ""},
    {Association, "Association", ""},
    {CloudConnector, "CloudConnector", ""},
  )

  # The inventory item result attribute.
  class ResultAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the inventory item type. Valid value:
    # `AWS:InstanceInformation`. Default Value: `AWS:InstanceInformation`.
    member type_name : ::String, "TypeName", required: true

    define_shape_methods
  end

  class ResumeSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the disconnected session to resume.
    member session_id : ::String, "SessionId", required: true

    define_shape_methods
  end

  class ResumeSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the session.
    member session_id : ::String, "SessionId"

    # An encrypted token value containing session and caller information.
    # Used to authenticate the connection to the managed node.
    member token_value : ::String, "TokenValue"

    # A URL back to SSM Agent on the managed node that the Session Manager
    # client uses to send commands and receive output from the managed node.
    # Format:
    # `wss://ssmmessages.region.amazonaws.com/v1/data-channel/session-id?stream=(input|output)`.
    #
    # **region** represents the Region identifier for an 						Amazon Web
    # Services Region supported by Amazon Web Services Systems Manager, such
    # as `us-east-2` for the US East (Ohio) Region. 						For a list of
    # supported **region** values, see the **Region** column in [Systems
    # Manager service
    # endpoints](https://docs.aws.amazon.com/general/latest/gr/ssm.html#ssm_region)
    # in the *Amazon Web Services General Reference*.
    #
    # **session-id** represents the ID of a Session Manager session, such as
    # `1a2b3c4dEXAMPLE`.
    member stream_url : ::String, "StreamUrl"

    define_shape_methods
  end

  # Information about the result of a document review request.
  class ReviewInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time that the reviewer took action on the document review request.
    member reviewed_time : ::Time, "ReviewedTime", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the document review request.
    member status : (AWS::SSM::ReviewStatus | ::String), "Status", converter: AWS::SSM::Converters::ReviewStatus

    # The reviewer assigned to take action on the document review request.
    member reviewer : ::String, "Reviewer"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ReviewStatus, ReviewStatus,
    {Approved, "APPROVED", ""},
    {NotReviewed, "NOT_REVIEWED", ""},
    {Pending, "PENDING", ""},
    {Rejected, "REJECTED", ""},
  )

  # Information about an Automation runbook used in a runbook workflow in
  # Change Manager.
  #
  # **Note:**
  #
  # The Automation runbooks specified for the runbook workflow can't run
  # until all required approvals for the change request have been received.
  class Runbook
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Automation runbook used in a runbook workflow.
    member document_name : ::String, "DocumentName", required: true

    # The version of the Automation runbook used in a runbook workflow.
    member document_version : ::String, "DocumentVersion"

    # The key-value map of execution parameters, which were supplied when
    # calling `StartChangeRequestExecution`.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # The name of the parameter used as the target resource for the
    # rate-controlled runbook workflow. Required if you specify `Targets`.
    member target_parameter_name : ::String, "TargetParameterName"

    # A key-value mapping to target resources that the runbook operation
    # performs tasks on. Required if you specify `TargetParameterName`.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # A key-value mapping of runbook parameters to target resources. Both
    # Targets and TargetMaps can't be specified together.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    # The `MaxConcurrency` value specified by the user when the operation
    # started, indicating the maximum number of resources that the runbook
    # operation can run on at the same time.
    member max_concurrency : ::String, "MaxConcurrency"

    # The `MaxErrors` value specified by the user when the execution
    # started, indicating the maximum number of errors that can occur during
    # the operation before the updates are stopped or rolled back.
    member max_errors : ::String, "MaxErrors"

    # Information about the Amazon Web Services Regions and Amazon Web
    # Services accounts targeted by the current Runbook operation.
    member target_locations : ::Array(AWS::SSM::TargetLocation), "TargetLocations"

    define_shape_methods
  end

  # An S3 bucket where you want to store the results of this request.
  class S3OutputLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region of the S3 bucket.
    member output_s3_region : ::String, "OutputS3Region"

    # The name of the S3 bucket.
    member output_s3_bucket_name : ::String, "OutputS3BucketName"

    # The S3 bucket subfolder.
    member output_s3_key_prefix : ::String, "OutputS3KeyPrefix"

    define_shape_methods
  end

  # A URL for the Amazon Web Services Systems Manager (Systems Manager)
  # bucket where you want to store the results of this request.
  class S3OutputUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A URL for an S3 bucket where you want to store the results of this
    # request.
    member output_url : ::String, "OutputUrl"

    define_shape_methods
  end

  # Information about a scheduled execution for a maintenance window.
  class ScheduledWindowExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window to be run.
    member window_id : ::String, "WindowId"

    # The name of the maintenance window to be run.
    member name : ::String, "Name"

    # The time, in ISO-8601 Extended format, that the maintenance window is
    # scheduled to be run.
    member execution_time : ::String, "ExecutionTime"

    define_shape_methods
  end

  class SendAutomationSignalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for an existing Automation execution that you
    # want to send the signal to.
    member automation_execution_id : ::String, "AutomationExecutionId", required: true

    # **Required.**
    # The type of signal to send to an Automation execution.
    member signal_type : (AWS::SSM::SignalType | ::String), "SignalType", converter: AWS::SSM::Converters::SignalType, required: true

    # The data sent with the signal. The data schema depends on the type of
    # signal used in the request.
    #
    # For `Approve` and `Reject` signal types, the payload is an optional
    # comment that you can send with the signal type. For example:
    #
    # `Comment="Looks good"`
    #
    # For `StartStep` and `Resume` signal types, you must send the name of
    # the Automation step to start or resume as the payload. For example:
    #
    # `StepName="step1"`
    #
    # For the `StopStep` signal type, you must send the step execution ID as
    # the payload. For example:
    #
    # `StepExecutionId="97fff367-fc5a-4299-aed8-0123456789ab"`
    member payload : ::Hash(::String, ::Array(::String)), "Payload"

    define_shape_methods
  end

  class SendAutomationSignalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class SendCommandRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IDs of the managed nodes where the command should run. Specifying
    # managed node IDs is most useful when you are targeting a limited
    # number of managed nodes, though you can specify up to 50 IDs.
    #
    # To target a larger number of managed nodes, or if you prefer not to
    # list individual node IDs, we recommend using the `Targets` option
    # instead. Using `Targets`, which accepts tag key-value pairs to
    # identify the managed nodes to send commands to, you can a send command
    # to tens, hundreds, or thousands of nodes at once.
    #
    # For more information about how to use targets, see [Run commands at
    # scale](https://docs.aws.amazon.com/systems-manager/latest/userguide/send-commands-multiple.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member instance_ids : ::Array(::String), "InstanceIds"

    # An array of search criteria that targets managed nodes using a
    # `Key,Value` combination that you specify. Specifying targets is most
    # useful when you want to send a command to a large number of managed
    # nodes at once. Using `Targets`, which accepts tag key-value pairs to
    # identify managed nodes, you can send a command to tens, hundreds, or
    # thousands of nodes at once.
    #
    # To send a command to a smaller number of managed nodes, you can use
    # the `InstanceIds` option instead.
    #
    # For more information about how to use targets, see [Run commands at
    # scale](https://docs.aws.amazon.com/systems-manager/latest/userguide/send-commands-multiple.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # **Required.**
    # The name of the Amazon Web Services Systems Manager document (SSM
    # document) to run. This can be a public document or a custom document.
    # To run a shared document belonging to another account, specify the
    # document Amazon Resource Name (ARN). For more information about how to
    # use shared documents, see [Sharing SSM
    # documents](https://docs.aws.amazon.com/systems-manager/latest/userguide/ssm-using-shared.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # **Note:**
    #
    # If you specify a document name or ARN that hasn't been shared with
    # your account, you receive an `InvalidDocument` error.
    member document_name : ::String, "DocumentName", required: true

    # The SSM document version to use in the request. You can specify
    # $DEFAULT, $LATEST, or a specific version number. If you run commands
    # by using the Command Line Interface (Amazon Web Services CLI), then
    # you must escape the first two options by using a backslash. If you
    # specify a version number, then you don't need to use the backslash.
    # For example:
    #
    # --document-version "\$DEFAULT"
    #
    # --document-version "\$LATEST"
    #
    # --document-version "3"
    member document_version : ::String, "DocumentVersion"

    # The Sha256 or Sha1 hash created by the system when the document was
    # created.
    #
    # **Note:**
    #
    # Sha1 hashes have been deprecated.
    member document_hash : ::String, "DocumentHash"

    # Sha256 or Sha1.
    #
    # **Note:**
    #
    # Sha1 hashes have been deprecated.
    member document_hash_type : (AWS::SSM::DocumentHashType | ::String), "DocumentHashType", converter: AWS::SSM::Converters::DocumentHashType

    # If this time is reached and the command hasn't already started
    # running, it won't run.
    member timeout_seconds : ::Int32, "TimeoutSeconds"

    # User-specified information about the command, such as a brief
    # description of what the command should do.
    member comment : ::String, "Comment"

    # The required and optional parameters specified in the document being
    # run.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # (Deprecated) You can no longer specify this parameter. The system
    # ignores it. Instead, Systems Manager automatically determines the
    # Amazon Web Services Region of the S3 bucket.
    member output_s3_region : ::String, "OutputS3Region"

    # The name of the S3 bucket where command execution responses should be
    # stored.
    member output_s3_bucket_name : ::String, "OutputS3BucketName"

    # The directory structure within the S3 bucket where the responses
    # should be stored.
    member output_s3_key_prefix : ::String, "OutputS3KeyPrefix"

    # (Optional) The maximum number of managed nodes that are allowed to run
    # the command at the same time. You can specify a number such as 10 or a
    # percentage such as 10%. The default value is `50`. For more
    # information about how to use `MaxConcurrency`, see [Using concurrency
    # controls](https://docs.aws.amazon.com/systems-manager/latest/userguide/send-commands-multiple.html#send-commands-velocity)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member max_concurrency : ::String, "MaxConcurrency"

    # The maximum number of errors allowed without the command failing. When
    # the command fails one more time beyond the value of `MaxErrors`, the
    # systems stops sending the command to additional targets. You can
    # specify a number like 10 or a percentage like 10%. The default value
    # is `0`. For more information about how to use `MaxErrors`, see [Using
    # error
    # controls](https://docs.aws.amazon.com/systems-manager/latest/userguide/send-commands-multiple.html#send-commands-maxerrors)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member max_errors : ::String, "MaxErrors"

    # The ARN of the Identity and Access Management (IAM) service role to
    # use to publish Amazon Simple Notification Service (Amazon SNS)
    # notifications for Run Command commands.
    #
    # This role must provide the `sns:Publish` permission for your
    # notification topic. For information about creating and using this
    # service role, see [Monitoring Systems Manager status changes using
    # Amazon SNS
    # notifications](https://docs.aws.amazon.com/systems-manager/latest/userguide/monitoring-sns-notifications.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member service_role_arn : ::String, "ServiceRoleArn"

    # Configurations for sending notifications.
    member notification_config : AWS::SSM::NotificationConfig, "NotificationConfig"

    # Enables Amazon Web Services Systems Manager to send Run Command output
    # to Amazon CloudWatch Logs. Run Command is a tool in Amazon Web
    # Services Systems Manager.
    member cloud_watch_output_config : AWS::SSM::CloudWatchOutputConfig, "CloudWatchOutputConfig"

    # The CloudWatch alarm you want to apply to your command.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_ids="
      @instance_ids.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", document_name="
      @document_name.inspect(io)
      io << ", document_version="
      @document_version.inspect(io)
      io << ", document_hash="
      @document_hash.inspect(io)
      io << ", document_hash_type="
      @document_hash_type.inspect(io)
      io << ", timeout_seconds="
      @timeout_seconds.inspect(io)
      io << ", comment="
      @comment.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", output_s3_region="
      @output_s3_region.inspect(io)
      io << ", output_s3_bucket_name="
      @output_s3_bucket_name.inspect(io)
      io << ", output_s3_key_prefix="
      @output_s3_key_prefix.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", service_role_arn="
      @service_role_arn.inspect(io)
      io << ", notification_config="
      @notification_config.inspect(io)
      io << ", cloud_watch_output_config="
      @cloud_watch_output_config.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ">"
    end
  end

  class SendCommandResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request as it was received by Systems Manager. Also provides the
    # command ID which can be used future references to this request.
    member command : AWS::SSM::Command, "Command"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " command="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # The quota code recognized by the Amazon Web Services Service Quotas
    # service.
    member quota_code : ::String, "QuotaCode"

    # **Required.**
    # The code for the Amazon Web Services service that owns the quota.
    member service_code : ::String, "ServiceCode"

    # The unique ID of the resource referenced in the failed request.
    member resource_id : ::String, "ResourceId"

    # The resource type of the resource referenced in the failed request.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # The request exceeds the service quota. Service quotas, also referred to
  # as limits, are the maximum number of service resources or operations for
  # your Amazon Web Services account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # The service setting data structure.
  #
  # `ServiceSetting` is an account-level setting for an Amazon Web Services
  # service. This setting defines how a user interacts with or uses a
  # service or a feature of a service. For example, if an Amazon Web
  # Services service charges money to the account based on feature or
  # service usage, then the Amazon Web Services service team might create a
  # default setting of "false". This means the user can't use this feature
  # unless they change the setting to "true" and intentionally opt in for a
  # paid feature.
  #
  # Services map a `SettingId` object to a setting value. Amazon Web
  # Services services teams define the default value for a `SettingId`. You
  # can't create a new `SettingId`, but you can overwrite the default value
  # if you have the `ssm:UpdateServiceSetting` permission for the setting.
  # Use the UpdateServiceSetting API operation to change the default
  # setting. Or, use the ResetServiceSetting to change the value back to the
  # original value defined by the Amazon Web Services service team.
  class ServiceSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the service setting.
    member setting_id : ::String, "SettingId"

    # The value of the service setting.
    member setting_value : ::String, "SettingValue"

    # The last time the service setting was modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the last modified user. This field is populated only if the
    # setting value was overwritten.
    member last_modified_user : ::String, "LastModifiedUser"

    # The ARN of the service setting.
    member arn : ::String, "ARN"

    # The status of the service setting. The value can be Default,
    # Customized or PendingUpdate.
    #
    # - Default: The current setting uses a default value provisioned by the
    #   Amazon Web Services service team.
    # - Customized: The current setting use a custom value specified by the
    #   customer.
    # - PendingUpdate: The current setting uses a default or custom value,
    #   but a setting change request is pending approval.
    member status : ::String, "Status"

    define_shape_methods
  end

  struct ServiceSettingNotFoundPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified service setting wasn't found. Either the service name or
  # the setting hasn't been provisioned by the Amazon Web Services service
  # team.
  class ServiceSettingNotFound < ServiceError
    json_error ServiceSettingNotFoundPayload, message: message, message_key: "Message"
  end

  # Information about a Session Manager connection to a managed node.
  class Session
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the session.
    member session_id : ::String, "SessionId"

    # The managed node that the Session Manager session connected to.
    member target : ::String, "Target"

    # The status of the session. For example, "Connected" or "Terminated".
    member status : (AWS::SSM::SessionStatus | ::String), "Status", converter: AWS::SSM::Converters::SessionStatus

    # The date and time, in ISO-8601 Extended format, when the session
    # began.
    member start_date : ::Time, "StartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time, in ISO-8601 Extended format, when the session was
    # terminated.
    member end_date : ::Time, "EndDate", converter: AWS::JSON::EpochSecondsConverter

    # The name of the Session Manager SSM document used to define the
    # parameters and plugin settings for the session. For example,
    # `SSM-SessionManagerRunShell`.
    member document_name : ::String, "DocumentName"

    # The ID of the Amazon Web Services user that started the session.
    member owner : ::String, "Owner"

    # The reason for connecting to the instance.
    member reason : ::String, "Reason"

    # Reserved for future use.
    member details : ::String, "Details"

    # Reserved for future use.
    member output_url : AWS::SSM::SessionManagerOutputUrl, "OutputUrl"

    # The maximum duration of a session before it terminates.
    member max_session_duration : ::String, "MaxSessionDuration"

    # `Standard` access type is the default for Session Manager sessions.
    # `JustInTime` is the access type for [Just-in-time node
    # access](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-just-in-time-node-access.html).
    member access_type : (AWS::SSM::AccessType | ::String), "AccessType", converter: AWS::SSM::Converters::AccessType

    define_shape_methods
  end

  # Describes a filter for Session Manager information.
  class SessionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the filter.
    member key : (AWS::SSM::SessionFilterKey | ::String), "key", converter: AWS::SSM::Converters::SessionFilterKey, required: true

    # **Required.**
    # The filter value. Valid values for each filter key are as follows:
    #
    # - InvokedAfter: Specify a timestamp to limit your results. For
    #   example, specify 2024-08-29T00:00:00Z to see sessions that started
    #   August 29, 2024, and later.
    # - InvokedBefore: Specify a timestamp to limit your results. For
    #   example, specify 2024-08-29T00:00:00Z to see sessions that started
    #   before August 29, 2024.
    # - Target: Specify a managed node to which session connections have
    #   been made.
    # - Owner: Specify an Amazon Web Services user to see a list of sessions
    #   started by that user.
    # - Status: Specify a valid session status to see a list of all sessions
    #   with that status. Status values you can specify include: Connected
    # - Connecting
    # - Disconnected
    # - Terminated
    # - Terminating
    # - Failed
    #
    # SessionId: Specify a session ID to return details about the session.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::SessionFilterKey, SessionFilterKey,
    {InvokedAfter, "InvokedAfter", ""},
    {InvokedBefore, "InvokedBefore", ""},
    {TargetId, "Target", ""},
    {Owner, "Owner", ""},
    {Status, "Status", ""},
    {SessionId, "SessionId", ""},
    {AccessType, "AccessType", ""},
  )

  # Reserved for future use.
  class SessionManagerOutputUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Reserved for future use.
    member s3_output_url : ::String, "S3OutputUrl"

    # Reserved for future use.
    member cloud_watch_output_url : ::String, "CloudWatchOutputUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::SessionState, SessionState,
    {Active, "Active", ""},
    {History, "History", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::SessionStatus, SessionStatus,
    {Connected, "Connected", ""},
    {Connecting, "Connecting", ""},
    {Disconnected, "Disconnected", ""},
    {Terminated, "Terminated", ""},
    {Terminating, "Terminating", ""},
    {Failed, "Failed", ""},
  )

  # The number of managed nodes found for each patch severity level defined
  # in the request filter.
  class SeveritySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of resources or compliance items that have a severity
    # level of `Critical`. Critical severity is determined by the
    # organization that published the compliance items.
    member critical_count : ::Int32, "CriticalCount", default: 0

    # The total number of resources or compliance items that have a severity
    # level of high. High severity is determined by the organization that
    # published the compliance items.
    member high_count : ::Int32, "HighCount", default: 0

    # The total number of resources or compliance items that have a severity
    # level of medium. Medium severity is determined by the organization
    # that published the compliance items.
    member medium_count : ::Int32, "MediumCount", default: 0

    # The total number of resources or compliance items that have a severity
    # level of low. Low severity is determined by the organization that
    # published the compliance items.
    member low_count : ::Int32, "LowCount", default: 0

    # The total number of resources or compliance items that have a severity
    # level of informational. Informational severity is determined by the
    # organization that published the compliance items.
    member informational_count : ::Int32, "InformationalCount", default: 0

    # The total number of resources or compliance items that have a severity
    # level of unspecified. Unspecified severity is determined by the
    # organization that published the compliance items.
    member unspecified_count : ::Int32, "UnspecifiedCount", default: 0

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::SignalType, SignalType,
    {Approve, "Approve", ""},
    {Reject, "Reject", ""},
    {StartStep, "StartStep", ""},
    {StopStep, "StopStep", ""},
    {Resume, "Resume", ""},
    {Revoke, "Revoke", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::SourceType, SourceType,
    {AwsEc2Instance, "AWS::EC2::Instance", ""},
    {AwsIotThing, "AWS::IoT::Thing", ""},
    {AwsSsmManagedinstance, "AWS::SSM::ManagedInstance", ""},
    {AzureInstance, "Microsoft.Compute/virtualMachines", ""},
    {GcpInstance, "compute.googleapis.com/Instance", ""},
  )

  class StartAccessRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A brief description explaining why you are requesting access to the
    # node.
    member reason : ::String, "Reason", required: true

    # **Required.**
    # The node you are requesting access to.
    member targets : ::Array(AWS::SSM::Target), "Targets", required: true

    # Key-value pairs of metadata you want to assign to the access request.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    define_shape_methods
  end

  class StartAccessRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the access request.
    member access_request_id : ::String, "AccessRequestId"

    define_shape_methods
  end

  class StartAssociationsOnceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The association IDs that you want to run immediately and only one
    # time.
    member association_ids : ::Array(::String), "AssociationIds", required: true

    define_shape_methods
  end

  class StartAssociationsOnceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartAutomationExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the SSM document to run. This can be a public document or
    # a custom document. To run a shared document belonging to another
    # account, specify the document ARN. For more information about how to
    # use shared documents, see [Sharing SSM
    # documents](https://docs.aws.amazon.com/systems-manager/latest/userguide/documents-ssm-sharing.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member document_name : ::String, "DocumentName", required: true

    # The version of the Automation runbook to use for this execution.
    member document_version : ::String, "DocumentVersion"

    # A key-value map of execution parameters, which match the declared
    # parameters in the Automation runbook.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # User-provided idempotency token. The token must be unique, is case
    # insensitive, enforces the UUID format, and can't be reused.
    member client_token : ::String, "ClientToken"

    # The execution mode of the automation. Valid modes include the
    # following: Auto and Interactive. The default mode is Auto.
    member mode : (AWS::SSM::ExecutionMode | ::String), "Mode", converter: AWS::SSM::Converters::ExecutionMode

    # The name of the parameter used as the target resource for the
    # rate-controlled execution. Required if you specify targets.
    member target_parameter_name : ::String, "TargetParameterName"

    # A key-value mapping to target resources. Required if you specify
    # TargetParameterName.
    #
    # If both this parameter and the `TargetLocation:Targets` parameter are
    # supplied, `TargetLocation:Targets` takes precedence.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # A key-value mapping of document parameters to target resources. Both
    # Targets and TargetMaps can't be specified together.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    # The maximum number of targets allowed to run this task in parallel.
    # You can specify a number, such as 10, or a percentage, such as 10%.
    # The default value is `10`.
    #
    # If both this parameter and the `TargetLocation:TargetsMaxConcurrency`
    # are supplied, `TargetLocation:TargetsMaxConcurrency` takes precedence.
    member max_concurrency : ::String, "MaxConcurrency"

    # The number of errors that are allowed before the system stops running
    # the automation on additional targets. You can specify either an
    # absolute number of errors, for example 10, or a percentage of the
    # target set, for example 10%. If you specify 3, for example, the system
    # stops running the automation when the fourth error is received. If you
    # specify 0, then the system stops running the automation on additional
    # targets after the first error result is returned. If you run an
    # automation on 50 resources and set max-errors to 10%, then the system
    # stops running the automation on additional targets when the sixth
    # error is received.
    #
    # Executions that are already running an automation when max-errors is
    # reached are allowed to complete, but some of these executions may fail
    # as well. If you need to ensure that there won't be more than
    # max-errors failed executions, set max-concurrency to 1 so the
    # executions proceed one at a time.
    #
    # If this parameter and the `TargetLocation:TargetsMaxErrors` parameter
    # are both supplied, `TargetLocation:TargetsMaxErrors` takes precedence.
    member max_errors : ::String, "MaxErrors"

    # A location is a combination of Amazon Web Services Regions and/or
    # Amazon Web Services accounts where you want to run the automation. Use
    # this operation to start an automation in multiple Amazon Web Services
    # Regions and multiple Amazon Web Services accounts. For more
    # information, see [Running automations in multiple Amazon Web Services
    # Regions and
    # accounts](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-automation-multiple-accounts-and-regions.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member target_locations : ::Array(AWS::SSM::TargetLocation), "TargetLocations"

    # Optional metadata that you assign to a resource. You can specify a
    # maximum of five tags for an automation. Tags enable you to categorize
    # a resource in different ways, such as by purpose, owner, or
    # environment. For example, you might want to tag an automation to
    # identify an environment or operating system. In this case, you could
    # specify the following key-value pairs:
    #
    # - `Key=environment,Value=test`
    # - `Key=OS,Value=Windows`
    #
    # **Note:**
    #
    # The `Array Members` maximum value is reported as 1000. This number
    # includes capacity reserved for internal operations. When calling the
    # `StartAutomationExecution` action, you can specify a maximum of 5
    # tags. You can, however, use the AddTagsToResource action to add up to
    # a total of 50 tags to an existing automation configuration.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    # The CloudWatch alarm you want to apply to your automation.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    # Specify a publicly accessible URL for a file that contains the
    # `TargetLocations` body. Currently, only files in presigned Amazon S3
    # buckets are supported.
    member target_locations_url : ::String, "TargetLocationsURL"

    define_shape_methods
  end

  class StartAutomationExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of a newly scheduled automation execution.
    member automation_execution_id : ::String, "AutomationExecutionId"

    define_shape_methods
  end

  class StartChangeRequestExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time specified in the change request to run the
    # Automation runbooks.
    #
    # **Note:**
    #
    # The Automation runbooks specified for the runbook workflow can't run
    # until all required approvals for the change request have been
    # received.
    member scheduled_time : ::Time, "ScheduledTime", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # The name of the change template document to run during the runbook
    # workflow.
    member document_name : ::String, "DocumentName", required: true

    # The version of the change template document to run during the runbook
    # workflow.
    member document_version : ::String, "DocumentVersion"

    # A key-value map of parameters that match the declared parameters in
    # the change template document.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # The name of the change request associated with the runbook workflow to
    # be run.
    member change_request_name : ::String, "ChangeRequestName"

    # The user-provided idempotency token. The token must be unique, is case
    # insensitive, enforces the UUID format, and can't be reused.
    member client_token : ::String, "ClientToken"

    # Indicates whether the change request can be approved automatically
    # without the need for manual approvals.
    #
    # If `AutoApprovable` is enabled in a change template, then setting
    # `AutoApprove` to `true` in `StartChangeRequestExecution` creates a
    # change request that bypasses approver review.
    #
    # **Note:**
    #
    # Change Calendar restrictions are not bypassed in this scenario. If the
    # state of an associated calendar is `CLOSED`, change freeze approvers
    # must still grant permission for this change request to run. If they
    # don't, the change won't be processed until the calendar state is again
    # `OPEN`.
    member auto_approve : ::Bool, "AutoApprove"

    # **Required.**
    # Information about the Automation runbooks that are run during the
    # runbook workflow.
    #
    # **Note:**
    #
    # The Automation runbooks specified for the runbook workflow can't run
    # until all required approvals for the change request have been
    # received.
    member runbooks : ::Array(AWS::SSM::Runbook), "Runbooks", required: true

    # Optional metadata that you assign to a resource. You can specify a
    # maximum of five tags for a change request. Tags enable you to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment. For example, you might want to tag a change request to
    # identify an environment or target Amazon Web Services Region. In this
    # case, you could specify the following key-value pairs:
    #
    # - `Key=Environment,Value=Production`
    # - `Key=Region,Value=us-east-2`
    #
    # **Note:**
    #
    # The `Array Members` maximum value is reported as 1000. This number
    # includes capacity reserved for internal operations. When calling the
    # `StartChangeRequestExecution` action, you can specify a maximum of 5
    # tags. You can, however, use the AddTagsToResource action to add up to
    # a total of 50 tags to an existing change request configuration.
    member tags : ::Array(AWS::SSM::Tag), "Tags"

    # The time that the requester expects the runbook workflow related to
    # the change request to complete. The time is an estimate only that the
    # requester provides for reviewers.
    member scheduled_end_time : ::Time, "ScheduledEndTime", converter: AWS::JSON::EpochSecondsConverter

    # User-provided details about the change. If no details are provided,
    # content specified in the **Template information** section of the
    # associated change template is added.
    member change_details : ::String, "ChangeDetails"

    define_shape_methods
  end

  class StartChangeRequestExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of a runbook workflow operation. (A runbook workflow is
    # a type of Automation operation.)
    member automation_execution_id : ::String, "AutomationExecutionId"

    define_shape_methods
  end

  class StartExecutionPreviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Automation runbook to run. The result of the execution
    # preview indicates what the impact would be of running this runbook.
    member document_name : ::String, "DocumentName", required: true

    # The version of the Automation runbook to run. The default value is
    # `$DEFAULT`.
    member document_version : ::String, "DocumentVersion"

    # Information about the inputs that can be specified for the preview
    # operation.
    member execution_inputs : AWS::SSM::ExecutionInputs::Type, "ExecutionInputs", converter: AWS::SSM::ExecutionInputs

    define_shape_methods
  end

  class StartExecutionPreviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the execution preview generated by the system.
    member execution_preview_id : ::String, "ExecutionPreviewId"

    define_shape_methods
  end

  class StartSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The managed node to connect to for the session.
    member target : ::String, "Target", required: true

    # The name of the SSM document you want to use to define the type of
    # session, input parameters, or preferences for the session. For
    # example, `SSM-SessionManagerRunShell`. You can call the GetDocument
    # API to verify the document exists before attempting to start a
    # session. If no document name is provided, a shell to the managed node
    # is launched by default. For more information, see [Start a
    # session](https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-working-with-sessions-start.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member document_name : ::String, "DocumentName"

    # The reason for connecting to the instance. This value is included in
    # the details for the Amazon CloudWatch Events event created when you
    # start the session.
    member reason : ::String, "Reason"

    # The values you want to specify for the parameters defined in the
    # Session document. For more information about these parameters, see
    # [Create a Session Manager preferences
    # document](https://docs.aws.amazon.com/systems-manager/latest/userguide/getting-started-create-preferences-cli.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    define_shape_methods
  end

  class StartSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the session.
    member session_id : ::String, "SessionId"

    # An encrypted token value containing session and caller information.
    # This token is used to authenticate the connection to the managed node,
    # and is valid only long enough to ensure the connection is successful.
    # Never share your session's token.
    member token_value : ::String, "TokenValue"

    # A URL back to SSM Agent on the managed node that the Session Manager
    # client uses to send commands and receive output from the node. Format:
    # `wss://ssmmessages.region.amazonaws.com/v1/data-channel/session-id?stream=(input|output)`
    #
    # **region** represents the Region identifier for an 						Amazon Web
    # Services Region supported by Amazon Web Services Systems Manager, such
    # as `us-east-2` for the US East (Ohio) Region. 						For a list of
    # supported **region** values, see the **Region** column in [Systems
    # Manager service
    # endpoints](https://docs.aws.amazon.com/general/latest/gr/ssm.html#ssm_region)
    # in the *Amazon Web Services General Reference*.
    #
    # **session-id** represents the ID of a Session Manager session, such as
    # `1a2b3c4dEXAMPLE`.
    member stream_url : ::String, "StreamUrl"

    define_shape_methods
  end

  struct StatusUnchangedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The updated status is the same as the current status.
  class StatusUnchanged < ServiceError
    json_error StatusUnchangedPayload
  end

  # Detailed information about an the execution state of an Automation step.
  class StepExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of this execution step.
    member step_name : ::String, "StepName"

    # The action this step performs. The action determines the behavior of
    # the step.
    member action : ::String, "Action"

    # The timeout seconds of the step.
    member timeout_seconds : ::Int64, "TimeoutSeconds"

    # The action to take if the step fails. The default value is `Abort`.
    member on_failure : ::String, "OnFailure"

    # The maximum number of tries to run the action of the step. The default
    # value is `1`.
    member max_attempts : ::Int32, "MaxAttempts"

    # If a step has begun execution, this contains the time the step
    # started. If the step is in Pending status, this field isn't populated.
    member execution_start_time : ::Time, "ExecutionStartTime", converter: AWS::JSON::EpochSecondsConverter

    # If a step has finished execution, this contains the time the execution
    # ended. If the step hasn't yet concluded, this field isn't populated.
    member execution_end_time : ::Time, "ExecutionEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The execution status for this step.
    member step_status : (AWS::SSM::AutomationExecutionStatus | ::String), "StepStatus", converter: AWS::SSM::Converters::AutomationExecutionStatus

    # The response code returned by the execution of the step.
    member response_code : ::String, "ResponseCode"

    # Fully-resolved values passed into the step before execution.
    member inputs : ::Hash(::String, ::String), "Inputs"

    # Returned values from the execution of the step.
    member outputs : ::Hash(::String, ::Array(::String)), "Outputs"

    # A message associated with the response code for an execution.
    member response : ::String, "Response"

    # If a step failed, this message explains why the execution failed.
    member failure_message : ::String, "FailureMessage"

    # A message that describes a non-critical issue that occurred during the
    # step execution. Present only if the step status includes a warning.
    member warning_message : ::String, "WarningMessage"

    # Information about the Automation failure.
    member failure_details : AWS::SSM::FailureDetails, "FailureDetails"

    # The unique ID of a step execution.
    member step_execution_id : ::String, "StepExecutionId"

    # A user-specified list of parameters to override when running a step.
    member overridden_parameters : ::Hash(::String, ::Array(::String)), "OverriddenParameters"

    # The flag which can be used to end automation no matter whether the
    # step succeeds or fails.
    member is_end : ::Bool, "IsEnd"

    # The next step after the step succeeds.
    member next_step : ::String, "NextStep"

    # The flag which can be used to help decide whether the failure of
    # current step leads to the Automation failure.
    member is_critical : ::Bool, "IsCritical"

    # Strategies used when step fails, we support Continue and Abort. Abort
    # will fail the automation when the step fails. Continue will ignore the
    # failure of current step and allow automation to run the next step.
    # With conditional branching, we add step:stepName to support the
    # automation to go to another specific step.
    member valid_next_steps : ::Array(::String), "ValidNextSteps"

    # The targets for the step execution.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The combination of Amazon Web Services Regions and Amazon Web Services
    # accounts targeted by the current Automation execution.
    member target_location : AWS::SSM::TargetLocation, "TargetLocation"

    # The CloudWatch alarms that were invoked by the automation.
    member triggered_alarms : ::Array(AWS::SSM::AlarmStateInformation), "TriggeredAlarms"

    # Information about the parent step.
    member parent_step_details : AWS::SSM::ParentStepDetails, "ParentStepDetails"

    define_shape_methods
  end

  # A filter to limit the amount of step execution information returned by
  # the call.
  class StepExecutionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One or more keys to limit the results.
    member key : (AWS::SSM::StepExecutionFilterKey | ::String), "Key", converter: AWS::SSM::Converters::StepExecutionFilterKey, required: true

    # **Required.**
    # The values of the filter key.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::StepExecutionFilterKey, StepExecutionFilterKey,
    {StartTimeBefore, "StartTimeBefore", ""},
    {StartTimeAfter, "StartTimeAfter", ""},
    {StepExecutionStatus, "StepExecutionStatus", ""},
    {StepExecutionId, "StepExecutionId", ""},
    {StepName, "StepName", ""},
    {Action, "Action", ""},
    {ParentStepExecutionId, "ParentStepExecutionId", ""},
    {ParentStepIteration, "ParentStepIteration", ""},
    {ParentStepIteratorValue, "ParentStepIteratorValue", ""},
  )

  class StopAutomationExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The execution ID of the Automation to stop.
    member automation_execution_id : ::String, "AutomationExecutionId", required: true

    # The stop request type. Valid types include the following: Cancel and
    # Complete. The default type is Cancel.
    member type_ : (AWS::SSM::StopType | ::String), "Type", converter: AWS::SSM::Converters::StopType

    define_shape_methods
  end

  class StopAutomationExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::StopType, StopType,
    {Complete, "Complete", ""},
    {Cancel, "Cancel", ""},
  )

  struct SubTypeCountLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The sub-type count exceeded the limit for the inventory type.
  class SubTypeCountLimitExceededException < ServiceError
    json_error SubTypeCountLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Metadata that you assign to your Amazon Web Services resources. Tags
  # enable you to categorize your resources in different ways, for example,
  # by purpose, owner, or environment. In Amazon Web Services Systems
  # Manager, you can apply tags to Systems Manager documents (SSM
  # documents), managed nodes, maintenance windows, parameters, patch
  # baselines, OpsItems, and OpsMetadata.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # An array of search criteria that targets managed nodes using a key-value
  # pair that you specify.
  #
  # **Note:**
  #
  # One or more targets must be specified for maintenance window Run
  # Command-type tasks. Depending on the task, targets are optional for
  # other maintenance window task types (Automation, Lambda, and Step
  # Functions). For more information about running tasks that don't specify
  # targets, see [Registering maintenance window tasks without
  # targets](https://docs.aws.amazon.com/systems-manager/latest/userguide/maintenance-windows-targetless-tasks.html)
  # in the *Amazon Web Services Systems Manager User Guide*.
  #
  # Supported formats include the following.
  #
  # **For all Systems Manager tools:**
  #
  # - `Key=tag-key,Values=tag-value-1,tag-value-2`
  #
  # **For Automation and Change Manager:**
  #
  # - `Key=tag:tag-key,Values=tag-value`
  # - `Key=ResourceGroup,Values=resource-group-name`
  # - `Key=ParameterValues,Values=value-1,value-2,value-3`
  # - To target all instances in the Amazon Web Services Region:
  #   `Key=AWS::EC2::Instance,Values=*`
  # - `Key=InstanceIds,Values=*`
  #
  # Automation only, to target Microsoft Azure or Google Cloud Platform
  # (GCP) resources:
  #
  # - `Key=CloudConnector,Values=cloud-connector-id`
  # - `Key=CloudConnector,Values={"CloudConnectorId":"cloud-connector-id","SsmManagedNodeFilter":"MANAGED","CloudProviderRegions":["eastus"]}`
  #
  # Instead of `CloudConnector`, you can use `AzureCloudConnector` or
  # `GcpCloudConnector` for a cloud connector to that provider. You must
  # specify exactly one value. A cloud connector ID alone targets every
  # running virtual machine (VM) in the cloud connector's scope. In the JSON
  # value, `CloudConnectorId` is required, and the following optional keys
  # narrow that scope:
  #
  # - For both providers: `SsmManagedNodeFilter`, which filters VMs by
  #   whether they are Systems Manager managed nodes.
  # - For Microsoft Azure: `CloudProviderRegions`, `AzureSubscriptions`,
  #   `AzureResourceGroups`, `AzureTag`, `AzureVmPowerStates`, and
  #   `AzureResourceType`.
  # - For GCP: `Zones`, `GcpProjects`, `IncludesLabels`, `ExcludesLabels`,
  #   `GcpInstanceStates`, `OsPolicyComplianceFilter`,
  #   `OsPolicyOrchestratorName`, `OsPolicyOrchestratorId`, and
  #   `GcpAssetType`.
  #
  # For descriptions, valid values, and defaults of these keys, see [Cloud
  # Connector target
  # reference](https://docs.aws.amazon.com/systems-manager/latest/userguide/automation-cloud-connector-target.html)
  # in the *Amazon Web Services Systems Manager User Guide*.
  #
  # **For Run Command and Maintenance Windows:**
  #
  # - `Key=InstanceIds,Values=instance-id-1,instance-id-2,instance-id-3`
  # - `Key=tag:tag-key,Values=tag-value-1,tag-value-2`
  # - `Key=resource-groups:Name,Values=resource-group-name`
  # - Additionally, Maintenance Windows support targeting resource types:
  #   `Key=resource-groups:ResourceTypeFilters,Values=resource-type-1,resource-type-2`
  #
  # **For State Manager:**
  #
  # - `Key=InstanceIds,Values=instance-id-1,instance-id-2,instance-id-3`
  # - `Key=tag:tag-key,Values=tag-value-1,tag-value-2`
  # - To target all instances in the Amazon Web Services Region:
  #   `Key=InstanceIds,Values=*`
  #
  # For associations that run an Automation runbook, to target Microsoft
  # Azure or Google Cloud Platform (GCP) resources:
  #
  # - `Key=CloudConnector,Values=cloud-connector-id`
  # - `Key=CloudConnector,Values={"CloudConnectorId":"cloud-connector-id","SsmManagedNodeFilter":"UNMANAGED"}`
  #
  # Supported JSON keys: `CloudConnectorId` (required),
  # `SsmManagedNodeFilter`, and `CloudProviderRegions`.
  #
  # For more information about how to send commands that target managed
  # nodes using `Key,Value` parameters, see [Targeting multiple managed
  # nodes](https://docs.aws.amazon.com/systems-manager/latest/userguide/send-commands-multiple.html#send-commands-targeting)
  # in the *Amazon Web Services Systems Manager User Guide*.
  class Target
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # User-defined criteria for sending commands that target managed nodes
    # that meet the criteria.
    member key : ::String, "Key"

    # User-defined criteria that maps to `Key`. For example, if you
    # specified `tag:ServerRole`, you could specify `value:WebServer` to run
    # a command on instances that include EC2 tags of
    # `ServerRole,WebServer`.
    #
    # Depending on the type of target, the maximum number of values for a
    # key might be lower than the global maximum of 50.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  struct TargetInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You specified the `Safe` option for the
  # DeregisterTargetFromMaintenanceWindow operation, but the target is still
  # referenced in a task.
  class TargetInUseException < ServiceError
    json_error TargetInUseExceptionPayload, message: message, message_key: "Message"
  end

  # The combination of Amazon Web Services Regions and Amazon Web Services
  # accounts targeted by the current Automation execution.
  class TargetLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services accounts targeted by the current Automation
    # execution.
    member accounts : ::Array(::String), "Accounts"

    # The Amazon Web Services Regions targeted by the current Automation
    # execution.
    member regions : ::Array(::String), "Regions"

    # The maximum number of Amazon Web Services Regions and Amazon Web
    # Services accounts allowed to run the Automation concurrently.
    # `TargetLocationMaxConcurrency` has a default value of 1.
    member target_location_max_concurrency : ::String, "TargetLocationMaxConcurrency"

    # The maximum number of errors allowed before the system stops queueing
    # additional Automation executions for the currently running Automation.
    # `TargetLocationMaxErrors` has a default value of 0.
    member target_location_max_errors : ::String, "TargetLocationMaxErrors"

    # The Automation execution role used by the currently running
    # Automation. If not specified, the default value is
    # `AWS-SystemsManager-AutomationExecutionRole`.
    member execution_role_name : ::String, "ExecutionRoleName"

    member target_location_alarm_configuration : AWS::SSM::AlarmConfiguration, "TargetLocationAlarmConfiguration"

    # Indicates whether to include child organizational units (OUs) that are
    # children of the targeted OUs. The default is `false`.
    member include_child_organization_units : ::Bool, "IncludeChildOrganizationUnits", default: false

    # Amazon Web Services accounts or organizational units to exclude as
    # expanded targets.
    member exclude_accounts : ::Array(::String), "ExcludeAccounts"

    # A list of key-value mappings to target resources. If you specify
    # values for this data type, you must also specify a value for
    # `TargetParameterName`.
    #
    # This `Targets` parameter takes precedence over the
    # `StartAutomationExecution:Targets` parameter if both are supplied.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The maximum number of targets allowed to run this task in parallel.
    # This `TargetsMaxConcurrency` takes precedence over the
    # `StartAutomationExecution:MaxConcurrency` parameter if both are
    # supplied.
    member targets_max_concurrency : ::String, "TargetsMaxConcurrency"

    # The maximum number of errors that are allowed before the system stops
    # running the automation on additional targets. This `TargetsMaxErrors`
    # parameter takes precedence over the
    # `StartAutomationExecution:MaxErrors` parameter if both are supplied.
    member targets_max_errors : ::String, "TargetsMaxErrors"

    define_shape_methods
  end

  struct TargetNotConnectedPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified target managed node for the session isn't fully configured
  # for use with Session Manager. For more information, see [Setting up
  # Session
  # Manager](https://docs.aws.amazon.com/systems-manager/latest/userguide/session-manager-getting-started.html)
  # in the *Amazon Web Services Systems Manager User Guide*. This error is
  # also returned if you attempt to start a session on a managed node that
  # is located in a different account or Region
  class TargetNotConnected < ServiceError
    json_error TargetNotConnectedPayload, message: message, message_key: "Message"
  end

  # Information about the resources that would be included in the actual
  # runbook execution, if it were to be run.
  class TargetPreview
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of resources of a certain type included in an execution
    # preview.
    member count : ::Int32, "Count", default: 0

    # A type of resource that was included in the execution preview.
    member target_type : ::String, "TargetType"

    define_shape_methods
  end

  # The number of targets in a rate control execution, and the status of the
  # child executions that it started for those targets.
  class TargetsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of targets in the rate control execution.
    member total_count : ::Int32, "TotalCount", default: 0

    # The number of child executions that started.
    member started_count : ::Int32, "StartedCount", default: 0

    # The number of child executions that finished, whether they succeeded
    # or failed.
    member completed_count : ::Int32, "CompletedCount", default: 0

    # The number of child executions that succeeded.
    member successful_count : ::Int32, "SuccessfulCount", default: 0

    # The number of child executions that failed, timed out, or were
    # canceled.
    member failed_count : ::Int32, "FailedCount", default: 0

    define_shape_methods
  end

  class TerminateSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the session to terminate.
    member session_id : ::String, "SessionId", required: true

    define_shape_methods
  end

  class TerminateSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the session that has been terminated.
    member session_id : ::String, "SessionId"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # The quota code recognized by the Amazon Web Services Service Quotas
    # service.
    member quota_code : ::String, "QuotaCode"

    # The code for the Amazon Web Services service that owns the quota.
    member service_code : ::String, "ServiceCode"

    define_shape_methods
  end

  # The request or operation couldn't be performed because the service is
  # throttling requests.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct TooManyTagsErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The `Targets` parameter includes too many tags. Remove one or more tags
  # and try the command again.
  class TooManyTagsError < ServiceError
    json_error TooManyTagsErrorPayload
  end

  struct TooManyUpdatesPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There are concurrent updates for a resource that supports one update at
  # a time.
  class TooManyUpdates < ServiceError
    json_error TooManyUpdatesPayload, message: message, message_key: "Message"
  end

  struct TotalSizeLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The size of inventory data has exceeded the total size limit for the
  # resource.
  class TotalSizeLimitExceededException < ServiceError
    json_error TotalSizeLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class UnlabelParameterVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter from which you want to delete one or more
    # labels.
    #
    # **Note:**
    #
    # You can't enter the Amazon Resource Name (ARN) for a parameter, only
    # the parameter name itself.
    member name : ::String, "Name", required: true

    # **Required.**
    # The specific version of the parameter which you want to delete one or
    # more labels from. If it isn't present, the call will fail.
    member parameter_version : ::Int64, "ParameterVersion", required: true

    # **Required.**
    # One or more labels to delete from the specified parameter version.
    member labels : ::Array(::String), "Labels", required: true

    define_shape_methods
  end

  class UnlabelParameterVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all labels deleted from the parameter.
    member removed_labels : ::Array(::String), "RemovedLabels"

    # The labels that aren't attached to the given parameter version.
    member invalid_labels : ::Array(::String), "InvalidLabels"

    define_shape_methods
  end

  struct UnsupportedCalendarExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The calendar entry contained in the specified SSM document isn't
  # supported.
  class UnsupportedCalendarException < ServiceError
    json_error UnsupportedCalendarExceptionPayload, message: message, message_key: "Message"
  end

  struct UnsupportedFeatureRequiredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Patching for applications released by Microsoft is only available on EC2
  # instances and advanced instances. To patch applications released by
  # Microsoft on on-premises servers and VMs, you must enable advanced
  # instances. For more information, see [Turning on the advanced-instances
  # tier](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-managedinstances-advanced.html)
  # in the *Amazon Web Services Systems Manager User Guide*.
  class UnsupportedFeatureRequiredException < ServiceError
    json_error UnsupportedFeatureRequiredExceptionPayload, message: message, message_key: "Message"
  end

  struct UnsupportedInventoryItemContextExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member type_name : ::String, "TypeName"

    member message : ::String, "Message"

    define_shape_methods
  end

  # The `Context` attribute that you specified for the `InventoryItem` isn't
  # allowed for this inventory type. You can only use the `Context`
  # attribute with inventory types like `AWS:ComplianceItem`.
  class UnsupportedInventoryItemContextException < ServiceError
    json_error UnsupportedInventoryItemContextExceptionPayload, message: message, message_key: "Message"
  end

  struct UnsupportedInventorySchemaVersionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Inventory item type schema version has to match supported versions in
  # the service. Check output of GetInventorySchema to see the available
  # schema version for each type.
  class UnsupportedInventorySchemaVersionException < ServiceError
    json_error UnsupportedInventorySchemaVersionExceptionPayload, message: message, message_key: "Message"
  end

  struct UnsupportedOperatingSystemPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operating systems you specified isn't supported, or the operation
  # isn't supported for the operating system.
  class UnsupportedOperatingSystem < ServiceError
    json_error UnsupportedOperatingSystemPayload, message: message, message_key: "Message"
  end

  struct UnsupportedOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This operation is not supported for the current account. You must first
  # enable the Systems Manager integrated experience in your account.
  class UnsupportedOperationException < ServiceError
    json_error UnsupportedOperationExceptionPayload, message: message, message_key: "Message"
  end

  struct UnsupportedParameterTypePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The parameter type isn't supported.
  class UnsupportedParameterType < ServiceError
    json_error UnsupportedParameterTypePayload, message: message, message_key: "message"
  end

  struct UnsupportedPlatformTypePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The document doesn't support the platform type of the given managed node
  # IDs. For example, you sent an document for a Windows managed node to a
  # Linux node.
  class UnsupportedPlatformType < ServiceError
    json_error UnsupportedPlatformTypePayload, message: message, message_key: "Message"
  end

  class UpdateAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the association you want to update.
    member association_id : ::String, "AssociationId", required: true

    # The parameters you want to update for the association. If you create a
    # parameter using Parameter Store, a tool in Amazon Web Services Systems
    # Manager, you can reference the parameter using
    # `{{ssm:parameter-name}}`.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    # The document version you want update for the association.
    #
    # **Important:**
    #
    # State Manager doesn't support running associations that use a new
    # version of a document if that document is shared from another account.
    # State Manager always runs the `default` version of a document if
    # shared from another account, even though the Systems Manager console
    # shows that a new version was processed. If you want to run an
    # association using a new version of a document shared form another
    # account, you must set the document version to `default`.
    member document_version : ::String, "DocumentVersion"

    # The cron expression used to schedule the association that you want to
    # update.
    member schedule_expression : ::String, "ScheduleExpression"

    # An S3 bucket where you want to store the results of this request.
    member output_location : AWS::SSM::InstanceAssociationOutputLocation, "OutputLocation"

    # The name of the SSM Command document or Automation runbook that
    # contains the configuration information for the managed node.
    #
    # You can specify Amazon Web Services-predefined documents, documents
    # you created, or a document that is shared with you from another
    # account.
    #
    # For Systems Manager document (SSM document) that are shared with you
    # from other Amazon Web Services accounts, you must specify the complete
    # SSM document ARN, in the following format:
    #
    # `arn:aws:ssm:region:account-id:document/document-name`
    #
    # For example:
    #
    # `arn:aws:ssm:us-east-2:12345678912:document/My-Shared-Document`
    #
    # For Amazon Web Services-predefined documents and SSM documents you
    # created in your account, you only need to specify the document name.
    # For example, `AWS-ApplyPatchBaseline` or `My-Document`.
    member name : ::String, "Name"

    # The targets of the association.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The name of the association that you want to update.
    member association_name : ::String, "AssociationName"

    # This parameter is provided for concurrency control purposes. You must
    # specify the latest association version in the service. If you want to
    # ensure that this request succeeds, either specify `$LATEST`, or omit
    # this parameter.
    member association_version : ::String, "AssociationVersion"

    # Choose the parameter that will define how your automation will branch
    # out. This target is required for associations that use an Automation
    # runbook and target resources by using rate controls. Automation is a
    # tool in Amazon Web Services Systems Manager.
    member automation_target_parameter_name : ::String, "AutomationTargetParameterName"

    # The number of errors that are allowed before the system stops sending
    # requests to run the association on additional targets. You can specify
    # either an absolute number of errors, for example 10, or a percentage
    # of the target set, for example 10%. If you specify 3, for example, the
    # system stops sending requests when the fourth error is received. If
    # you specify 0, then the system stops sending requests after the first
    # error is returned. If you run an association on 50 managed nodes and
    # set `MaxError` to 10%, then the system stops sending the request when
    # the sixth error is received.
    #
    # Executions that are already running an association when `MaxErrors` is
    # reached are allowed to complete, but some of these executions may fail
    # as well. If you need to ensure that there won't be more than
    # max-errors failed executions, set `MaxConcurrency` to 1 so that
    # executions proceed one at a time.
    member max_errors : ::String, "MaxErrors"

    # The maximum number of targets allowed to run the association at the
    # same time. You can specify a number, for example 10, or a percentage
    # of the target set, for example 10%. The default value is 100%, which
    # means all targets run the association at the same time.
    #
    # If a new managed node starts and attempts to run an association while
    # Systems Manager is running `MaxConcurrency` associations, the
    # association is allowed to run. During the next association interval,
    # the new managed node will process its association within the limit
    # specified for `MaxConcurrency`.
    member max_concurrency : ::String, "MaxConcurrency"

    # The severity level to assign to the association.
    member compliance_severity : (AWS::SSM::AssociationComplianceSeverity | ::String), "ComplianceSeverity", converter: AWS::SSM::Converters::AssociationComplianceSeverity

    # The mode for generating association compliance. You can specify `AUTO`
    # or `MANUAL`. In `AUTO` mode, the system uses the status of the
    # association execution to determine the compliance status. If the
    # association execution runs successfully, then the association is
    # `COMPLIANT`. If the association execution doesn't run successfully,
    # the association is `NON-COMPLIANT`.
    #
    # In `MANUAL` mode, you must specify the `AssociationId` as a parameter
    # for the PutComplianceItems API operation. In this case, compliance
    # data isn't managed by State Manager, a tool in Amazon Web Services
    # Systems Manager. It is managed by your direct call to the
    # PutComplianceItems API operation.
    #
    # By default, all associations use `AUTO` mode.
    member sync_compliance : (AWS::SSM::AssociationSyncCompliance | ::String), "SyncCompliance", converter: AWS::SSM::Converters::AssociationSyncCompliance

    # By default, when you update an association, the system runs it
    # immediately after it is updated and then according to the schedule you
    # specified. Specify `true` for `ApplyOnlyAtCronInterval` if you want
    # the association to run only according to the schedule you specified.
    #
    # If you chose this option when you created an association and later you
    # edit that association or you make changes to the Automation runbook or
    # SSM document on which that association is based, State Manager applies
    # the association at the next specified cron interval. For example, if
    # you chose the `Latest` version of an SSM document when you created an
    # association and you edit the association by choosing a different
    # document version on the Documents page, State Manager applies the
    # association at the next specified cron interval if you previously set
    # `ApplyOnlyAtCronInterval` to `true`. If this option wasn't selected,
    # State Manager immediately runs the association.
    #
    # For more information, see [Understanding when associations are applied
    # to
    # resources](https://docs.aws.amazon.com/systems-manager/latest/userguide/state-manager-about.html#state-manager-about-scheduling)
    # and [About target updates with Automation
    # runbooks](https://docs.aws.amazon.com/systems-manager/latest/userguide/state-manager-about.html#runbook-target-updates)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # This parameter isn't supported for rate expressions.
    #
    # You can reset this parameter. To do so, specify the
    # `no-apply-only-at-cron-interval` parameter when you update the
    # association from the command line. This parameter forces the
    # association to run immediately after updating it and according to the
    # interval specified.
    member apply_only_at_cron_interval : ::Bool, "ApplyOnlyAtCronInterval"

    # The names or Amazon Resource Names (ARNs) of the Change Calendar type
    # documents you want to gate your associations under. The associations
    # only run when that change calendar is open. For more information, see
    # [Amazon Web Services Systems Manager Change
    # Calendar](https://docs.aws.amazon.com/systems-manager/latest/userguide/systems-manager-change-calendar)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member calendar_names : ::Array(::String), "CalendarNames"

    # A location is a combination of Amazon Web Services Regions and Amazon
    # Web Services accounts where you want to run the association. Use this
    # action to update an association in multiple Regions and multiple
    # accounts.
    #
    # **Note:**
    #
    # The `TargetLocationAlarmConfiguration` parameter is not supported by
    # State Manager.
    member target_locations : ::Array(AWS::SSM::TargetLocation), "TargetLocations"

    # Number of days to wait after the scheduled day to run an association.
    # For example, if you specified a cron schedule of `cron(0 0 ? * THU#2
    # *)`, you could specify an offset of 3 to run the association each
    # Sunday after the second Thursday of the month. For more information
    # about cron schedules for associations, see [Reference: Cron and rate
    # expressions for Systems
    # Manager](https://docs.aws.amazon.com/systems-manager/latest/userguide/reference-cron-and-rate-expressions.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # **Note:**
    #
    # To use offsets, you must specify the `ApplyOnlyAtCronInterval`
    # parameter. This option tells the system not to run an association
    # immediately after you create it.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # The number of hours the association can run before it is canceled.
    # Duration applies to associations that are currently running, and any
    # pending and in progress commands on all targets. If a target was taken
    # offline for the association to run, it is made available again
    # immediately, without a reboot.
    #
    # The `Duration` parameter applies only when both these conditions are
    # true:
    #
    # - The association for which you specify a duration is cancelable
    #   according to the parameters of the SSM command document or
    #   Automation runbook associated with this execution.
    # - The command specifies the `ApplyOnlyAtCronInterval` parameter, which
    #   means that the association doesn't run immediately after it is
    #   updated, but only according to the specified schedule.
    member duration : ::Int32, "Duration"

    # A key-value mapping of document parameters to target resources. Both
    # Targets and TargetMaps can't be specified together.
    member target_maps : ::Array(::Hash(::String, ::Array(::String))), "TargetMaps"

    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    # A role used by association to take actions on your behalf. State
    # Manager will assume this role and call required APIs when dispatching
    # configurations to nodes. If not specified, [service-linked role for
    # Systems
    # Manager](https://docs.aws.amazon.com/systems-manager/latest/userguide/using-service-linked-roles.html)
    # will be used by default.
    #
    # **Note:**
    #
    # It is recommended that you define a custom IAM role so that you have
    # full control of the permissions that State Manager has when taking
    # actions on your behalf.
    #
    # Service-linked role support in State Manager is being phased out.
    # Associations relying on service-linked role may require updates in the
    # future to continue functioning properly.
    member association_dispatch_assume_role : ::String, "AssociationDispatchAssumeRole"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association_id="
      @association_id.inspect(io)
      io << ", parameters="
      io << "[REDACTED]"
      io << ", document_version="
      @document_version.inspect(io)
      io << ", schedule_expression="
      @schedule_expression.inspect(io)
      io << ", output_location="
      @output_location.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", association_name="
      @association_name.inspect(io)
      io << ", association_version="
      @association_version.inspect(io)
      io << ", automation_target_parameter_name="
      @automation_target_parameter_name.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", compliance_severity="
      @compliance_severity.inspect(io)
      io << ", sync_compliance="
      @sync_compliance.inspect(io)
      io << ", apply_only_at_cron_interval="
      @apply_only_at_cron_interval.inspect(io)
      io << ", calendar_names="
      @calendar_names.inspect(io)
      io << ", target_locations="
      @target_locations.inspect(io)
      io << ", schedule_offset="
      @schedule_offset.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", target_maps="
      @target_maps.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ", association_dispatch_assume_role="
      @association_dispatch_assume_role.inspect(io)
      io << ">"
    end
  end

  class UpdateAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the association that was updated.
    member association_description : AWS::SSM::AssociationDescription, "AssociationDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateAssociationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the SSM document.
    member name : ::String, "Name", required: true

    # **Required.**
    # The managed node ID.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The association status.
    member association_status : AWS::SSM::AssociationStatus, "AssociationStatus", required: true

    define_shape_methods
  end

  class UpdateAssociationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the association.
    member association_description : AWS::SSM::AssociationDescription, "AssociationDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCloudConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cloud connector to update.
    member cloud_connector_id : ::String, "CloudConnectorId", required: true

    # A new friendly name for the cloud connector.
    member display_name : ::String, "DisplayName"

    # The updated configuration details for connecting to the third-party
    # cloud environment.
    member configuration : AWS::SSM::CloudConnectorConfiguration::Type, "Configuration", converter: AWS::SSM::CloudConnectorConfiguration

    # A new description for the cloud connector.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateCloudConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the cloud connector that was updated.
    member cloud_connector_id : ::String, "CloudConnectorId"

    define_shape_methods
  end

  class UpdateDocumentDefaultVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a custom document that you want to set as the default
    # version.
    member name : ::String, "Name", required: true

    # **Required.**
    # The version of a custom document that you want to set as the default
    # version.
    member document_version : ::String, "DocumentVersion", required: true

    define_shape_methods
  end

  class UpdateDocumentDefaultVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of a custom document that you want to set as the
    # default version.
    member description : AWS::SSM::DocumentDefaultVersionDescription, "Description"

    define_shape_methods
  end

  class UpdateDocumentMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the change template for which a version's metadata is to
    # be updated.
    member name : ::String, "Name", required: true

    # The version of a change template in which to update approval metadata.
    member document_version : ::String, "DocumentVersion"

    # **Required.**
    # The change template review details to update.
    member document_reviews : AWS::SSM::DocumentReviews, "DocumentReviews", required: true

    define_shape_methods
  end

  class UpdateDocumentMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A valid JSON or YAML string.
    member content : ::String, "Content", required: true

    # A list of key-value pairs that describe attachments to a version of a
    # document.
    member attachments : ::Array(AWS::SSM::AttachmentsSource), "Attachments"

    # **Required.**
    # The name of the SSM document that you want to update.
    member name : ::String, "Name", required: true

    # The friendly name of the SSM document that you want to update. This
    # value can differ for each version of the document. If you don't
    # specify a value for this parameter in your request, the existing value
    # is applied to the new document version.
    member display_name : ::String, "DisplayName"

    # An optional field specifying the version of the artifact you are
    # updating with the document. For example, 12.6. This value is unique
    # across all versions of a document, and can't be changed.
    member version_name : ::String, "VersionName"

    # The version of the document that you want to update. Currently,
    # Systems Manager supports updating only the latest version of the
    # document. You can specify the version number of the latest version or
    # use the `$LATEST` variable.
    #
    # **Note:**
    #
    # If you change a document version for a State Manager association,
    # Systems Manager immediately runs the association unless you previously
    # specifed the `apply-only-at-cron-interval` parameter.
    member document_version : ::String, "DocumentVersion"

    # Specify the document format for the new document version. The document
    # format can be JSON, YAML, or TEXT. JSON is the default format.
    member document_format : (AWS::SSM::DocumentFormat | ::String), "DocumentFormat", converter: AWS::SSM::Converters::DocumentFormat

    # Specify a new target type for the document.
    member target_type : ::String, "TargetType"

    # The cloud providers that the new document version can run against.
    # Valid values include the following:
    #
    # - `AWS` - The document runs against Amazon Web Services resources.
    # - `Azure` - The document runs against Microsoft Azure resources.
    # - `GCP` - The document runs against Google Cloud resources.
    #
    # If you don't specify a value, the new version uses the cloud providers
    # of the latest version.
    member cloud_providers : ::Array((AWS::SSM::CloudProvider | ::String)), "CloudProviders", converter: ::JSON::ArrayConverter(AWS::SSM::Converters::CloudProvider)

    define_shape_methods
  end

  class UpdateDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the document that was updated.
    member document_description : AWS::SSM::DocumentDescription, "DocumentDescription"

    define_shape_methods
  end

  class UpdateMaintenanceWindowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the maintenance window to update.
    member window_id : ::String, "WindowId", required: true

    # The name of the maintenance window.
    member name : ::String, "Name"

    # An optional description for the update request.
    member description : ::String, "Description"

    # The date and time, in ISO-8601 Extended format, for when you want the
    # maintenance window to become active. `StartDate` allows you to delay
    # activation of the maintenance window until the specified future date.
    #
    # **Note:**
    #
    # When using a rate schedule, if you provide a start date that occurs in
    # the past, the current date and time are used as the start date.
    member start_date : ::String, "StartDate"

    # The date and time, in ISO-8601 Extended format, for when you want the
    # maintenance window to become inactive. `EndDate` allows you to set a
    # date and time in the future when the maintenance window will no longer
    # run.
    member end_date : ::String, "EndDate"

    # The schedule of the maintenance window in the form of a cron or rate
    # expression.
    member schedule : ::String, "Schedule"

    # The time zone that the scheduled maintenance window executions are
    # based on, in Internet Assigned Numbers Authority (IANA) format. For
    # example: "America/Los_Angeles", "UTC", or "Asia/Seoul". For more
    # information, see the [Time Zone
    # Database](https://www.iana.org/time-zones) on the IANA website.
    member schedule_timezone : ::String, "ScheduleTimezone"

    # The number of days to wait after the date and time specified by a cron
    # expression before running the maintenance window.
    #
    # For example, the following cron expression schedules a maintenance
    # window to run the third Tuesday of every month at 11:30 PM.
    #
    # `cron(30 23 ? * TUE#3 *)`
    #
    # If the schedule offset is `2`, the maintenance window won't run until
    # two days later.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # The duration of the maintenance window in hours.
    member duration : ::Int32, "Duration"

    # The number of hours before the end of the maintenance window that
    # Amazon Web Services Systems Manager stops scheduling new tasks for
    # execution.
    member cutoff : ::Int32, "Cutoff"

    # Whether targets must be registered with the maintenance window before
    # tasks can be defined for those targets.
    member allow_unassociated_targets : ::Bool, "AllowUnassociatedTargets"

    # Whether the maintenance window is enabled.
    member enabled : ::Bool, "Enabled"

    # If `True`, then all fields that are required by the
    # CreateMaintenanceWindow operation are also required for this API
    # request. Optional fields that aren't specified are set to null.
    member replace : ::Bool, "Replace"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", start_date="
      @start_date.inspect(io)
      io << ", end_date="
      @end_date.inspect(io)
      io << ", schedule="
      @schedule.inspect(io)
      io << ", schedule_timezone="
      @schedule_timezone.inspect(io)
      io << ", schedule_offset="
      @schedule_offset.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", cutoff="
      @cutoff.inspect(io)
      io << ", allow_unassociated_targets="
      @allow_unassociated_targets.inspect(io)
      io << ", enabled="
      @enabled.inspect(io)
      io << ", replace="
      @replace.inspect(io)
      io << ">"
    end
  end

  class UpdateMaintenanceWindowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the created maintenance window.
    member window_id : ::String, "WindowId"

    # The name of the maintenance window.
    member name : ::String, "Name"

    # An optional description of the update.
    member description : ::String, "Description"

    # The date and time, in ISO-8601 Extended format, for when the
    # maintenance window is scheduled to become active. The maintenance
    # window won't run before this specified time.
    member start_date : ::String, "StartDate"

    # The date and time, in ISO-8601 Extended format, for when the
    # maintenance window is scheduled to become inactive. The maintenance
    # window won't run after this specified time.
    member end_date : ::String, "EndDate"

    # The schedule of the maintenance window in the form of a cron or rate
    # expression.
    member schedule : ::String, "Schedule"

    # The time zone that the scheduled maintenance window executions are
    # based on, in Internet Assigned Numbers Authority (IANA) format. For
    # example: "America/Los_Angeles", "UTC", or "Asia/Seoul". For more
    # information, see the [Time Zone
    # Database](https://www.iana.org/time-zones) on the IANA website.
    member schedule_timezone : ::String, "ScheduleTimezone"

    # The number of days to wait to run a maintenance window after the
    # scheduled cron expression date and time.
    member schedule_offset : ::Int32, "ScheduleOffset"

    # The duration of the maintenance window in hours.
    member duration : ::Int32, "Duration"

    # The number of hours before the end of the maintenance window that
    # Amazon Web Services Systems Manager stops scheduling new tasks for
    # execution.
    member cutoff : ::Int32, "Cutoff", default: 0

    # Whether targets must be registered with the maintenance window before
    # tasks can be defined for those targets.
    member allow_unassociated_targets : ::Bool, "AllowUnassociatedTargets", default: false

    # Whether the maintenance window is enabled.
    member enabled : ::Bool, "Enabled", default: false

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", start_date="
      @start_date.inspect(io)
      io << ", end_date="
      @end_date.inspect(io)
      io << ", schedule="
      @schedule.inspect(io)
      io << ", schedule_timezone="
      @schedule_timezone.inspect(io)
      io << ", schedule_offset="
      @schedule_offset.inspect(io)
      io << ", duration="
      @duration.inspect(io)
      io << ", cutoff="
      @cutoff.inspect(io)
      io << ", allow_unassociated_targets="
      @allow_unassociated_targets.inspect(io)
      io << ", enabled="
      @enabled.inspect(io)
      io << ">"
    end
  end

  class UpdateMaintenanceWindowTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maintenance window ID with which to modify the target.
    member window_id : ::String, "WindowId", required: true

    # **Required.**
    # The target ID to modify.
    member window_target_id : ::String, "WindowTargetId", required: true

    # The targets to add or replace.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # User-provided value that will be included in any Amazon CloudWatch
    # Events events raised while running tasks for these targets in this
    # maintenance window.
    member owner_information : ::String, "OwnerInformation"

    # A name for the update.
    member name : ::String, "Name"

    # An optional description for the update.
    member description : ::String, "Description"

    # If `True`, then all fields that are required by the
    # RegisterTargetWithMaintenanceWindow operation are also required for
    # this API request. Optional fields that aren't specified are set to
    # null.
    member replace : ::Bool, "Replace"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", window_target_id="
      @window_target_id.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", owner_information="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", replace="
      @replace.inspect(io)
      io << ">"
    end
  end

  class UpdateMaintenanceWindowTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maintenance window ID specified in the update request.
    member window_id : ::String, "WindowId"

    # The target ID specified in the update request.
    member window_target_id : ::String, "WindowTargetId"

    # The updated targets.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The updated owner.
    member owner_information : ::String, "OwnerInformation"

    # The updated name.
    member name : ::String, "Name"

    # The updated description.
    member description : ::String, "Description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", window_target_id="
      @window_target_id.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", owner_information="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateMaintenanceWindowTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maintenance window ID that contains the task to modify.
    member window_id : ::String, "WindowId", required: true

    # **Required.**
    # The task ID to modify.
    member window_task_id : ::String, "WindowTaskId", required: true

    # The targets (either managed nodes or tags) to modify. Managed nodes
    # are specified using the format
    # `Key=instanceids,Values=instanceID_1,instanceID_2`. Tags are specified
    # using the format `Key=tag_name,Values=tag_value`.
    #
    # **Note:**
    #
    # One or more targets must be specified for maintenance window Run
    # Command-type tasks. Depending on the task, targets are optional for
    # other maintenance window task types (Automation, Lambda, and Step
    # Functions). For more information about running tasks that don't
    # specify targets, see [Registering maintenance window tasks without
    # targets](https://docs.aws.amazon.com/systems-manager/latest/userguide/maintenance-windows-targetless-tasks.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The task ARN to modify.
    member task_arn : ::String, "TaskArn"

    # The Amazon Resource Name (ARN) of the IAM service role for Amazon Web
    # Services Systems Manager to assume when running a maintenance window
    # task. If you do not specify a service role ARN, Systems Manager uses a
    # service-linked role in your account. If no appropriate service-linked
    # role for Systems Manager exists in your account, it is created when
    # you run `RegisterTaskWithMaintenanceWindow`.
    #
    # However, for an improved security posture, we strongly recommend
    # creating a custom policy and custom service role for running your
    # maintenance window tasks. The policy can be crafted to provide only
    # the permissions needed for your particular maintenance window tasks.
    # For more information, see [Setting up Maintenance
    # Windows](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-maintenance-permissions.html)
    # in the in the *Amazon Web Services Systems Manager User Guide*.
    member service_role_arn : ::String, "ServiceRoleArn"

    # The parameters to modify.
    #
    # **Note:**
    #
    # `TaskParameters` has been deprecated. To specify parameters to pass to
    # a task when it runs, instead use the `Parameters` option in the
    # `TaskInvocationParameters` structure. For information about how
    # Systems Manager handles these options for the supported maintenance
    # window task types, see MaintenanceWindowTaskInvocationParameters.
    #
    # The map has the following format:
    #
    # Key: string, between 1 and 255 characters
    #
    # Value: an array of strings, each string is between 1 and 255
    # characters
    member task_parameters : ::Hash(::String, AWS::SSM::MaintenanceWindowTaskParameterValueExpression), "TaskParameters"

    # The parameters that the task should use during execution. Populate
    # only the fields that match the task type. All other fields should be
    # empty.
    #
    # **Important:**
    #
    # When you update a maintenance window task that has options specified
    # in `TaskInvocationParameters`, you must provide again all the
    # `TaskInvocationParameters` values that you want to retain. The values
    # you don't specify again are removed. For example, suppose that when
    # you registered a Run Command task, you specified
    # `TaskInvocationParameters` values for `Comment`, `NotificationConfig`,
    # and `OutputS3BucketName`. If you update the maintenance window task
    # and specify only a different `OutputS3BucketName` value, the values
    # for `Comment` and `NotificationConfig` are removed.
    member task_invocation_parameters : AWS::SSM::MaintenanceWindowTaskInvocationParameters, "TaskInvocationParameters"

    # The new task priority to specify. The lower the number, the higher the
    # priority. Tasks that have the same priority are scheduled in parallel.
    member priority : ::Int32, "Priority"

    # The new `MaxConcurrency` value you want to specify. `MaxConcurrency`
    # is the number of targets that are allowed to run this task, in
    # parallel.
    #
    # **Note:**
    #
    # Although this element is listed as "Required: No", a value can be
    # omitted only when you are registering or updating a [targetless
    # task](https://docs.aws.amazon.com/systems-manager/latest/userguide/maintenance-windows-targetless-tasks.html)
    # You must provide a value in all other cases.
    #
    # For maintenance window tasks without a target specified, you can't
    # supply a value for this option. Instead, the system inserts a
    # placeholder value of `1`. This value doesn't affect the running of
    # your task.
    member max_concurrency : ::String, "MaxConcurrency"

    # The new `MaxErrors` value to specify. `MaxErrors` is the maximum
    # number of errors that are allowed before the task stops being
    # scheduled.
    #
    # **Note:**
    #
    # Although this element is listed as "Required: No", a value can be
    # omitted only when you are registering or updating a [targetless
    # task](https://docs.aws.amazon.com/systems-manager/latest/userguide/maintenance-windows-targetless-tasks.html)
    # You must provide a value in all other cases.
    #
    # For maintenance window tasks without a target specified, you can't
    # supply a value for this option. Instead, the system inserts a
    # placeholder value of `1`. This value doesn't affect the running of
    # your task.
    member max_errors : ::String, "MaxErrors"

    # The new logging location in Amazon S3 to specify.
    #
    # **Note:**
    #
    # `LoggingInfo` has been deprecated. To specify an Amazon Simple Storage
    # Service (Amazon S3) bucket to contain logs, instead use the
    # `OutputS3BucketName` and `OutputS3KeyPrefix` options in the
    # `TaskInvocationParameters` structure. For information about how Amazon
    # Web Services Systems Manager handles these options for the supported
    # maintenance window task types, see
    # MaintenanceWindowTaskInvocationParameters.
    member logging_info : AWS::SSM::LoggingInfo, "LoggingInfo"

    # The new task name to specify.
    member name : ::String, "Name"

    # The new task description to specify.
    member description : ::String, "Description"

    # If True, then all fields that are required by the
    # RegisterTaskWithMaintenanceWindow operation are also required for this
    # API request. Optional fields that aren't specified are set to null.
    member replace : ::Bool, "Replace"

    # Indicates whether tasks should continue to run after the cutoff time
    # specified in the maintenance windows is reached.
    #
    # - `CONTINUE_TASK`: When the cutoff time is reached, any tasks that are
    #   running continue. The default value.
    # - `CANCEL_TASK`: For Automation, Lambda, Step Functions tasks: When
    #   the cutoff time is reached, any task invocations that are already
    #   running continue, but no new task invocations are started.
    # - For Run Command tasks: When the cutoff time is reached, the system
    #   sends a CancelCommand operation that attempts to cancel the command
    #   associated with the task. However, there is no guarantee that the
    #   command will be terminated and the underlying process stopped.
    #
    # The status for tasks that are not completed is `TIMED_OUT`.
    member cutoff_behavior : (AWS::SSM::MaintenanceWindowTaskCutoffBehavior | ::String), "CutoffBehavior", converter: AWS::SSM::Converters::MaintenanceWindowTaskCutoffBehavior

    # The CloudWatch alarm you want to apply to your maintenance window
    # task.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", window_task_id="
      @window_task_id.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", service_role_arn="
      @service_role_arn.inspect(io)
      io << ", task_parameters="
      io << "[REDACTED]"
      io << ", task_invocation_parameters="
      io << "[REDACTED]"
      io << ", priority="
      @priority.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", logging_info="
      @logging_info.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", replace="
      @replace.inspect(io)
      io << ", cutoff_behavior="
      @cutoff_behavior.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateMaintenanceWindowTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the maintenance window that was updated.
    member window_id : ::String, "WindowId"

    # The task ID of the maintenance window that was updated.
    member window_task_id : ::String, "WindowTaskId"

    # The updated target values.
    member targets : ::Array(AWS::SSM::Target), "Targets"

    # The updated task ARN value.
    member task_arn : ::String, "TaskArn"

    # The Amazon Resource Name (ARN) of the IAM service role for Amazon Web
    # Services Systems Manager to assume when running a maintenance window
    # task. If you do not specify a service role ARN, Systems Manager uses a
    # service-linked role in your account. If no appropriate service-linked
    # role for Systems Manager exists in your account, it is created when
    # you run `RegisterTaskWithMaintenanceWindow`.
    #
    # However, for an improved security posture, we strongly recommend
    # creating a custom policy and custom service role for running your
    # maintenance window tasks. The policy can be crafted to provide only
    # the permissions needed for your particular maintenance window tasks.
    # For more information, see [Setting up Maintenance
    # Windows](https://docs.aws.amazon.com/systems-manager/latest/userguide/sysman-maintenance-permissions.html)
    # in the in the *Amazon Web Services Systems Manager User Guide*.
    member service_role_arn : ::String, "ServiceRoleArn"

    # The updated parameter values.
    #
    # **Note:**
    #
    # `TaskParameters` has been deprecated. To specify parameters to pass to
    # a task when it runs, instead use the `Parameters` option in the
    # `TaskInvocationParameters` structure. For information about how
    # Systems Manager handles these options for the supported maintenance
    # window task types, see MaintenanceWindowTaskInvocationParameters.
    member task_parameters : ::Hash(::String, AWS::SSM::MaintenanceWindowTaskParameterValueExpression), "TaskParameters"

    # The updated parameter values.
    member task_invocation_parameters : AWS::SSM::MaintenanceWindowTaskInvocationParameters, "TaskInvocationParameters"

    # The updated priority value.
    member priority : ::Int32, "Priority", default: 0

    # The updated `MaxConcurrency` value.
    member max_concurrency : ::String, "MaxConcurrency"

    # The updated `MaxErrors` value.
    member max_errors : ::String, "MaxErrors"

    # The updated logging information in Amazon S3.
    #
    # **Note:**
    #
    # `LoggingInfo` has been deprecated. To specify an Amazon Simple Storage
    # Service (Amazon S3) bucket to contain logs, instead use the
    # `OutputS3BucketName` and `OutputS3KeyPrefix` options in the
    # `TaskInvocationParameters` structure. For information about how Amazon
    # Web Services Systems Manager handles these options for the supported
    # maintenance window task types, see
    # MaintenanceWindowTaskInvocationParameters.
    member logging_info : AWS::SSM::LoggingInfo, "LoggingInfo"

    # The updated task name.
    member name : ::String, "Name"

    # The updated task description.
    member description : ::String, "Description"

    # The specification for whether tasks should continue to run after the
    # cutoff time specified in the maintenance windows is reached.
    member cutoff_behavior : (AWS::SSM::MaintenanceWindowTaskCutoffBehavior | ::String), "CutoffBehavior", converter: AWS::SSM::Converters::MaintenanceWindowTaskCutoffBehavior

    # The details for the CloudWatch alarm you applied to your maintenance
    # window task.
    member alarm_configuration : AWS::SSM::AlarmConfiguration, "AlarmConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " window_id="
      @window_id.inspect(io)
      io << ", window_task_id="
      @window_task_id.inspect(io)
      io << ", targets="
      @targets.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", service_role_arn="
      @service_role_arn.inspect(io)
      io << ", task_parameters="
      io << "[REDACTED]"
      io << ", task_invocation_parameters="
      io << "[REDACTED]"
      io << ", priority="
      @priority.inspect(io)
      io << ", max_concurrency="
      @max_concurrency.inspect(io)
      io << ", max_errors="
      @max_errors.inspect(io)
      io << ", logging_info="
      @logging_info.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", cutoff_behavior="
      @cutoff_behavior.inspect(io)
      io << ", alarm_configuration="
      @alarm_configuration.inspect(io)
      io << ">"
    end
  end

  class UpdateManagedInstanceRoleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the managed node where you want to update the role.
    member instance_id : ::String, "InstanceId", required: true

    # **Required.**
    # The name of the Identity and Access Management (IAM) role that you
    # want to assign to the managed node. This IAM role must provide
    # AssumeRole permissions for the Amazon Web Services Systems Manager
    # service principal `ssm.amazonaws.com`. For more information, see
    # [Create the IAM service role required for Systems Manager in hybrid
    # and multicloud
    # environments](https://docs.aws.amazon.com/systems-manager/latest/userguide/hybrid-multicloud-service-role.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    #
    # **Note:**
    #
    # You can't specify an IAM service-linked role for this parameter. You
    # must create a unique role.
    member iam_role : ::String, "IamRole", required: true

    define_shape_methods
  end

  class UpdateManagedInstanceRoleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateOpsItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # User-defined text that contains information about the OpsItem, in
    # Markdown format.
    member description : ::String, "Description"

    # Add new keys or edit existing key-value pairs of the OperationalData
    # map in the OpsItem object.
    #
    # Operational data is custom data that provides useful reference details
    # about the OpsItem. For example, you can specify log files, error
    # strings, license keys, troubleshooting tips, or other relevant data.
    # You enter operational data as key-value pairs. The key has a maximum
    # length of 128 characters. The value has a maximum size of 20 KB.
    #
    # **Important:**
    #
    # Operational data keys *can't* begin with the following: `amazon`,
    # `aws`, `amzn`, `ssm`, `/amazon`, `/aws`, `/amzn`, `/ssm`.
    #
    # You can choose to make the data searchable by other users in the
    # account or you can restrict search access. Searchable data means that
    # all users with access to the OpsItem Overview page (as provided by the
    # DescribeOpsItems API operation) can view and search on the specified
    # data. Operational data that isn't searchable is only viewable by users
    # who have access to the OpsItem (as provided by the GetOpsItem API
    # operation).
    #
    # Use the `/aws/resources` key in OperationalData to specify a related
    # resource in the request. Use the `/aws/automations` key in
    # OperationalData to associate an Automation runbook with the OpsItem.
    # To view Amazon Web Services CLI example commands that use these keys,
    # see [Creating OpsItems
    # manually](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-manually-create-OpsItems.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member operational_data : ::Hash(::String, AWS::SSM::OpsItemDataValue), "OperationalData"

    # Keys that you want to remove from the OperationalData map.
    member operational_data_to_delete : ::Array(::String), "OperationalDataToDelete"

    # The Amazon Resource Name (ARN) of an SNS topic where notifications are
    # sent when this OpsItem is edited or changed.
    member notifications : ::Array(AWS::SSM::OpsItemNotification), "Notifications"

    # The importance of this OpsItem in relation to other OpsItems in the
    # system.
    member priority : ::Int32, "Priority"

    # One or more OpsItems that share something in common with the current
    # OpsItems. For example, related OpsItems can include OpsItems with
    # similar error messages, impacted resources, or statuses for the
    # impacted resource.
    member related_ops_items : ::Array(AWS::SSM::RelatedOpsItem), "RelatedOpsItems"

    # The OpsItem status. For more information, see [Editing OpsItem
    # details](https://docs.aws.amazon.com/systems-manager/latest/userguide/OpsCenter-working-with-OpsItems-editing-details.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member status : (AWS::SSM::OpsItemStatus | ::String), "Status", converter: AWS::SSM::Converters::OpsItemStatus

    # **Required.**
    # The ID of the OpsItem.
    member ops_item_id : ::String, "OpsItemId", required: true

    # A short heading that describes the nature of the OpsItem and the
    # impacted resource.
    member title : ::String, "Title"

    # Specify a new category for an OpsItem.
    member category : ::String, "Category"

    # Specify a new severity for an OpsItem.
    member severity : ::String, "Severity"

    # The time a runbook workflow started. Currently reported only for the
    # OpsItem type `/aws/changerequest`.
    member actual_start_time : ::Time, "ActualStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time a runbook workflow ended. Currently reported only for the
    # OpsItem type `/aws/changerequest`.
    member actual_end_time : ::Time, "ActualEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The time specified in a change request for a runbook workflow to
    # start. Currently supported only for the OpsItem type
    # `/aws/changerequest`.
    member planned_start_time : ::Time, "PlannedStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time specified in a change request for a runbook workflow to end.
    # Currently supported only for the OpsItem type `/aws/changerequest`.
    member planned_end_time : ::Time, "PlannedEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The OpsItem Amazon Resource Name (ARN).
    member ops_item_arn : ::String, "OpsItemArn"

    define_shape_methods
  end

  class UpdateOpsItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateOpsMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the OpsMetadata Object to update.
    member ops_metadata_arn : ::String, "OpsMetadataArn", required: true

    # Metadata to add to an OpsMetadata object.
    member metadata_to_update : ::Hash(::String, AWS::SSM::MetadataValue), "MetadataToUpdate"

    # The metadata keys to delete from the OpsMetadata object.
    member keys_to_delete : ::Array(::String), "KeysToDelete"

    define_shape_methods
  end

  class UpdateOpsMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the OpsMetadata Object that was
    # updated.
    member ops_metadata_arn : ::String, "OpsMetadataArn"

    define_shape_methods
  end

  class UpdatePatchBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the patch baseline to update.
    member baseline_id : ::String, "BaselineId", required: true

    # The name of the patch baseline.
    member name : ::String, "Name"

    # A set of global filters used to include patches in the baseline.
    #
    # **Important:**
    #
    # The `GlobalFilters` parameter can be configured only by using the CLI
    # or an Amazon Web Services SDK. It can't be configured from the Patch
    # Manager console, and its value isn't displayed in the console.
    member global_filters : AWS::SSM::PatchFilterGroup, "GlobalFilters"

    # A set of rules used to include patches in the baseline.
    member approval_rules : AWS::SSM::PatchRuleGroup, "ApprovalRules"

    # A list of explicitly approved patches for the baseline.
    #
    # For information about accepted formats for lists of approved patches
    # and rejected patches, see [Package name formats for approved and
    # rejected patch
    # lists](https://docs.aws.amazon.com/systems-manager/latest/userguide/patch-manager-approved-rejected-package-name-formats.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member approved_patches : ::Array(::String), "ApprovedPatches"

    # Assigns a new compliance severity level to an existing patch baseline.
    member approved_patches_compliance_level : (AWS::SSM::PatchComplianceLevel | ::String), "ApprovedPatchesComplianceLevel", converter: AWS::SSM::Converters::PatchComplianceLevel

    # Indicates whether the list of approved patches includes non-security
    # updates that should be applied to the managed nodes. The default value
    # is `false`. Applies to Linux managed nodes only.
    member approved_patches_enable_non_security : ::Bool, "ApprovedPatchesEnableNonSecurity"

    # A list of explicitly rejected patches for the baseline.
    #
    # For information about accepted formats for lists of approved patches
    # and rejected patches, see [Package name formats for approved and
    # rejected patch
    # lists](https://docs.aws.amazon.com/systems-manager/latest/userguide/patch-manager-approved-rejected-package-name-formats.html)
    # in the *Amazon Web Services Systems Manager User Guide*.
    member rejected_patches : ::Array(::String), "RejectedPatches"

    # The action for Patch Manager to take on patches included in the
    # `RejectedPackages` list.
    #
    # ALLOW_AS_DEPENDENCY
    #
    # **Linux and macOS**: A package in the rejected patches list is
    # installed only if it is a dependency of another package. It is
    # considered compliant with the patch baseline, and its status is
    # reported as `INSTALLED_OTHER`. This is the default action if no option
    # is specified.
    #
    # **Windows Server**: Windows Server doesn't support the concept of
    # package dependencies. If a package in the rejected patches list and
    # already installed on the node, its status is reported as
    # `INSTALLED_OTHER`. Any package not already installed on the node is
    # skipped. This is the default action if no option is specified.
    #
    # BLOCK
    #
    # **All OSs**: Packages in the rejected patches list, and packages that
    # include them as dependencies, aren't installed by Patch Manager under
    # any circumstances.
    #
    # State value assignment for patch compliance:
    #
    # - If a package was installed before it was added to the rejected
    #   patches list, or is installed outside of Patch Manager afterward,
    #   it's considered noncompliant with the patch baseline and its status
    #   is reported as `INSTALLED_REJECTED`.
    # - If an update attempts to install a dependency package that is now
    #   rejected by the baseline, when previous versions of the package were
    #   not rejected, the package being updated is reported as `MISSING` for
    #   `SCAN` operations and as `FAILED` for `INSTALL` operations.
    member rejected_patches_action : (AWS::SSM::PatchAction | ::String), "RejectedPatchesAction", converter: AWS::SSM::Converters::PatchAction

    # A description of the patch baseline.
    member description : ::String, "Description"

    # Information about the patches to use to update the managed nodes,
    # including target operating systems and source repositories. Applies to
    # Linux managed nodes only.
    member sources : ::Array(AWS::SSM::PatchSource), "Sources"

    # Indicates the status to be assigned to security patches that are
    # available but not approved because they don't meet the installation
    # criteria specified in the patch baseline.
    #
    # Example scenario: Security patches that you might want installed can
    # be skipped if you have specified a long period to wait after a patch
    # is released before installation. If an update to the patch is released
    # during your specified waiting period, the waiting period for
    # installing the patch starts over. If the waiting period is too long,
    # multiple versions of the patch could be released but never installed.
    #
    # Supported for Windows Server managed nodes only.
    member available_security_updates_compliance_status : (AWS::SSM::PatchComplianceStatus | ::String), "AvailableSecurityUpdatesComplianceStatus", converter: AWS::SSM::Converters::PatchComplianceStatus

    # If True, then all fields that are required by the CreatePatchBaseline
    # operation are also required for this API request. Optional fields that
    # aren't specified are set to null.
    member replace : ::Bool, "Replace"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " baseline_id="
      @baseline_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", global_filters="
      @global_filters.inspect(io)
      io << ", approval_rules="
      @approval_rules.inspect(io)
      io << ", approved_patches="
      @approved_patches.inspect(io)
      io << ", approved_patches_compliance_level="
      @approved_patches_compliance_level.inspect(io)
      io << ", approved_patches_enable_non_security="
      @approved_patches_enable_non_security.inspect(io)
      io << ", rejected_patches="
      @rejected_patches.inspect(io)
      io << ", rejected_patches_action="
      @rejected_patches_action.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", sources="
      io << "[REDACTED]"
      io << ", available_security_updates_compliance_status="
      @available_security_updates_compliance_status.inspect(io)
      io << ", replace="
      @replace.inspect(io)
      io << ">"
    end
  end

  class UpdatePatchBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the deleted patch baseline.
    member baseline_id : ::String, "BaselineId"

    # The name of the patch baseline.
    member name : ::String, "Name"

    # The operating system rule used by the updated patch baseline.
    member operating_system : (AWS::SSM::OperatingSystem | ::String), "OperatingSystem", converter: AWS::SSM::Converters::OperatingSystem

    # A set of global filters used to exclude patches from the baseline.
    member global_filters : AWS::SSM::PatchFilterGroup, "GlobalFilters"

    # A set of rules used to include patches in the baseline.
    member approval_rules : AWS::SSM::PatchRuleGroup, "ApprovalRules"

    # A list of explicitly approved patches for the baseline.
    member approved_patches : ::Array(::String), "ApprovedPatches"

    # The compliance severity level assigned to the patch baseline after the
    # update completed.
    member approved_patches_compliance_level : (AWS::SSM::PatchComplianceLevel | ::String), "ApprovedPatchesComplianceLevel", converter: AWS::SSM::Converters::PatchComplianceLevel

    # Indicates whether the list of approved patches includes non-security
    # updates that should be applied to the managed nodes. The default value
    # is `false`. Applies to Linux managed nodes only.
    member approved_patches_enable_non_security : ::Bool, "ApprovedPatchesEnableNonSecurity"

    # A list of explicitly rejected patches for the baseline.
    member rejected_patches : ::Array(::String), "RejectedPatches"

    # The action specified to take on patches included in the
    # `RejectedPatches` list. A patch can be allowed only if it is a
    # dependency of another package, or blocked entirely along with packages
    # that include it as a dependency.
    member rejected_patches_action : (AWS::SSM::PatchAction | ::String), "RejectedPatchesAction", converter: AWS::SSM::Converters::PatchAction

    # The date when the patch baseline was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the patch baseline was last modified.
    member modified_date : ::Time, "ModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # A description of the patch baseline.
    member description : ::String, "Description"

    # Information about the patches to use to update the managed nodes,
    # including target operating systems and source repositories. Applies to
    # Linux managed nodes only.
    member sources : ::Array(AWS::SSM::PatchSource), "Sources"

    # Indicates the compliance status of managed nodes for which
    # security-related patches are available but were not approved. This
    # preference is specified when the `CreatePatchBaseline` or
    # `UpdatePatchBaseline` commands are run.
    #
    # Applies to Windows Server managed nodes only.
    member available_security_updates_compliance_status : (AWS::SSM::PatchComplianceStatus | ::String), "AvailableSecurityUpdatesComplianceStatus", converter: AWS::SSM::Converters::PatchComplianceStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " baseline_id="
      @baseline_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", operating_system="
      @operating_system.inspect(io)
      io << ", global_filters="
      @global_filters.inspect(io)
      io << ", approval_rules="
      @approval_rules.inspect(io)
      io << ", approved_patches="
      @approved_patches.inspect(io)
      io << ", approved_patches_compliance_level="
      @approved_patches_compliance_level.inspect(io)
      io << ", approved_patches_enable_non_security="
      @approved_patches_enable_non_security.inspect(io)
      io << ", rejected_patches="
      @rejected_patches.inspect(io)
      io << ", rejected_patches_action="
      @rejected_patches_action.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", modified_date="
      @modified_date.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", sources="
      io << "[REDACTED]"
      io << ", available_security_updates_compliance_status="
      @available_security_updates_compliance_status.inspect(io)
      io << ">"
    end
  end

  class UpdateResourceDataSyncRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the resource data sync you want to update.
    member sync_name : ::String, "SyncName", required: true

    # **Required.**
    # The type of resource data sync. The supported `SyncType` is
    # SyncFromSource.
    member sync_type : ::String, "SyncType", required: true

    # **Required.**
    # Specify information about the data sources to synchronize.
    member sync_source : AWS::SSM::ResourceDataSyncSource, "SyncSource", required: true

    define_shape_methods
  end

  class UpdateResourceDataSyncResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request body of the UpdateServiceSetting API operation.
  class UpdateServiceSettingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the service setting to update. For
    # example,
    # `arn:aws:ssm:us-east-1:111122223333:servicesetting/ssm/parameter-store/high-throughput-enabled`.
    # The setting ID can be one of the following.
    #
    # - `/ssm/appmanager/appmanager-enabled`
    # - `/ssm/automation/customer-script-log-destination`
    # - `/ssm/automation/customer-script-log-group-name`
    # - /ssm/automation/enable-adaptive-concurrency
    # - `/ssm/documents/console/public-sharing-permission`
    # - `/ssm/managed-instance/activation-tier`
    # - `/ssm/managed-instance/default-ec2-instance-management-role`
    # - `/ssm/opsinsights/opscenter`
    # - `/ssm/parameter-store/default-parameter-tier`
    # - `/ssm/parameter-store/high-throughput-enabled`
    #
    # **Note:**
    #
    # Permissions to update the
    # `/ssm/managed-instance/default-ec2-instance-management-role` setting
    # should only be provided to administrators. Implement least privilege
    # access when allowing individuals to configure or modify the Default
    # Host Management Configuration.
    member setting_id : ::String, "SettingId", required: true

    # **Required.**
    # The new value to specify for the service setting. The following list
    # specifies the available values for each setting.
    #
    # - For `/ssm/appmanager/appmanager-enabled`, enter `True` or `False`.
    # - For `/ssm/automation/customer-script-log-destination`, enter
    #   `CloudWatch`.
    # - For `/ssm/automation/customer-script-log-group-name`, enter the name
    #   of an Amazon CloudWatch Logs log group.
    # - For `/ssm/documents/console/public-sharing-permission`, enter
    #   `Enable` or `Disable`.
    # - For `/ssm/managed-instance/activation-tier`, enter `standard` or
    #   `advanced`.
    # - For `/ssm/managed-instance/default-ec2-instance-management-role`,
    #   enter the name of an IAM role.
    # - For `/ssm/opsinsights/opscenter`, enter `Enabled` or `Disabled`.
    # - For `/ssm/parameter-store/default-parameter-tier`, enter `Standard`,
    #   `Advanced`, or `Intelligent-Tiering`
    # - For `/ssm/parameter-store/high-throughput-enabled`, enter `true` or
    #   `false`.
    member setting_value : ::String, "SettingValue", required: true

    define_shape_methods
  end

  # The result body of the UpdateServiceSetting API operation.
  class UpdateServiceSettingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ValidateCloudConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the cloud connector to validate.
    member cloud_connector_id : ::String, "CloudConnectorId", required: true

    # The maximum number of validation findings to return.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of items to return. (You received this
    # token from a previous call.)
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ValidateCloudConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of validation findings for the cloud connector.
    member validation_findings : ::Array(AWS::SSM::ValidationFinding), "ValidationFindings"

    # The token to use when requesting the next set of items.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason code for the invalid request.
    member reason_code : ::String, "ReasonCode"

    define_shape_methods
  end

  # The request isn't valid. Verify that you entered valid contents for the
  # command and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # A validation finding from a cloud connector validation check.
  class ValidationFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the validation finding.
    member type_ : (AWS::SSM::ValidationFindingType | ::String), "Type", converter: AWS::SSM::Converters::ValidationFindingType

    # A code that identifies the specific validation finding.
    member code : (AWS::SSM::ValidationFindingCode | ::String), "Code", converter: AWS::SSM::Converters::ValidationFindingCode

    # A message that describes the validation finding.
    member message : ::String, "Message"

    # A message from the third-party cloud provider related to the
    # validation finding.
    member provider_message : ::String, "ProviderMessage"

    # The scope of the validation finding, identifying the specific resource
    # affected.
    member scope : AWS::SSM::ValidationFindingScope, "Scope"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ValidationFindingCode, ValidationFindingCode,
    {TargetInaccessible, "TargetInaccessible", ""},
    {TargetUnusable, "TargetUnusable", ""},
    {TargetMissingPermissions, "TargetMissingPermissions", ""},
    {TargetApiDisabled, "TargetApiDisabled", ""},
    {TargetStateWarning, "TargetStateWarning", ""},
    {AwsRoleAssumptionFailed, "AwsRoleAssumptionFailed", ""},
    {WebIdentityTokenFailed, "WebIdentityTokenFailed", ""},
    {OutboundWebIdentityFederationDisabled, "OutboundWebIdentityFederationDisabled", ""},
    {ProviderCredentialCreationFailed, "ProviderCredentialCreationFailed", ""},
    {TenantSummary, "TenantSummary", ""},
    {SubscriptionAccessible, "SubscriptionAccessible", ""},
  )

  # Identifies the specific resource scope of a validation finding.
  class ValidationFindingScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the resource scope.
    member type_ : (AWS::SSM::ValidationFindingScopeType | ::String), "Type", converter: AWS::SSM::Converters::ValidationFindingScopeType

    # The ID of the resource within the scope.
    member id : ::String, "Id"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSM::ValidationFindingScopeType, ValidationFindingScopeType,
    {AzureTenant, "azure:tenant", ""},
    {AzureSubscription, "azure:subscription", ""},
    {GcpOrganization, "gcp:organization", ""},
    {GcpProject, "gcp:project", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SSM::ValidationFindingType, ValidationFindingType,
    {Info, "INFO", ""},
    {Warn, "WARN", ""},
    {Error, "ERROR", ""},
  )
end
