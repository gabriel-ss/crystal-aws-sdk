require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ControlTower
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # An object of shape `BaselineOperation`, returning details about the
  # specified `Baseline` operation ID.
  class BaselineOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the specified operation.
    member operation_identifier : ::String, "operationIdentifier"

    # An enumerated type (`enum`) with possible values of `ENABLE_BASELINE`,
    # `DISABLE_BASELINE`, `UPDATE_ENABLED_BASELINE`, or
    # `RESET_ENABLED_BASELINE`.
    member operation_type : (AWS::ControlTower::BaselineOperationType | ::String), "operationType", converter: AWS::ControlTower::Converters::BaselineOperationType

    # An enumerated type (`enum`) with possible values of `SUCCEEDED`,
    # `FAILED`, or `IN_PROGRESS`.
    member status : (AWS::ControlTower::BaselineOperationStatus | ::String), "status", converter: AWS::ControlTower::Converters::BaselineOperationStatus

    # The start time of the operation, in ISO 8601 format.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The end time of the operation (if applicable), in ISO 8601 format.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # A status message that gives more information about the operation's
    # status, if applicable.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::BaselineOperationStatus, BaselineOperationStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::BaselineOperationType, BaselineOperationType,
    {EnableBaseline, "ENABLE_BASELINE", ""},
    {DisableBaseline, "DISABLE_BASELINE", ""},
    {UpdateEnabledBaseline, "UPDATE_ENABLED_BASELINE", ""},
    {ResetEnabledBaseline, "RESET_ENABLED_BASELINE", ""},
  )

  # Returns a summary of information about a `Baseline` object.
  class BaselineSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full ARN of a Baseline.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The human-readable name of a Baseline.
    member name : ::String, "name", required: true

    # A summary description of a Baseline.
    member description : ::String, "description"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Updating or deleting the resource can cause an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # An operation performed by the control.
  class ControlOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One of `ENABLE_CONTROL` or `DISABLE_CONTROL`.
    member operation_type : (AWS::ControlTower::ControlOperationType | ::String), "operationType", converter: AWS::ControlTower::Converters::ControlOperationType

    # The time that the operation began.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The time that the operation finished.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # One of `IN_PROGRESS`, `SUCEEDED`, or `FAILED`.
    member status : (AWS::ControlTower::ControlOperationStatus | ::String), "status", converter: AWS::ControlTower::Converters::ControlOperationStatus

    # If the operation result is `FAILED`, this string contains a message
    # explaining why the operation failed.
    member status_message : ::String, "statusMessage"

    # The identifier of the specified operation.
    member operation_identifier : ::String, "operationIdentifier"

    # The `controlIdentifier` of the control for the operation.
    member control_identifier : ::String, "controlIdentifier"

    # The target upon which the control operation is working.
    member target_identifier : ::String, "targetIdentifier"

    # The `controlIdentifier` of the enabled control.
    member enabled_control_identifier : ::String, "enabledControlIdentifier"

    define_shape_methods
  end

  # A filter object that lets you call `ListControlOperations` with a
  # specific filter.
  class ControlOperationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The set of `controlIdentifier` returned by the filter.
    member control_identifiers : ::Array(::String), "controlIdentifiers"

    # The set of `targetIdentifier` objects returned by the filter.
    member target_identifiers : ::Array(::String), "targetIdentifiers"

    # The set `controlIdentifier` of enabled controls selected by the
    # filter.
    member enabled_control_identifiers : ::Array(::String), "enabledControlIdentifiers"

    # Lists the status of control operations.
    member statuses : ::Array((AWS::ControlTower::ControlOperationStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::ControlOperationStatus)

    # The set of `ControlOperation` objects returned by the filter.
    member control_operation_types : ::Array((AWS::ControlTower::ControlOperationType | ::String)), "controlOperationTypes", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::ControlOperationType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::ControlOperationStatus, ControlOperationStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
  )

  # A summary of information about the specified control operation.
  class ControlOperationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of operation.
    member operation_type : (AWS::ControlTower::ControlOperationType | ::String), "operationType", converter: AWS::ControlTower::Converters::ControlOperationType

    # The time at which a control operation began.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the control operation was completed.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # The status of the specified control operation.
    member status : (AWS::ControlTower::ControlOperationStatus | ::String), "status", converter: AWS::ControlTower::Converters::ControlOperationStatus

    # A speficic message displayed as part of the control status.
    member status_message : ::String, "statusMessage"

    # The unique identifier of a control operation.
    member operation_identifier : ::String, "operationIdentifier"

    # The `controlIdentifier` of a control.
    member control_identifier : ::String, "controlIdentifier"

    # The unique identifier of the target of a control operation.
    member target_identifier : ::String, "targetIdentifier"

    # The `controlIdentifier` of an enabled control.
    member enabled_control_identifier : ::String, "enabledControlIdentifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::ControlOperationType, ControlOperationType,
    {EnableControl, "ENABLE_CONTROL", ""},
    {DisableControl, "DISABLE_CONTROL", ""},
    {UpdateEnabledControl, "UPDATE_ENABLED_CONTROL", ""},
    {ResetEnabledControl, "RESET_ENABLED_CONTROL", ""},
  )

  class CreateLandingZoneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The landing zone version, for example, 3.0.
    member version : ::String, "version", required: true

    # Specifies the types of remediation actions to apply when creating the
    # landing zone, such as automatic drift correction or compliance
    # enforcement.
    member remediation_types : ::Array((AWS::ControlTower::RemediationType | ::String)), "remediationTypes", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::RemediationType)

    # Tags to be applied to the landing zone.
    member tags : ::Hash(::String, ::String), "tags"

    # The manifest JSON file is a text file that describes your Amazon Web
    # Services resources. For examples, review [Launch your landing
    # zone](https://docs.aws.amazon.com/controltower/latest/userguide/lz-api-launch).
    member manifest : ::AWS::Document, "manifest"

    define_shape_methods
  end

  class CreateLandingZoneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the landing zone resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A unique identifier assigned to a `CreateLandingZone` operation. You
    # can use this identifier as an input of `GetLandingZoneOperation` to
    # check the operation's status.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  class DeleteLandingZoneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the landing zone.
    member landing_zone_identifier : ::String, "landingZoneIdentifier", required: true

    define_shape_methods
  end

  class DeleteLandingZoneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # >A unique identifier assigned to a `DeleteLandingZone` operation. You
    # can use this identifier as an input parameter of
    # `GetLandingZoneOperation` to check the operation's status.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  class DisableBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the `EnabledBaseline` resource to be deactivated, in ARN
    # format.
    member enabled_baseline_identifier : ::String, "enabledBaselineIdentifier", required: true

    define_shape_methods
  end

  class DisableBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID (in UUID format) of the asynchronous `DisableBaseline`
    # operation. This `operationIdentifier` is used to track status through
    # calls to the `GetBaselineOperation` API.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  class DisableControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the control. Only **Strongly recommended** and **Elective**
    # controls are permitted, with the exception of the **Region deny**
    # control. For information on how to find the `controlIdentifier`, see
    # [the overview
    # page](https://docs.aws.amazon.com/controltower/latest/APIReference/Welcome.html).
    member control_identifier : ::String, "controlIdentifier"

    # The ARN of the organizational unit. For information on how to find the
    # `targetIdentifier`, see [the overview
    # page](https://docs.aws.amazon.com/controltower/latest/APIReference/Welcome.html).
    member target_identifier : ::String, "targetIdentifier"

    # The ARN of the enabled control to be disabled, which uniquely
    # identifies the control instance on the target organizational unit.
    member enabled_control_identifier : ::String, "enabledControlIdentifier"

    define_shape_methods
  end

  class DisableControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asynchronous operation, which is used to track status.
    # The operation is available for 90 days.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::DriftStatus, DriftStatus,
    {Drifted, "DRIFTED", ""},
    {InSync, "IN_SYNC", ""},
    {NotChecking, "NOT_CHECKING", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # The drift summary of the enabled control.
  #
  # Amazon Web Services Control Tower expects the enabled control
  # configuration to include all supported and governed Regions. If the
  # enabled control differs from the expected configuration, it is defined
  # to be in a state of drift. You can repair this drift by resetting the
  # enabled control.
  class DriftStatusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The drift status of the enabled control.
    #
    # Valid values:
    #
    # - `DRIFTED`: The `enabledControl` deployed in this configuration
    #   doesn’t match the configuration that Amazon Web Services Control
    #   Tower expected.
    # - `IN_SYNC`: The `enabledControl` deployed in this configuration
    #   matches the configuration that Amazon Web Services Control Tower
    #   expected.
    # - `NOT_CHECKING`: Amazon Web Services Control Tower does not check
    #   drift for this enabled control. Drift is not supported for the
    #   control type.
    # - `UNKNOWN`: Amazon Web Services Control Tower is not able to check
    #   the drift status for the enabled control.
    member drift_status : (AWS::ControlTower::DriftStatus | ::String), "driftStatus", converter: AWS::ControlTower::Converters::DriftStatus

    # An object that categorizes the different types of drift detected for
    # the enabled control.
    member types : AWS::ControlTower::EnabledControlDriftTypes, "types"

    define_shape_methods
  end

  class EnableBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The specific version to be enabled of the specified baseline.
    member baseline_version : ::String, "baselineVersion", required: true

    # A list of `key-value` objects that specify enablement parameters,
    # where `key` is a string and `value` is a document of any type.
    member parameters : ::Array(AWS::ControlTower::EnabledBaselineParameter), "parameters"

    # **Required.**
    # The ARN of the baseline to be enabled.
    member baseline_identifier : ::String, "baselineIdentifier", required: true

    # **Required.**
    # The ARN of the target on which the baseline will be enabled. Only OUs
    # are supported as targets.
    member target_identifier : ::String, "targetIdentifier", required: true

    # Tags associated with input to `EnableBaseline`.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class EnableBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID (in UUID format) of the asynchronous `EnableBaseline`
    # operation. This `operationIdentifier` is used to track status through
    # calls to the `GetBaselineOperation` API.
    member operation_identifier : ::String, "operationIdentifier", required: true

    # **Required.**
    # The ARN of the `EnabledBaseline` resource.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class EnableControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the control. Only **Strongly recommended** and **Elective**
    # controls are permitted, with the exception of the **Region deny**
    # control. For information on how to find the `controlIdentifier`, see
    # [the overview
    # page](https://docs.aws.amazon.com/controltower/latest/APIReference/Welcome.html).
    member control_identifier : ::String, "controlIdentifier", required: true

    # **Required.**
    # The ARN of the organizational unit. For information on how to find the
    # `targetIdentifier`, see [the overview
    # page](https://docs.aws.amazon.com/controltower/latest/APIReference/Welcome.html).
    member target_identifier : ::String, "targetIdentifier", required: true

    # Tags to be applied to the `EnabledControl` resource.
    member tags : ::Hash(::String, ::String), "tags"

    # A list of input parameter values, which are specified to configure the
    # control when you enable it.
    member parameters : ::Array(AWS::ControlTower::EnabledControlParameter), "parameters"

    define_shape_methods
  end

  class EnableControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the asynchronous operation, which is used to track status.
    # The operation is available for 90 days.
    member operation_identifier : ::String, "operationIdentifier", required: true

    # The ARN of the `EnabledControl` resource.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # Details of the `EnabledBaseline` resource.
  class EnabledBaselineDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the `EnabledBaseline` resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The specific `Baseline` enabled as part of the `EnabledBaseline`
    # resource.
    member baseline_identifier : ::String, "baselineIdentifier", required: true

    # **Required.**
    # The target on which to enable the `Baseline`.
    member target_identifier : ::String, "targetIdentifier", required: true

    # **Required.**
    member status_summary : AWS::ControlTower::EnablementStatusSummary, "statusSummary", required: true

    # The enabled version of the `Baseline`.
    member baseline_version : ::String, "baselineVersion"

    # The drift status of the enabled baseline.
    member drift_status_summary : AWS::ControlTower::EnabledBaselineDriftStatusSummary, "driftStatusSummary"

    # An ARN that represents the parent `EnabledBaseline` at the
    # Organizational Unit (OU) level, from which the child `EnabledBaseline`
    # inherits its configuration. The value is returned by
    # `GetEnabledBaseline`.
    member parent_identifier : ::String, "parentIdentifier"

    # Shows the parameters that are applied when enabling this `Baseline`.
    member parameters : ::Array(AWS::ControlTower::EnabledBaselineParameterSummary), "parameters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::EnabledBaselineDriftStatus, EnabledBaselineDriftStatus,
    {InSync, "IN_SYNC", ""},
    {Drifted, "DRIFTED", ""},
  )

  # The drift summary of the enabled baseline. Amazon Web Services Control
  # Tower reports inheritance drift when an enabled baseline configuration
  # of a member account is different than the configuration that applies to
  # the OU. Amazon Web Services Control Tower reports this type of drift for
  # a parent or child enabled baseline. One way to repair this drift by
  # resetting the parent enabled baseline, on the OU.
  #
  # For example, you may see this type of drift if you move accounts between
  # OUs, but the accounts are not yet (re-)enrolled.
  class EnabledBaselineDriftStatusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The types of drift that can be detected for an enabled baseline.
    # Amazon Web Services Control Tower detects inheritance drift on enabled
    # baselines that apply at the OU level.
    member types : AWS::ControlTower::EnabledBaselineDriftTypes, "types"

    define_shape_methods
  end

  # The types of drift that can be detected for an enabled baseline.
  #
  # - Amazon Web Services Control Tower detects inheritance drift on the
  #   enabled baselines that target OUs: `AWSControlTowerBaseline` and
  #   `BackupBaseline`.
  # - Amazon Web Services Control Tower does not detect drift on the
  #   baselines that apply to your landing zone: `IdentityCenterBaseline`,
  #   `AuditBaseline`, `LogArchiveBaseline`, `BackupCentralVaultBaseline`,
  #   or `BackupAdminBaseline`. For more information, see [Types of
  #   baselines](https://docs.aws.amazon.com/controltower/latest/userguide/types-of-baselines.html).
  #
  # Baselines enabled on an OU are inherited by its member accounts as child
  # `EnabledBaseline` resources. The baseline on the OU serves as the parent
  # `EnabledBaseline`, which governs the configuration of each child
  # `EnabledBaseline`.
  #
  # If the baseline configuration of a member account in an OU does not
  # match the configuration of the parent OU, the parent and child baseline
  # is in a state of inheritance drift. This drift could occur in the
  # `AWSControlTowerBaseline` or the `BackupBaseline` related to that
  # account.
  class EnabledBaselineDriftTypes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # At least one account within the target OU does not match the baseline
    # configuration defined on that OU. An account is in inheritance drift
    # when it does not match the configuration of a parent OU, possibly a
    # new parent OU, if the account is moved.
    member inheritance : AWS::ControlTower::EnabledBaselineInheritanceDrift, "inheritance"

    # Source drift occurs when an enabled baseline no longer matches the
    # landing zone's configuration.
    member source : AWS::ControlTower::EnabledBaselineSourceDrift, "source"

    define_shape_methods
  end

  # A filter applied on the `ListEnabledBaseline` operation. Allowed filters
  # are `baselineIdentifiers` and `targetIdentifiers`. The filter can be
  # applied for either, or both.
  class EnabledBaselineFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Identifiers for the targets of the `Baseline` filter operation.
    member target_identifiers : ::Array(::String), "targetIdentifiers"

    # Identifiers for the `Baseline` objects returned as part of the filter
    # operation.
    member baseline_identifiers : ::Array(::String), "baselineIdentifiers"

    # An optional filter that sets up a list of `parentIdentifiers` to
    # filter the results of the `ListEnabledBaseline` output.
    member parent_identifiers : ::Array(::String), "parentIdentifiers"

    # A list of `EnablementStatus` items.
    member statuses : ::Array((AWS::ControlTower::EnablementStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::EnablementStatus)

    # A list of `EnabledBaselineDriftStatus` items for enabled baselines.
    member inheritance_drift_statuses : ::Array((AWS::ControlTower::EnabledBaselineDriftStatus | ::String)), "inheritanceDriftStatuses", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::EnabledBaselineDriftStatus)

    # A list of `EnabledBaselineDriftStatus` items for enabled baselines.
    member source_drift_statuses : ::Array((AWS::ControlTower::EnabledBaselineDriftStatus | ::String)), "sourceDriftStatuses", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::EnabledBaselineDriftStatus)

    define_shape_methods
  end

  # The inheritance drift summary for the enabled baseline. Inheritance
  # drift occurs when any accounts in the target OU do not match the
  # baseline configuration defined on that OU.
  class EnabledBaselineInheritanceDrift
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inheritance drift status for enabled baselines.
    member status : (AWS::ControlTower::EnabledBaselineDriftStatus | ::String), "status", converter: AWS::ControlTower::Converters::EnabledBaselineDriftStatus

    define_shape_methods
  end

  # A key-value parameter to an `EnabledBaseline` resource.
  class EnabledBaselineParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string denoting the parameter key.
    member key : ::String, "key", required: true

    # **Required.**
    # A low-level `Document` object of any type (for example, a Java
    # Object).
    member value : ::AWS::Document, "value", required: true

    define_shape_methods
  end

  # Summary of an applied parameter to an `EnabledBaseline` resource.
  class EnabledBaselineParameterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A string denoting the parameter key.
    member key : ::String, "key", required: true

    # **Required.**
    # A low-level document object of any type (for example, a Java Object).
    member value : ::AWS::Document, "value", required: true

    define_shape_methods
  end

  # The source drift summary for the enabled baseline. Source drift occurs
  # when an enabled baseline no longer matches the landing zone's
  # configuration.
  class EnabledBaselineSourceDrift
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source drift status for the enabled baseline.
    member status : (AWS::ControlTower::EnabledBaselineDriftStatus | ::String), "status", converter: AWS::ControlTower::Converters::EnabledBaselineDriftStatus

    define_shape_methods
  end

  # Returns a summary of information about an `EnabledBaseline` object.
  class EnabledBaselineSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the `EnabledBaseline` resource
    member arn : ::String, "arn", required: true

    # **Required.**
    # The specific baseline that is enabled as part of the `EnabledBaseline`
    # resource.
    member baseline_identifier : ::String, "baselineIdentifier", required: true

    # **Required.**
    # The target upon which the baseline is enabled.
    member target_identifier : ::String, "targetIdentifier", required: true

    # **Required.**
    member status_summary : AWS::ControlTower::EnablementStatusSummary, "statusSummary", required: true

    # The enabled version of the baseline.
    member baseline_version : ::String, "baselineVersion"

    # The drift status of the enabled baseline.
    member drift_status_summary : AWS::ControlTower::EnabledBaselineDriftStatusSummary, "driftStatusSummary"

    # An ARN that represents an object returned by `ListEnabledBaseline`, to
    # describe an enabled baseline.
    member parent_identifier : ::String, "parentIdentifier"

    define_shape_methods
  end

  # Information about the enabled control.
  class EnabledControlDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the enabled control.
    member arn : ::String, "arn"

    # The control identifier of the enabled control. For information on how
    # to find the `controlIdentifier`, see [the overview
    # page](https://docs.aws.amazon.com/controltower/latest/APIReference/Welcome.html).
    member control_identifier : ::String, "controlIdentifier"

    # The ARN of the organizational unit. For information on how to find the
    # `targetIdentifier`, see [the overview
    # page](https://docs.aws.amazon.com/controltower/latest/APIReference/Welcome.html).
    member target_identifier : ::String, "targetIdentifier"

    # The deployment summary of the enabled control.
    member status_summary : AWS::ControlTower::EnablementStatusSummary, "statusSummary"

    # The drift status of the enabled control.
    member drift_status_summary : AWS::ControlTower::DriftStatusSummary, "driftStatusSummary"

    # The ARN of the parent enabled control from which this control inherits
    # its configuration, if applicable.
    member parent_identifier : ::String, "parentIdentifier"

    # Target Amazon Web Services Regions for the enabled control.
    member target_regions : ::Array(AWS::ControlTower::Region), "targetRegions"

    # Array of `EnabledControlParameter` objects.
    member parameters : ::Array(AWS::ControlTower::EnabledControlParameterSummary), "parameters"

    define_shape_methods
  end

  # Defines the various categories of drift that can occur for an enabled
  # control resource.
  class EnabledControlDriftTypes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates drift related to inheritance configuration between parent
    # and child controls.
    member inheritance : AWS::ControlTower::EnabledControlInheritanceDrift, "inheritance"

    # Indicates drift related to the underlying Amazon Web Services
    # resources managed by the control.
    member resource : AWS::ControlTower::EnabledControlResourceDrift, "resource"

    define_shape_methods
  end

  # A structure that returns a set of control identifiers, the control
  # status for each control in the set, and the drift status for each
  # control in the set.
  class EnabledControlFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The set of `controlIdentifier` returned by the filter.
    member control_identifiers : ::Array(::String), "controlIdentifiers"

    # A list of `EnablementStatus` items.
    member statuses : ::Array((AWS::ControlTower::EnablementStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::EnablementStatus)

    # A list of `DriftStatus` items.
    member drift_statuses : ::Array((AWS::ControlTower::DriftStatus | ::String)), "driftStatuses", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::DriftStatus)

    # Filters enabled controls by their parent control identifiers, allowing
    # you to find child controls of specific parent controls.
    member parent_identifiers : ::Array(::String), "parentIdentifiers"

    # Filters enabled controls by their inheritance drift status, allowing
    # you to find controls with specific inheritance-related drift
    # conditions.
    member inheritance_drift_statuses : ::Array((AWS::ControlTower::DriftStatus | ::String)), "inheritanceDriftStatuses", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::DriftStatus)

    # Filters enabled controls by their resource drift status, allowing you
    # to find controls with specific resource-related drift conditions.
    member resource_drift_statuses : ::Array((AWS::ControlTower::DriftStatus | ::String)), "resourceDriftStatuses", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::DriftStatus)

    define_shape_methods
  end

  # Represents drift information related to control inheritance between
  # organizational units.
  class EnabledControlInheritanceDrift
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of inheritance drift for the enabled control, indicating
    # whether inheritance configuration matches expectations.
    member status : (AWS::ControlTower::DriftStatus | ::String), "status", converter: AWS::ControlTower::Converters::DriftStatus

    define_shape_methods
  end

  # A key/value pair, where `Key` is of type `String` and `Value` is of type
  # `Document`.
  class EnabledControlParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of a key/value pair.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of a key/value pair.
    member value : ::AWS::Document, "value", required: true

    define_shape_methods
  end

  # Returns a summary of information about the parameters of an enabled
  # control.
  class EnabledControlParameterSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of a key/value pair.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of a key/value pair.
    member value : ::AWS::Document, "value", required: true

    define_shape_methods
  end

  # Represents drift information related to the underlying Amazon Web
  # Services resources managed by the control.
  class EnabledControlResourceDrift
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of resource drift for the enabled control, indicating
    # whether the underlying resources match the expected configuration.
    member status : (AWS::ControlTower::DriftStatus | ::String), "status", converter: AWS::ControlTower::Converters::DriftStatus

    define_shape_methods
  end

  # Returns a summary of information about an enabled control.
  class EnabledControlSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the enabled control.
    member arn : ::String, "arn"

    # The `controlIdentifier` of the enabled control.
    member control_identifier : ::String, "controlIdentifier"

    # The ARN of the organizational unit.
    member target_identifier : ::String, "targetIdentifier"

    # A short description of the status of the enabled control.
    member status_summary : AWS::ControlTower::EnablementStatusSummary, "statusSummary"

    # The drift status of the enabled control.
    member drift_status_summary : AWS::ControlTower::DriftStatusSummary, "driftStatusSummary"

    # The ARN of the parent enabled control from which this control inherits
    # its configuration, if applicable.
    member parent_identifier : ::String, "parentIdentifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::EnablementStatus, EnablementStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {UnderChange, "UNDER_CHANGE", ""},
  )

  # The deployment summary of an `EnabledControl` or `EnabledBaseline`
  # resource.
  class EnablementStatusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deployment status of the enabled resource.
    #
    # Valid values:
    #
    # - `SUCCEEDED`: The `EnabledControl` or `EnabledBaseline` configuration
    #   was deployed successfully.
    # - `UNDER_CHANGE`: The `EnabledControl` or `EnabledBaseline`
    #   configuration is changing.
    # - `FAILED`: The `EnabledControl` or `EnabledBaseline` configuration
    #   failed to deploy.
    member status : (AWS::ControlTower::EnablementStatus | ::String), "status", converter: AWS::ControlTower::Converters::EnablementStatus

    # The last operation identifier for the enabled resource.
    member last_operation_identifier : ::String, "lastOperationIdentifier"

    define_shape_methods
  end

  class GetBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the `Baseline` resource to be retrieved.
    member baseline_identifier : ::String, "baselineIdentifier", required: true

    define_shape_methods
  end

  class GetBaselineOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operation ID returned from mutating asynchronous APIs (Enable,
    # Disable, Update, Reset).
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  class GetBaselineOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A `baselineOperation` object that shows information about the
    # specified operation ID.
    member baseline_operation : AWS::ControlTower::BaselineOperation, "baselineOperation", required: true

    define_shape_methods
  end

  class GetBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The baseline ARN.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A user-friendly name for the baseline.
    member name : ::String, "name", required: true

    # A description of the baseline.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetControlOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the asynchronous operation, which is used to track status.
    # The operation is available for 90 days.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  class GetControlOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An operation performed by the control.
    member control_operation : AWS::ControlTower::ControlOperation, "controlOperation", required: true

    define_shape_methods
  end

  class GetEnabledBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the `EnabledBaseline` resource to be retrieved, in ARN
    # format.
    member enabled_baseline_identifier : ::String, "enabledBaselineIdentifier", required: true

    define_shape_methods
  end

  class GetEnabledBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the `EnabledBaseline` resource.
    member enabled_baseline_details : AWS::ControlTower::EnabledBaselineDetails, "enabledBaselineDetails"

    define_shape_methods
  end

  class GetEnabledControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `controlIdentifier` of the enabled control.
    member enabled_control_identifier : ::String, "enabledControlIdentifier", required: true

    define_shape_methods
  end

  class GetEnabledControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the enabled control.
    member enabled_control_details : AWS::ControlTower::EnabledControlDetails, "enabledControlDetails", required: true

    define_shape_methods
  end

  class GetLandingZoneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the landing zone.
    member landing_zone_identifier : ::String, "landingZoneIdentifier", required: true

    define_shape_methods
  end

  class GetLandingZoneOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier assigned to a landing zone operation.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  class GetLandingZoneOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about a landing zone operation.
    member operation_details : AWS::ControlTower::LandingZoneOperationDetail, "operationDetails", required: true

    define_shape_methods
  end

  class GetLandingZoneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the landing zone.
    member landing_zone : AWS::ControlTower::LandingZoneDetail, "landingZone", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred during processing of a request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Information about the landing zone.
  class LandingZoneDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The landing zone's current deployed version.
    member version : ::String, "version", required: true

    # **Required.**
    # The landing zone manifest JSON text file that specifies the landing
    # zone configurations.
    member manifest : ::AWS::Document, "manifest", required: true

    # The types of remediation actions configured for the landing zone, such
    # as automatic drift correction or compliance enforcement.
    member remediation_types : ::Array((AWS::ControlTower::RemediationType | ::String)), "remediationTypes", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::RemediationType)

    # The ARN of the landing zone.
    member arn : ::String, "arn"

    # The landing zone deployment status. One of `ACTIVE`, `PROCESSING`,
    # `FAILED`.
    member status : (AWS::ControlTower::LandingZoneStatus | ::String), "status", converter: AWS::ControlTower::Converters::LandingZoneStatus

    # The latest available version of the landing zone.
    member latest_available_version : ::String, "latestAvailableVersion"

    # The drift status of the landing zone.
    member drift_status : AWS::ControlTower::LandingZoneDriftStatusSummary, "driftStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::LandingZoneDriftStatus, LandingZoneDriftStatus,
    {Drifted, "DRIFTED", ""},
    {InSync, "IN_SYNC", ""},
  )

  # The drift status summary of the landing zone.
  #
  # If the landing zone differs from the expected configuration, it is
  # defined to be in a state of drift. You can repair this drift by
  # resetting the landing zone.
  class LandingZoneDriftStatusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The drift status of the landing zone.
    #
    # Valid values:
    #
    # - `DRIFTED`: The landing zone deployed in this configuration does not
    #   match the configuration that Amazon Web Services Control Tower
    #   expected.
    # - `IN_SYNC`: The landing zone deployed in this configuration matches
    #   the configuration that Amazon Web Services Control Tower expected.
    member status : (AWS::ControlTower::LandingZoneDriftStatus | ::String), "status", converter: AWS::ControlTower::Converters::LandingZoneDriftStatus

    define_shape_methods
  end

  # Information about a landing zone operation.
  class LandingZoneOperationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The landing zone operation type.
    #
    # Valid values:
    #
    # - `DELETE`: The `DeleteLandingZone` operation.
    # - `CREATE`: The `CreateLandingZone` operation.
    # - `UPDATE`: The `UpdateLandingZone` operation.
    # - `RESET`: The `ResetLandingZone` operation.
    member operation_type : (AWS::ControlTower::LandingZoneOperationType | ::String), "operationType", converter: AWS::ControlTower::Converters::LandingZoneOperationType

    # The `operationIdentifier` of the landing zone operation.
    member operation_identifier : ::String, "operationIdentifier"

    # Valid values:
    #
    # - `SUCCEEDED`: The landing zone operation succeeded.
    # - `IN_PROGRESS`: The landing zone operation is in progress.
    # - `FAILED`: The landing zone operation failed.
    member status : (AWS::ControlTower::LandingZoneOperationStatus | ::String), "status", converter: AWS::ControlTower::Converters::LandingZoneOperationStatus

    # The landing zone operation start time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::DateTimeStringConverter

    # The landing zone operation end time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::DateTimeStringConverter

    # If the operation result is FAILED, this string contains a message
    # explaining why the operation failed.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # A filter object that lets you call `ListLandingZoneOperations` with a
  # specific filter.
  class LandingZoneOperationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The set of landing zone operation types selected by the filter.
    member types : ::Array((AWS::ControlTower::LandingZoneOperationType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::LandingZoneOperationType)

    # The statuses of the set of landing zone operations selected by the
    # filter.
    member statuses : ::Array((AWS::ControlTower::LandingZoneOperationStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::LandingZoneOperationStatus)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::LandingZoneOperationStatus, LandingZoneOperationStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
  )

  # Returns a summary of information about a landing zone operation.
  class LandingZoneOperationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the landing zone operation.
    member operation_type : (AWS::ControlTower::LandingZoneOperationType | ::String), "operationType", converter: AWS::ControlTower::Converters::LandingZoneOperationType

    # The `operationIdentifier` of the landing zone operation.
    member operation_identifier : ::String, "operationIdentifier"

    # The status of the landing zone operation.
    member status : (AWS::ControlTower::LandingZoneOperationStatus | ::String), "status", converter: AWS::ControlTower::Converters::LandingZoneOperationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::LandingZoneOperationType, LandingZoneOperationType,
    {Delete, "DELETE", ""},
    {Create, "CREATE", ""},
    {Update, "UPDATE", ""},
    {Reset, "RESET", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::LandingZoneStatus, LandingZoneStatus,
    {Active, "ACTIVE", ""},
    {Processing, "PROCESSING", ""},
    {Failed, "FAILED", ""},
  )

  # Returns a summary of information about a landing zone.
  class LandingZoneSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the landing zone.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class ListBaselinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token.
    member next_token : ::String, "nextToken"

    # The maximum number of results to be shown.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListBaselinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `Baseline` object details.
    member baselines : ::Array(AWS::ControlTower::BaselineSummary), "baselines", required: true

    # A pagination token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListControlOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An input filter for the `ListControlOperations` API that lets you
    # select the types of control operations to view.
    member filter : AWS::ControlTower::ControlOperationFilter, "filter"

    # A pagination token.
    member next_token : ::String, "nextToken"

    # The maximum number of results to be shown.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListControlOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a list of output from control operations.
    member control_operations : ::Array(AWS::ControlTower::ControlOperationSummary), "controlOperations", required: true

    # A pagination token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnabledBaselinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter applied on the `ListEnabledBaseline` operation. Allowed
    # filters are `baselineIdentifiers` and `targetIdentifiers`. The filter
    # can be applied for either, or both.
    member filter : AWS::ControlTower::EnabledBaselineFilter, "filter"

    # A pagination token.
    member next_token : ::String, "nextToken"

    # The maximum number of results to be shown.
    member max_results : ::Int32, "maxResults"

    # A value that can be set to include the child enabled baselines in
    # responses. The default value is false.
    member include_children : ::Bool, "includeChildren"

    define_shape_methods
  end

  class ListEnabledBaselinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Retuens a list of summaries of `EnabledBaseline` resources.
    member enabled_baselines : ::Array(AWS::ControlTower::EnabledBaselineSummary), "enabledBaselines", required: true

    # A pagination token.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnabledControlsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the target. The value depends on the target type:
    #
    # - Organizational unit (OU) – Specify the ARN of the OU.
    # - Account – Specify the ARN of the account.
    #
    # For information on how to find the `targetIdentifier`, see [the
    # overview
    # page](https://docs.aws.amazon.com/controltower/latest/APIReference/Welcome.html).
    member target_identifier : ::String, "targetIdentifier"

    # The token to continue the list from a previous API call with the same
    # parameters.
    member next_token : ::String, "nextToken"

    # How many results to return per API call.
    member max_results : ::Int32, "maxResults"

    # An input filter for the `ListEnabledControls` API that lets you select
    # the types of control operations to view.
    member filter : AWS::ControlTower::EnabledControlFilter, "filter"

    # Specifies whether to include enabled controls from child
    # organizational units and child accounts in the response.
    member include_children : ::Bool, "includeChildren"

    define_shape_methods
  end

  class ListEnabledControlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists the controls enabled by Amazon Web Services Control Tower on the
    # specified organizational unit and the accounts it contains.
    member enabled_controls : ::Array(AWS::ControlTower::EnabledControlSummary), "enabledControls", required: true

    # Retrieves the next page of results. If the string is empty, the
    # response is the end of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLandingZoneOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An input filter for the `ListLandingZoneOperations` API that lets you
    # select the types of landing zone operations to view.
    member filter : AWS::ControlTower::LandingZoneOperationFilter, "filter"

    # The token to continue the list from a previous API call with the same
    # parameters.
    member next_token : ::String, "nextToken"

    # How many results to return per API call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListLandingZoneOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists landing zone operations.
    member landing_zone_operations : ::Array(AWS::ControlTower::LandingZoneOperationSummary), "landingZoneOperations", required: true

    # Retrieves the next page of results. If the string is empty, the
    # response is the end of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLandingZonesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to continue the list from a previous API call with the same
    # parameters.
    member next_token : ::String, "nextToken"

    # The maximum number of returned landing zone ARNs, which is one.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListLandingZonesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the landing zone.
    member landing_zones : ::Array(AWS::ControlTower::LandingZoneSummary), "landingZones", required: true

    # Retrieves the next page of results. If the string is empty, the
    # response is the end of the results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of tags, as `key:value` strings.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # An Amazon Web Services Region in which Amazon Web Services Control Tower
  # expects to find the control deployed.
  #
  # The expected Regions are based on the Regions that are governed by the
  # landing zone. In certain cases, a control is not actually enabled in the
  # Region as expected, such as during drift, or [mixed
  # governance](https://docs.aws.amazon.com/controltower/latest/userguide/region-how.html#mixed-governance).
  class Region
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region name.
    member name : ::String, "name"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ControlTower::RemediationType, RemediationType,
    {InheritanceDrift, "INHERITANCE_DRIFT", ""},
  )

  class ResetEnabledBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ID of the `EnabledBaseline` resource to be re-enabled,
    # in ARN format.
    member enabled_baseline_identifier : ::String, "enabledBaselineIdentifier", required: true

    define_shape_methods
  end

  class ResetEnabledBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID (in UUID format) of the asynchronous `ResetEnabledBaseline`
    # operation. This `operationIdentifier` is used to track status through
    # calls to the `GetBaselineOperation` API.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  class ResetEnabledControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the enabled control to be reset.
    member enabled_control_identifier : ::String, "enabledControlIdentifier", required: true

    define_shape_methods
  end

  class ResetEnabledControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The operation identifier for this `ResetEnabledControl` operation.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  class ResetLandingZoneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the landing zone.
    member landing_zone_identifier : ::String, "landingZoneIdentifier", required: true

    define_shape_methods
  end

  class ResetLandingZoneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier assigned to a `ResetLandingZone` operation. You
    # can use this identifier as an input parameter of
    # `GetLandingZoneOperation` to check the operation's status.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request references a resource that does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded. See [Service
  # quotas](https://docs.aws.amazon.com/controltower/latest/userguide/request-an-increase.html).
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to be tagged.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tags to be applied to the resource.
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
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The ID of the service that is associated with the error.
    member service_code : ::String, "serviceCode"

    # The ID of the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    # The number of seconds the caller should wait before retrying.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tag keys to be removed from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEnabledBaselineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the new `Baseline` version, to which the `EnabledBaseline`
    # should be updated.
    member baseline_version : ::String, "baselineVersion", required: true

    # Parameters to apply when making an update.
    member parameters : ::Array(AWS::ControlTower::EnabledBaselineParameter), "parameters"

    # **Required.**
    # Specifies the `EnabledBaseline` resource to be updated.
    member enabled_baseline_identifier : ::String, "enabledBaselineIdentifier", required: true

    define_shape_methods
  end

  class UpdateEnabledBaselineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID (in UUID format) of the asynchronous `UpdateEnabledBaseline`
    # operation. This `operationIdentifier` is used to track status through
    # calls to the `GetBaselineOperation` API.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  class UpdateEnabledControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A key/value pair, where `Key` is of type `String` and `Value` is of
    # type `Document`.
    member parameters : ::Array(AWS::ControlTower::EnabledControlParameter), "parameters", required: true

    # **Required.**
    # The ARN of the enabled control that will be updated.
    member enabled_control_identifier : ::String, "enabledControlIdentifier", required: true

    define_shape_methods
  end

  class UpdateEnabledControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The operation identifier for this `UpdateEnabledControl` operation.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  class UpdateLandingZoneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The landing zone version, for example, 3.2.
    member version : ::String, "version", required: true

    # Specifies the types of remediation actions to apply when updating the
    # landing zone configuration.
    member remediation_types : ::Array((AWS::ControlTower::RemediationType | ::String)), "remediationTypes", converter: ::JSON::ArrayConverter(AWS::ControlTower::Converters::RemediationType)

    # **Required.**
    # The unique identifier of the landing zone.
    member landing_zone_identifier : ::String, "landingZoneIdentifier", required: true

    # The manifest file (JSON) is a text file that describes your Amazon Web
    # Services resources. For an example, review [Launch your landing
    # zone](https://docs.aws.amazon.com/controltower/latest/userguide/lz-api-launch).
    # The example manifest file contains each of the available parameters.
    # The schema for the landing zone's JSON manifest file is not published,
    # by design.
    member manifest : ::AWS::Document, "manifest"

    define_shape_methods
  end

  class UpdateLandingZoneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier assigned to a `UpdateLandingZone` operation. You
    # can use this identifier as an input of `GetLandingZoneOperation` to
    # check the operation's status.
    member operation_identifier : ::String, "operationIdentifier", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input does not satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
