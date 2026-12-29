require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ARCZonalShift
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::AppliedStatus, AppliedStatus,
    {Applied, "APPLIED", ""},
    {NotApplied, "NOT_APPLIED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::AutoshiftAppliedStatus, AutoshiftAppliedStatus,
    {Applied, "APPLIED", ""},
    {NotApplied, "NOT_APPLIED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::AutoshiftExecutionStatus, AutoshiftExecutionStatus,
    {Active, "ACTIVE", ""},
    {Completed, "COMPLETED", ""},
  )

  # A complex structure that lists an autoshift that is currently active for
  # a managed resource and information about the autoshift.
  #
  # For more information, see [How zonal autoshift and practice runs
  # work](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.html)
  # in the Amazon Application Recovery Controller Developer Guide.
  class AutoshiftInResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `appliedStatus` field specifies which application traffic shift is
    # in effect for a resource when there is more than one active traffic
    # shift. There can be more than one application traffic shift in
    # progress at the same time - that is, practice run zonal shifts,
    # customer-initiated zonal shifts, or an autoshift. The `appliedStatus`
    # field for a shift that is in progress for a resource can have one of
    # two values: `APPLIED` or `NOT_APPLIED`. The zonal shift or autoshift
    # that is currently in effect for the resource has an `appliedStatus`
    # set to `APPLIED`.
    #
    # The overall principle for precedence is that zonal shifts that you
    # start as a customer take precedence autoshifts, which take precedence
    # over practice runs. That is, customer-initiated zonal shifts >
    # autoshifts > practice run zonal shifts.
    #
    # For more information, see [How zonal autoshift and practice runs
    # work](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.html)
    # in the Amazon Application Recovery Controller Developer Guide.
    member applied_status : (AWS::ARCZonalShift::AutoshiftAppliedStatus | ::String), "appliedStatus", converter: AWS::ARCZonalShift::Converters::AutoshiftAppliedStatus, required: true

    # **Required.**
    # The Availability Zone (for example, `use1-az1`) that traffic is
    # shifted away from for a resource, when Amazon Web Services starts an
    # autoshift. Until the autoshift ends, traffic for the resource is
    # instead directed to other Availability Zones in the Amazon Web
    # Services Region. An autoshift can end for a resource, for example,
    # when Amazon Web Services ends the autoshift for the Availability Zone
    # or when you disable zonal autoshift for the resource.
    member away_from : ::String, "awayFrom", required: true

    # **Required.**
    # The time (UTC) when the autoshift started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::AutoshiftObserverNotificationStatus, AutoshiftObserverNotificationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Information about an autoshift. Amazon Web Services starts an autoshift
  # to temporarily move traffic for a resource away from an Availability
  # Zone in an Amazon Web Services Region when Amazon Web Services
  # determines that there's an issue in the Availability Zone that could
  # potentially affect customers. You can configure zonal autoshift in ARC
  # for managed resources in your Amazon Web Services account in a Region.
  # Supported Amazon Web Services resources are automatically registered
  # with ARC.
  #
  # Autoshifts are temporary. When the Availability Zone recovers, Amazon
  # Web Services ends the autoshift, and traffic for the resource is no
  # longer directed to the other Availability Zones in the Region.
  #
  # You can stop an autoshift for a resource by disabling zonal autoshift.
  class AutoshiftSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Availability Zone (for example, `use1-az1`) that traffic is
    # shifted away from for a resource when Amazon Web Services starts an
    # autoshift. Until the autoshift ends, traffic for the resource is
    # instead directed to other Availability Zones in the Amazon Web
    # Services Region. An autoshift can end for a resource, for example,
    # when Amazon Web Services ends the autoshift for the Availability Zone
    # or when you disable zonal autoshift for the resource.
    member away_from : ::String, "awayFrom", required: true

    # **Required.**
    # The time (in UTC) when the autoshift started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status for an autoshift.
    member status : (AWS::ARCZonalShift::AutoshiftExecutionStatus | ::String), "status", converter: AWS::ARCZonalShift::Converters::AutoshiftExecutionStatus, required: true

    # The time (in UTC) when the autoshift ended.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CancelPracticeRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of a practice run zonal shift in Amazon Application
    # Recovery Controller that you want to cancel.
    member zonal_shift_id : ::String, "zonalShiftId", ignore_serialize: true, required: true, http: {location: :label, wire: "zonalShiftId"}

    define_shape_methods
  end

  class CancelPracticeRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the practice run zonal shift in Amazon Application
    # Recovery Controller that was canceled.
    member zonal_shift_id : ::String, "zonalShiftId", required: true

    # **Required.**
    # The identifier for the resource that you canceled a practice run zonal
    # shift for. The identifier is the Amazon Resource Name (ARN) for the
    # resource.
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The Availability Zone (for example, `use1-az1`) that traffic was moved
    # away from for a resource that you specified for the practice run.
    member away_from : ::String, "awayFrom", required: true

    # **Required.**
    # The expiry time (expiration time) for an on-demand practice run zonal
    # shift is 30 minutes from the time when you start the practice run,
    # unless you cancel it before that time. However, be aware that the
    # `expiryTime` field for practice run zonal shifts always has a value of
    # 1 minute.
    member expiry_time : ::Time, "expiryTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time (UTC) when the zonal shift starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A status for the practice run that you canceled (expected status is
    # **CANCELED**).
    #
    # The `Status` for a practice run zonal shift can have one of the
    # following values:
    member status : (AWS::ARCZonalShift::ZonalShiftStatus | ::String), "status", converter: AWS::ARCZonalShift::Converters::ZonalShiftStatus, required: true

    # **Required.**
    # The initial comment that you entered about the practice run. Be aware
    # that this comment can be overwritten by Amazon Web Services if the
    # automatic check for balanced capacity fails. For more information, see
    # [Capacity checks for practice
    # runs](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.capacity-check.html)
    # in the Amazon Application Recovery Controller Developer Guide.
    member comment : ::String, "comment", required: true

    define_shape_methods
  end

  class CancelZonalShiftRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The internally-generated identifier of a zonal shift.
    member zonal_shift_id : ::String, "zonalShiftId", ignore_serialize: true, required: true, http: {location: :label, wire: "zonalShiftId"}

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason for the conflict exception.
    member reason : (AWS::ARCZonalShift::ConflictExceptionReason | ::String), "reason", converter: AWS::ARCZonalShift::Converters::ConflictExceptionReason

    # The zonal shift ID associated with the conflict exception.
    member zonal_shift_id : ::String, "zonalShiftId"

    define_shape_methods
  end

  # The request could not be processed because of conflict in the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::ConflictExceptionReason, ConflictExceptionReason,
    {ZonalShiftAlreadyExists, "ZonalShiftAlreadyExists", ""},
    {ZonalShiftStatusNotActive, "ZonalShiftStatusNotActive", ""},
    {SimultaneousZonalShiftsConflict, "SimultaneousZonalShiftsConflict", ""},
    {PracticeConfigurationAlreadyExists, "PracticeConfigurationAlreadyExists", ""},
    {AutoshiftEnabled, "AutoShiftEnabled", ""},
    {PracticeConfigurationDoesNotExist, "PracticeConfigurationDoesNotExist", ""},
    {ZonalAutoshiftActive, "ZonalAutoshiftActive", ""},
    {PracticeOutcomeAlarmsRed, "PracticeOutcomeAlarmsRed", ""},
    {PracticeBlockingAlarmsRed, "PracticeBlockingAlarmsRed", ""},
    {PracticeInBlockedDates, "PracticeInBlockedDates", ""},
    {PracticeInBlockedWindows, "PracticeInBlockedWindows", ""},
    {PracticeOutsideAllowedWindows, "PracticeOutsideAllowedWindows", ""},
  )

  # A control condition is an alarm that you specify for a practice run.
  # When you configure practice runs with zonal autoshift for a resource,
  # you specify Amazon CloudWatch alarms, which you create in CloudWatch to
  # use with the practice run. The alarms that you specify are an *outcome
  # alarm*, to monitor application health during practice runs and,
  # optionally, a *blocking alarm*, to block practice runs from starting or
  # to interrupt a practice run in progress.
  #
  # Control condition alarms do not apply for autoshifts.
  #
  # For more information, see [Considerations when you configure zonal
  # autoshift](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.considerations.html)
  # in the Amazon Application Recovery Controller Developer Guide.
  class ControlCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of alarm specified for a practice run. You can only specify
    # Amazon CloudWatch alarms for practice runs, so the only valid value is
    # `CLOUDWATCH`.
    member type_ : (AWS::ARCZonalShift::ControlConditionType | ::String), "type", converter: AWS::ARCZonalShift::Converters::ControlConditionType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for an Amazon CloudWatch alarm that you
    # specify as a control condition for a practice run.
    member alarm_identifier : ::String, "alarmIdentifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::ControlConditionType, ControlConditionType,
    {Cloudwatch, "CLOUDWATCH", ""},
  )

  class CreatePracticeRunConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the resource that Amazon Web Services shifts traffic
    # for with a practice run zonal shift. The identifier is the Amazon
    # Resource Name (ARN) for the resource.
    #
    # Amazon Application Recovery Controller currently supports enabling the
    # following resources for zonal shift and zonal autoshift:
    #
    # - [Amazon EC2 Auto Scaling
    #   groups](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html)
    # - [Amazon Elastic Kubernetes
    #   Service](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html)
    # - [Application Load
    #   Balancer](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html)
    # - [Network Load
    #   Balancer](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html)
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # Optionally, you can block ARC from starting practice runs for specific
    # windows of days and times.
    #
    # The format for blocked windows is: DAY:HH:SS-DAY:HH:SS. Keep in mind,
    # when you specify dates, that dates and times for practice runs are in
    # UTC. Also, be aware of potential time adjustments that might be
    # required for daylight saving time differences. Separate multiple
    # blocked windows with spaces.
    #
    # For example, say you run business report summaries three days a week.
    # For this scenario, you could set the following recurring days and
    # times as blocked windows, for example: `Mon:00:00-Mon:10:00
    # Wed-20:30-Wed:21:30 Fri-20:30-Fri:21:30`.
    #
    # **Important:**
    #
    # The `blockedWindows` have to start and end on the same day. Windows
    # that span multiple days aren't supported.
    member blocked_windows : ::Array(::String), "blockedWindows"

    # Optionally, you can block ARC from starting practice runs for a
    # resource on specific calendar dates.
    #
    # The format for blocked dates is: YYYY-MM-DD. Keep in mind, when you
    # specify dates, that dates and times for practice runs are in UTC.
    # Separate multiple blocked dates with spaces.
    #
    # For example, if you have an application update scheduled to launch on
    # May 1, 2024, and you don't want practice runs to shift traffic away at
    # that time, you could set a blocked date for `2024-05-01`.
    member blocked_dates : ::Array(::String), "blockedDates"

    # *Blocking alarms* for practice runs are optional alarms that you can
    # specify that block practice runs when one or more of the alarms is in
    # an `ALARM` state.
    member blocking_alarms : ::Array(AWS::ARCZonalShift::ControlCondition), "blockingAlarms"

    # Optionally, you can allow ARC to start practice runs for specific
    # windows of days and times.
    #
    # The format for allowed windows is: DAY:HH:SS-DAY:HH:SS. Keep in mind,
    # when you specify dates, that dates and times for practice runs are in
    # UTC. Also, be aware of potential time adjustments that might be
    # required for daylight saving time differences. Separate multiple
    # allowed windows with spaces.
    #
    # For example, say you want to allow practice runs only on Wednesdays
    # and Fridays from noon to 5 p.m. For this scenario, you could set the
    # following recurring days and times as allowed windows, for example:
    # `Wed-12:00-Wed:17:00 Fri-12:00-Fri:17:00`.
    #
    # **Important:**
    #
    # The `allowedWindows` have to start and end on the same day. Windows
    # that span multiple days aren't supported.
    member allowed_windows : ::Array(::String), "allowedWindows"

    # **Required.**
    # *Outcome alarms* for practice runs are alarms that you specify that
    # end a practice run when one or more of the alarms is in an `ALARM`
    # state.
    #
    # Configure one or more of these alarms to monitor the health of your
    # application when traffic is shifted away from an Availability Zone
    # during each practice run. You should configure these alarms to go into
    # an `ALARM` state if you want to stop a zonal shift, to let traffic for
    # the resource return to the original Availability Zone.
    member outcome_alarms : ::Array(AWS::ARCZonalShift::ControlCondition), "outcomeAlarms", required: true

    define_shape_methods
  end

  class CreatePracticeRunConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you configured the
    # practice run for.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the resource that you configured the practice run for.
    member name : ::String, "name", required: true

    # **Required.**
    # The status for zonal autoshift for a resource. When you specify
    # `ENABLED` for the autoshift status, Amazon Web Services shifts traffic
    # away from shifts away application resource traffic from an
    # Availability Zone, on your behalf, when internal telemetry indicates
    # that there is an Availability Zone impairment that could potentially
    # impact customers.
    #
    # When you enable zonal autoshift, you must also configure practice runs
    # for the resource.
    member zonal_autoshift_status : (AWS::ARCZonalShift::ZonalAutoshiftStatus | ::String), "zonalAutoshiftStatus", converter: AWS::ARCZonalShift::Converters::ZonalAutoshiftStatus, required: true

    # **Required.**
    # A practice run configuration for a resource. Configurations include
    # the outcome alarm that you specify for practice runs, and, optionally,
    # a blocking alarm and blocking dates and windows.
    member practice_run_configuration : AWS::ARCZonalShift::PracticeRunConfiguration, "practiceRunConfiguration", required: true

    define_shape_methods
  end

  class DeletePracticeRunConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the resource that you want to delete the practice
    # run configuration for. The identifier is the Amazon Resource Name
    # (ARN) for the resource.
    member resource_identifier : ::String, "resourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceIdentifier"}

    define_shape_methods
  end

  class DeletePracticeRunConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you deleted the
    # practice run for.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the resource that you deleted the practice run for.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of zonal autoshift for the resource.
    member zonal_autoshift_status : (AWS::ARCZonalShift::ZonalAutoshiftStatus | ::String), "zonalAutoshiftStatus", converter: AWS::ARCZonalShift::Converters::ZonalAutoshiftStatus, required: true

    define_shape_methods
  end

  class GetAutoshiftObserverNotificationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAutoshiftObserverNotificationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of autoshift observer notification. If the status is
    # `ENABLED`, ARC includes all autoshift events when you use the Amazon
    # EventBridge pattern `Autoshift In Progress`. When the status is
    # `DISABLED`, ARC includes only autoshift events for autoshifts when one
    # or more of your resources is included in the autoshift.
    member status : (AWS::ARCZonalShift::AutoshiftObserverNotificationStatus | ::String), "status", converter: AWS::ARCZonalShift::Converters::AutoshiftObserverNotificationStatus, required: true

    define_shape_methods
  end

  class GetManagedResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the resource that Amazon Web Services shifts
    # traffic for. The identifier is the Amazon Resource Name (ARN) for the
    # resource.
    #
    # Amazon Application Recovery Controller currently supports enabling the
    # following resources for zonal shift and zonal autoshift:
    #
    # - [Amazon EC2 Auto Scaling
    #   groups](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html)
    # - [Amazon Elastic Kubernetes
    #   Service](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html)
    # - [Application Load
    #   Balancer](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html)
    # - [Network Load
    #   Balancer](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html)
    member resource_identifier : ::String, "resourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceIdentifier"}

    define_shape_methods
  end

  class GetManagedResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A collection of key-value pairs that indicate whether resources are
    # active in Availability Zones or not. The key name is the Availability
    # Zone where the resource is deployed. The value is 1 or 0.
    member applied_weights : ::Hash(::String, ::Float32), "appliedWeights", converter: ::JSON::HashValueConverter(AWS::JSON::Float32Converter), required: true

    # **Required.**
    # The zonal shifts that are currently active for a resource.
    member zonal_shifts : ::Array(AWS::ARCZonalShift::ZonalShiftInResource), "zonalShifts", required: true

    # The Amazon Resource Name (ARN) for the resource.
    member arn : ::String, "arn"

    # The name of the resource.
    member name : ::String, "name"

    # An array of the autoshifts that are active for the resource.
    member autoshifts : ::Array(AWS::ARCZonalShift::AutoshiftInResource), "autoshifts"

    # The practice run configuration for zonal autoshift that's associated
    # with the resource.
    member practice_run_configuration : AWS::ARCZonalShift::PracticeRunConfiguration, "practiceRunConfiguration"

    # The status for zonal autoshift for a resource. When the autoshift
    # status is `ENABLED`, Amazon Web Services shifts traffic for a resource
    # away from an Availability Zone, on your behalf, when Amazon Web
    # Services determines that there's an issue in the Availability Zone
    # that could potentially affect customers.
    member zonal_autoshift_status : (AWS::ARCZonalShift::ZonalAutoshiftStatus | ::String), "zonalAutoshiftStatus", converter: AWS::ARCZonalShift::Converters::ZonalAutoshiftStatus

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # There was an internal server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListAutoshiftsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The status of the autoshift.
    member status : (AWS::ARCZonalShift::AutoshiftExecutionStatus | ::String), "status", converter: AWS::ARCZonalShift::Converters::AutoshiftExecutionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAutoshiftsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The items in the response list.
    member items : ::Array(AWS::ARCZonalShift::AutoshiftSummary), "items"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListManagedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The items in the response list.
    member items : ::Array(AWS::ARCZonalShift::ManagedResourceSummary), "items", required: true

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListZonalShiftsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A status for a zonal shift.
    #
    # The `Status` for a zonal shift can have one of the following values:
    #
    # - **ACTIVE**: The zonal shift has been started and is active.
    # - **EXPIRED**: The zonal shift has expired (the expiry time was
    #   exceeded).
    # - **CANCELED**: The zonal shift was canceled.
    member status : (AWS::ARCZonalShift::ZonalShiftStatus | ::String), "status", converter: AWS::ARCZonalShift::Converters::ZonalShiftStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The identifier for the resource that you want to list zonal shifts
    # for. The identifier is the Amazon Resource Name (ARN) for the
    # resource.
    member resource_identifier : ::String, "resourceIdentifier", ignore_serialize: true, http: {location: :query, wire: "resourceIdentifier"}

    define_shape_methods
  end

  class ListZonalShiftsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The items in the response list.
    member items : ::Array(AWS::ARCZonalShift::ZonalShiftSummary), "items"

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `nextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `nextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A complex structure for a managed resource in an Amazon Web Services
  # account with information about zonal shifts and autoshifts.
  #
  # You can start a zonal shift in ARC for a managed resource to temporarily
  # move traffic for the resource away from an Availability Zone in an
  # Amazon Web Services Region. You can also configure zonal autoshift for a
  # managed resource.
  #
  # **Note:**
  #
  # At this time, managed resources are Amazon EC2 Auto Scaling groups,
  # Amazon Elastic Kubernetes Service, Network Load Balancers, and
  # Application Load Balancer.
  class ManagedResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Availability Zones that a resource is deployed in.
    member availability_zones : ::Array(::String), "availabilityZones", required: true

    # The Amazon Resource Name (ARN) for the managed resource.
    member arn : ::String, "arn"

    # The name of the managed resource.
    member name : ::String, "name"

    # A collection of key-value pairs that indicate whether resources are
    # active in Availability Zones or not. The key name is the Availability
    # Zone where the resource is deployed. The value is 1 or 0.
    member applied_weights : ::Hash(::String, ::Float32), "appliedWeights", converter: ::JSON::HashValueConverter(AWS::JSON::Float32Converter)

    # An array of the zonal shifts for a resource.
    member zonal_shifts : ::Array(AWS::ARCZonalShift::ZonalShiftInResource), "zonalShifts"

    # An array of the autoshifts that have been completed for a resource.
    member autoshifts : ::Array(AWS::ARCZonalShift::AutoshiftInResource), "autoshifts"

    # The status of autoshift for a resource. When you configure zonal
    # autoshift for a resource, you can set the value of the status to
    # `ENABLED` or `DISABLED`.
    member zonal_autoshift_status : (AWS::ARCZonalShift::ZonalAutoshiftStatus | ::String), "zonalAutoshiftStatus", converter: AWS::ARCZonalShift::Converters::ZonalAutoshiftStatus

    # This status tracks whether a practice run configuration exists for a
    # resource. When you configure a practice run for a resource so that a
    # practice run configuration exists, ARC sets this value to `ENABLED`.
    # If a you have not configured a practice run for the resource, or
    # delete a practice run configuration, ARC sets the value to `DISABLED`.
    #
    # ARC updates this status; you can't set a practice run status to
    # `ENABLED` or `DISABLED`.
    member practice_run_status : (AWS::ARCZonalShift::ZonalAutoshiftStatus | ::String), "practiceRunStatus", converter: AWS::ARCZonalShift::Converters::ZonalAutoshiftStatus

    define_shape_methods
  end

  # A practice run configuration for a resource includes the Amazon
  # CloudWatch alarms that you've specified for a practice run, as well as
  # any blocked dates or blocked windows for the practice run. When a
  # resource has a practice run configuration, ARC shifts traffic for the
  # resource weekly for practice runs.
  #
  # Practice runs are required for zonal autoshift. The zonal shifts that
  # ARC starts for practice runs help you to ensure that shifting away
  # traffic from an Availability Zone during an autoshift is safe for your
  # application.
  #
  # You can update or delete a practice run configuration. Before you delete
  # a practice run configuration, you must disable zonal autoshift for the
  # resource. A practice run configuration is required when zonal autoshift
  # is enabled.
  class PracticeRunConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # *Outcome alarms* for practice runs are alarms that you specify that
    # end a practice run when one or more of the alarms is in an `ALARM`
    # state.
    member outcome_alarms : ::Array(AWS::ARCZonalShift::ControlCondition), "outcomeAlarms", required: true

    # *Blocking alarms* for practice runs are optional alarms that you can
    # specify that block practice runs when one or more of the alarms is in
    # an `ALARM` state.
    member blocking_alarms : ::Array(AWS::ARCZonalShift::ControlCondition), "blockingAlarms"

    # An array of one or more windows of days and times that you can block
    # ARC from starting practice runs for a resource.
    #
    # Specify the blocked windows in UTC, using the format
    # `DAY:HH:MM-DAY:HH:MM`, separated by spaces. For example,
    # `MON:18:30-MON:19:30 TUE:18:30-TUE:19:30`.
    #
    # The `blockedWindows` have to start and end on the same day. Windows
    # that span multiple days aren't supported.
    member blocked_windows : ::Array(::String), "blockedWindows"

    # An array of one or more windows of days and times that you can allow
    # ARC to start practice runs for a resource.
    #
    # For example, say you want to allow practice runs only on Wednesdays
    # and Fridays from noon to 5 p.m. For this scenario, you could set the
    # following recurring days and times as allowed windows, for example:
    # `Wed-12:00-Wed:17:00 Fri-12:00-Fri:17:00`.
    #
    # The `allowedWindows` have to start and end on the same day. Windows
    # that span multiple days aren't supported.
    member allowed_windows : ::Array(::String), "allowedWindows"

    # An array of one or more dates that you can specify when Amazon Web
    # Services does not start practice runs for a resource.
    #
    # Specify blocked dates, in UTC, in the format `YYYY-MM-DD`, separated
    # by spaces.
    member blocked_dates : ::Array(::String), "blockedDates", default: ::Array(::String).new

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::PracticeRunOutcome, PracticeRunOutcome,
    {Failed, "FAILED", ""},
    {Interrupted, "INTERRUPTED", ""},
    {Pending, "PENDING", ""},
    {Succeeded, "SUCCEEDED", ""},
    {CapacityCheckFailed, "CAPACITY_CHECK_FAILED", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input requested a resource that was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::ShiftType, ShiftType,
    {ZonalShift, "ZONAL_SHIFT", ""},
    {PracticeRun, "PRACTICE_RUN", ""},
    {FisExperiment, "FIS_EXPERIMENT", ""},
    {ZonalAutoshift, "ZONAL_AUTOSHIFT", ""},
  )

  class StartPracticeRunRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the resource that you want to start a practice run
    # zonal shift for. The identifier is the Amazon Resource Name (ARN) for
    # the resource.
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The Availability Zone (for example, `use1-az1`) that traffic is
    # shifted away from for the resource that you specify for the practice
    # run.
    member away_from : ::String, "awayFrom", required: true

    # **Required.**
    # The initial comment that you enter about the practice run. Be aware
    # that this comment can be overwritten by Amazon Web Services if the
    # automatic check for balanced capacity fails. For more information, see
    # [Capacity checks for practice
    # runs](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.capacity-check.html)
    # in the Amazon Application Recovery Controller Developer Guide.
    member comment : ::String, "comment", required: true

    define_shape_methods
  end

  class StartPracticeRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of a practice run zonal shift.
    member zonal_shift_id : ::String, "zonalShiftId", required: true

    # **Required.**
    # The identifier for the resource that you want to shift traffic for.
    # The identifier is the Amazon Resource Name (ARN) for the resource.
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The Availability Zone (for example, `use1-az1`) that traffic is
    # shifted away from for the resource that you specify for the practice
    # run.
    member away_from : ::String, "awayFrom", required: true

    # **Required.**
    # The expiry time (expiration time) for an on-demand practice run zonal
    # shift is 30 minutes from the time when you start the practice run,
    # unless you cancel it before that time. However, be aware that the
    # `expiryTime` field for practice run zonal shifts always has a value of
    # 1 minute.
    member expiry_time : ::Time, "expiryTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time (UTC) when the zonal shift starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A status for the practice run (expected status is **ACTIVE**).
    member status : (AWS::ARCZonalShift::ZonalShiftStatus | ::String), "status", converter: AWS::ARCZonalShift::Converters::ZonalShiftStatus, required: true

    # **Required.**
    # The initial comment that you enter about the practice run. Be aware
    # that this comment can be overwritten by Amazon Web Services if the
    # automatic check for balanced capacity fails. For more information, see
    # [Capacity checks for practice
    # runs](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.capacity-check.html)
    # in the Amazon Application Recovery Controller Developer Guide.
    member comment : ::String, "comment", required: true

    define_shape_methods
  end

  class StartZonalShiftRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the resource that Amazon Web Services shifts
    # traffic for. The identifier is the Amazon Resource Name (ARN) for the
    # resource.
    #
    # Amazon Application Recovery Controller currently supports enabling the
    # following resources for zonal shift and zonal autoshift:
    #
    # - [Amazon EC2 Auto Scaling
    #   groups](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html)
    # - [Amazon Elastic Kubernetes
    #   Service](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html)
    # - [Application Load
    #   Balancer](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html)
    # - [Network Load
    #   Balancer](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html)
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The Availability Zone (for example, `use1-az1`) that traffic is moved
    # away from for a resource when you start a zonal shift. Until the zonal
    # shift expires or you cancel it, traffic for the resource is instead
    # moved to other Availability Zones in the Amazon Web Services Region.
    member away_from : ::String, "awayFrom", required: true

    # **Required.**
    # The length of time that you want a zonal shift to be active, which ARC
    # converts to an expiry time (expiration time). Zonal shifts are
    # temporary. You can set a zonal shift to be active initially for up to
    # three days (72 hours).
    #
    # If you want to still keep traffic away from an Availability Zone, you
    # can update the zonal shift and set a new expiration. You can also
    # cancel a zonal shift, before it expires, for example, if you're ready
    # to restore traffic to the Availability Zone.
    #
    # To set a length of time for a zonal shift to be active, specify a
    # whole number, and then one of the following, with no space:
    #
    # - **A lowercase letter m:** To specify that the value is in minutes.
    # - **A lowercase letter h:** To specify that the value is in hours.
    #
    # For example: `20h` means the zonal shift expires in 20 hours. `120m`
    # means the zonal shift expires in 120 minutes (2 hours).
    member expires_in : ::String, "expiresIn", required: true

    # **Required.**
    # A comment that you enter about the zonal shift. Only the latest
    # comment is retained; no comment history is maintained. A new comment
    # overwrites any existing comment string.
    member comment : ::String, "comment", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UpdateAutoshiftObserverNotificationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status to set for autoshift observer notification. If the status
    # is `ENABLED`, ARC includes all autoshift events when you use the
    # Amazon EventBridge pattern `Autoshift In Progress`. When the status is
    # `DISABLED`, ARC includes only autoshift events for autoshifts when one
    # or more of your resources is included in the autoshift.
    member status : (AWS::ARCZonalShift::AutoshiftObserverNotificationStatus | ::String), "status", converter: AWS::ARCZonalShift::Converters::AutoshiftObserverNotificationStatus, required: true

    define_shape_methods
  end

  class UpdateAutoshiftObserverNotificationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status for autoshift observer notification.
    member status : (AWS::ARCZonalShift::AutoshiftObserverNotificationStatus | ::String), "status", converter: AWS::ARCZonalShift::Converters::AutoshiftObserverNotificationStatus, required: true

    define_shape_methods
  end

  class UpdatePracticeRunConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the resource that you want to update the practice
    # run configuration for. The identifier is the Amazon Resource Name
    # (ARN) for the resource.
    member resource_identifier : ::String, "resourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceIdentifier"}

    # Add, change, or remove windows of days and times for when you can,
    # optionally, block ARC from starting a practice run for a resource.
    #
    # The format for blocked windows is: DAY:HH:SS-DAY:HH:SS. Keep in mind,
    # when you specify dates, that dates and times for practice runs are in
    # UTC. Also, be aware of potential time adjustments that might be
    # required for daylight saving time differences. Separate multiple
    # blocked windows with spaces.
    #
    # For example, say you run business report summaries three days a week.
    # For this scenario, you might set the following recurring days and
    # times as blocked windows, for example: `MON-20:30-21:30
    # WED-20:30-21:30 FRI-20:30-21:30`.
    member blocked_windows : ::Array(::String), "blockedWindows"

    # Add, change, or remove blocked dates for a practice run in zonal
    # autoshift.
    #
    # Optionally, you can block practice runs for specific calendar dates.
    # The format for blocked dates is: YYYY-MM-DD. Keep in mind, when you
    # specify dates, that dates and times for practice runs are in UTC.
    # Separate multiple blocked dates with spaces.
    #
    # For example, if you have an application update scheduled to launch on
    # May 1, 2024, and you don't want practice runs to shift traffic away at
    # that time, you could set a blocked date for `2024-05-01`.
    member blocked_dates : ::Array(::String), "blockedDates"

    # Add, change, or remove the Amazon CloudWatch alarms that you
    # optionally specify as the blocking alarms for practice runs.
    member blocking_alarms : ::Array(AWS::ARCZonalShift::ControlCondition), "blockingAlarms"

    # Add, change, or remove windows of days and times for when you can,
    # optionally, allow ARC to start a practice run for a resource.
    #
    # The format for allowed windows is: DAY:HH:SS-DAY:HH:SS. Keep in mind,
    # when you specify dates, that dates and times for practice runs are in
    # UTC. Also, be aware of potential time adjustments that might be
    # required for daylight saving time differences. Separate multiple
    # allowed windows with spaces.
    #
    # For example, say you want to allow practice runs only on Wednesdays
    # and Fridays from noon to 5 p.m. For this scenario, you could set the
    # following recurring days and times as allowed windows, for example:
    # `Wed-12:00-Wed:17:00 Fri-12:00-Fri:17:00`.
    #
    # **Important:**
    #
    # The `allowedWindows` have to start and end on the same day. Windows
    # that span multiple days aren't supported.
    member allowed_windows : ::Array(::String), "allowedWindows"

    # Specify one or more Amazon CloudWatch alarms as the outcome alarms for
    # practice runs.
    member outcome_alarms : ::Array(AWS::ARCZonalShift::ControlCondition), "outcomeAlarms"

    define_shape_methods
  end

  class UpdatePracticeRunConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you updated the
    # practice run for.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the resource that you updated the practice run for.
    member name : ::String, "name", required: true

    # **Required.**
    # The zonal autoshift status for the resource that you updated the
    # practice run for.
    member zonal_autoshift_status : (AWS::ARCZonalShift::ZonalAutoshiftStatus | ::String), "zonalAutoshiftStatus", converter: AWS::ARCZonalShift::Converters::ZonalAutoshiftStatus, required: true

    # **Required.**
    # The practice run configuration that was updated.
    member practice_run_configuration : AWS::ARCZonalShift::PracticeRunConfiguration, "practiceRunConfiguration", required: true

    define_shape_methods
  end

  class UpdateZonalAutoshiftConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the resource that you want to update the zonal
    # autoshift configuration for. The identifier is the Amazon Resource
    # Name (ARN) for the resource.
    member resource_identifier : ::String, "resourceIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceIdentifier"}

    # **Required.**
    # The zonal autoshift status for the resource that you want to update
    # the zonal autoshift configuration for. Choose `ENABLED` to authorize
    # Amazon Web Services to shift away resource traffic for an application
    # from an Availability Zone during events, on your behalf, to help
    # reduce time to recovery.
    member zonal_autoshift_status : (AWS::ARCZonalShift::ZonalAutoshiftStatus | ::String), "zonalAutoshiftStatus", converter: AWS::ARCZonalShift::Converters::ZonalAutoshiftStatus, required: true

    define_shape_methods
  end

  class UpdateZonalAutoshiftConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the resource that you updated the zonal autoshift
    # configuration for. The identifier is the Amazon Resource Name (ARN)
    # for the resource.
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The updated zonal autoshift status for the resource.
    member zonal_autoshift_status : (AWS::ARCZonalShift::ZonalAutoshiftStatus | ::String), "zonalAutoshiftStatus", converter: AWS::ARCZonalShift::Converters::ZonalAutoshiftStatus, required: true

    define_shape_methods
  end

  class UpdateZonalShiftRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of a zonal shift.
    member zonal_shift_id : ::String, "zonalShiftId", ignore_serialize: true, required: true, http: {location: :label, wire: "zonalShiftId"}

    # A comment that you enter about the zonal shift. Only the latest
    # comment is retained; no comment history is maintained. A new comment
    # overwrites any existing comment string.
    member comment : ::String, "comment"

    # The length of time that you want a zonal shift to be active, which ARC
    # converts to an expiry time (expiration time). Zonal shifts are
    # temporary. You can set a zonal shift to be active initially for up to
    # three days (72 hours).
    #
    # If you want to still keep traffic away from an Availability Zone, you
    # can update the zonal shift and set a new expiration. You can also
    # cancel a zonal shift, before it expires, for example, if you're ready
    # to restore traffic to the Availability Zone.
    #
    # To set a length of time for a zonal shift to be active, specify a
    # whole number, and then one of the following, with no space:
    #
    # - **A lowercase letter m:** To specify that the value is in minutes.
    # - **A lowercase letter h:** To specify that the value is in hours.
    #
    # For example: `20h` means the zonal shift expires in 20 hours. `120m`
    # means the zonal shift expires in 120 minutes (2 hours).
    member expires_in : ::String, "expiresIn"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason for the validation exception.
    member reason : (AWS::ARCZonalShift::ValidationExceptionReason | ::String), "reason", converter: AWS::ARCZonalShift::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::ValidationExceptionReason, ValidationExceptionReason,
    {InvalidExpiresIn, "InvalidExpiresIn", ""},
    {InvalidStatus, "InvalidStatus", ""},
    {MissingValue, "MissingValue", ""},
    {InvalidToken, "InvalidToken", ""},
    {InvalidResourceIdentifier, "InvalidResourceIdentifier", ""},
    {InvalidAz, "InvalidAz", ""},
    {UnsupportedAz, "UnsupportedAz", ""},
    {InvalidAlarmCondition, "InvalidAlarmCondition", ""},
    {InvalidConditionType, "InvalidConditionType", ""},
    {InvalidPracticeBlocker, "InvalidPracticeBlocker", ""},
    {FisExperimentUpdateNotAllowed, "FISExperimentUpdateNotAllowed", ""},
    {AutoshiftUpdateNotAllowed, "AutoshiftUpdateNotAllowed", ""},
    {UnsupportedPracticeCancelShiftType, "UnsupportedPracticeCancelShiftType", ""},
    {InvalidPracticeAllowedWindow, "InvalidPracticeAllowedWindow", ""},
    {ConflictingPracticeWindows, "InvalidPracticeWindows", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::ZonalAutoshiftStatus, ZonalAutoshiftStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class ZonalShift
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of a zonal shift.
    member zonal_shift_id : ::String, "zonalShiftId", required: true

    # **Required.**
    # The identifier for the resource that Amazon Web Services shifts
    # traffic for. The identifier is the Amazon Resource Name (ARN) for the
    # resource.
    #
    # Amazon Application Recovery Controller currently supports enabling the
    # following resources for zonal shift and zonal autoshift:
    #
    # - [Amazon EC2 Auto Scaling
    #   groups](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html)
    # - [Amazon Elastic Kubernetes
    #   Service](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html)
    # - [Application Load
    #   Balancer](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html)
    # - [Network Load
    #   Balancer](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html)
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The Availability Zone (for example, `use1-az1`) that traffic is moved
    # away from for a resource when you start a zonal shift. Until the zonal
    # shift expires or you cancel it, traffic for the resource is instead
    # moved to other Availability Zones in the Amazon Web Services Region.
    member away_from : ::String, "awayFrom", required: true

    # **Required.**
    # The expiry time (expiration time) for a customer-initiated zonal
    # shift. A zonal shift is temporary and must be set to expire when you
    # start the zonal shift. You can initially set a zonal shift to expire
    # in a maximum of three days (72 hours). However, you can update a zonal
    # shift to set a new expiration at any time.
    #
    # When you start a zonal shift, you specify how long you want it to be
    # active, which ARC converts to an expiry time (expiration time). You
    # can cancel a zonal shift when you're ready to restore traffic to the
    # Availability Zone, or just wait for it to expire. Or you can update
    # the zonal shift to specify another length of time to expire in.
    member expiry_time : ::Time, "expiryTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time (UTC) when the zonal shift starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A status for a zonal shift.
    #
    # The `Status` for a zonal shift can have one of the following values:
    #
    # - **ACTIVE:** The zonal shift has been started and is active.
    # - **EXPIRED:** The zonal shift has expired (the expiry time was
    #   exceeded).
    # - **CANCELED:** The zonal shift was canceled.
    member status : (AWS::ARCZonalShift::ZonalShiftStatus | ::String), "status", converter: AWS::ARCZonalShift::Converters::ZonalShiftStatus, required: true

    # **Required.**
    # A comment that you enter about the zonal shift. Only the latest
    # comment is retained; no comment history is maintained. A new comment
    # overwrites any existing comment string.
    member comment : ::String, "comment", required: true

    define_shape_methods
  end

  # A complex structure that lists the zonal shifts for a managed resource
  # and their statuses for the resource.
  class ZonalShiftInResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `appliedStatus` field specifies which application traffic shift is
    # in effect for a resource when there is more than one active traffic
    # shift. There can be more than one application traffic shift in
    # progress at the same time - that is, practice run zonal shifts,
    # customer-initiated zonal shifts, or an autoshift. The `appliedStatus`
    # field for a shift that is in progress for a resource can have one of
    # two values: `APPLIED` or `NOT_APPLIED`. The zonal shift or autoshift
    # that is currently in effect for the resource has an `appliedStatus`
    # set to `APPLIED`.
    #
    # The overall principle for precedence is that zonal shifts that you
    # start as a customer take precedence autoshifts, which take precedence
    # over practice runs. That is, customer-initiated zonal shifts >
    # autoshifts > practice run zonal shifts.
    #
    # For more information, see [How zonal autoshift and practice runs
    # work](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.html)
    # in the Amazon Application Recovery Controller Developer Guide.
    member applied_status : (AWS::ARCZonalShift::AppliedStatus | ::String), "appliedStatus", converter: AWS::ARCZonalShift::Converters::AppliedStatus, required: true

    # **Required.**
    # The identifier of a zonal shift.
    member zonal_shift_id : ::String, "zonalShiftId", required: true

    # **Required.**
    # The identifier for the resource to include in a zonal shift. The
    # identifier is the Amazon Resource Name (ARN) for the resource.
    #
    # Amazon Application Recovery Controller currently supports enabling the
    # following resources for zonal shift and zonal autoshift:
    #
    # - [Amazon EC2 Auto Scaling
    #   groups](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html)
    # - [Amazon Elastic Kubernetes
    #   Service](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html)
    # - [Application Load
    #   Balancer](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html)
    # - [Network Load
    #   Balancer](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html)
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The Availability Zone (for example, `use1-az1`) that traffic is moved
    # away from for a resource when you start a zonal shift. Until the zonal
    # shift expires or you cancel it, traffic for the resource is instead
    # moved to other Availability Zones in the Amazon Web Services Region.
    member away_from : ::String, "awayFrom", required: true

    # **Required.**
    # The expiry time (expiration time) for a customer-initiated zonal
    # shift. A zonal shift is temporary and must be set to expire when you
    # start the zonal shift. You can initially set a zonal shift to expire
    # in a maximum of three days (72 hours). However, you can update a zonal
    # shift to set a new expiration at any time.
    #
    # When you start a zonal shift, you specify how long you want it to be
    # active, which ARC converts to an expiry time (expiration time). You
    # can cancel a zonal shift when you're ready to restore traffic to the
    # Availability Zone, or just wait for it to expire. Or you can update
    # the zonal shift to specify another length of time to expire in.
    member expiry_time : ::Time, "expiryTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time (UTC) when the zonal shift starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A comment that you enter for a customer-initiated zonal shift. Only
    # the latest comment is retained; no comment history is maintained. That
    # is, a new comment overwrites any existing comment string.
    member comment : ::String, "comment", required: true

    # Defines the zonal shift type.
    member shift_type : (AWS::ARCZonalShift::ShiftType | ::String), "shiftType", converter: AWS::ARCZonalShift::Converters::ShiftType

    # The outcome, or end state, returned for a practice run. The following
    # values can be returned:
    #
    # - **PENDING:** Outcome value when a practice run is in progress.
    # - **SUCCEEDED:** Outcome value when the outcome alarm specified for
    #   the practice run configuration does not go into an `ALARM` state
    #   during the practice run, and the practice run was not interrupted
    #   before it completed the expected 30 minute zonal shift.
    # - **INTERRUPTED:** Outcome value when the practice run was stopped
    #   before the expected 30 minute zonal shift duration, or there was
    #   another problem with the practice run that created an inconclusive
    #   outcome.
    # - **FAILED:** Outcome value when the outcome alarm specified for the
    #   practice run configuration goes into an `ALARM` state during the
    #   practice run, and the practice run was not interrupted before it
    #   completed.
    # - **CAPACITY_CHECK_FAILED:** The check for balanced capacity across
    #   Availability Zones for your load balancing and Auto Scaling group
    #   resources failed.
    #
    # For more information about practice run outcomes, see [Considerations
    # when you configure zonal
    # autoshift](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.configure.html)
    # in the Amazon Application Recovery Controller Developer Guide.
    member practice_run_outcome : (AWS::ARCZonalShift::PracticeRunOutcome | ::String), "practiceRunOutcome", converter: AWS::ARCZonalShift::Converters::PracticeRunOutcome

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ARCZonalShift::ZonalShiftStatus, ZonalShiftStatus,
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
    {Canceled, "CANCELED", ""},
  )

  # Lists information about zonal shifts in Amazon Application Recovery
  # Controller, including zonal shifts that you start yourself and zonal
  # shifts that ARC starts on your behalf for practice runs with zonal
  # autoshift.
  #
  # Zonal shifts are temporary, including customer-initiated zonal shifts
  # and the zonal autoshift practice run zonal shifts that ARC starts
  # weekly, on your behalf. A zonal shift that a customer starts can be
  # active for up to three days (72 hours). A practice run zonal shift has a
  # 30 minute duration.
  class ZonalShiftSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of a zonal shift.
    member zonal_shift_id : ::String, "zonalShiftId", required: true

    # **Required.**
    # The identifier for the resource to include in a zonal shift. The
    # identifier is the Amazon Resource Name (ARN) for the resource.
    #
    # Amazon Application Recovery Controller currently supports enabling the
    # following resources for zonal shift and zonal autoshift:
    #
    # - [Amazon EC2 Auto Scaling
    #   groups](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.ec2-auto-scaling-groups.html)
    # - [Amazon Elastic Kubernetes
    #   Service](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.eks.html)
    # - [Application Load
    #   Balancers](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.app-load-balancers.html)
    # - [Network Load
    #   Balancers](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.resource-types.network-load-balancers.html)
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The Availability Zone (for example, `use1-az1`) that traffic is moved
    # away from for a resource when you start a zonal shift. Until the zonal
    # shift expires or you cancel it, traffic for the resource is instead
    # moved to other Availability Zones in the Amazon Web Services Region.
    member away_from : ::String, "awayFrom", required: true

    # **Required.**
    # The expiry time (expiration time) for a customer-initiated zonal
    # shift. A zonal shift is temporary and must be set to expire when you
    # start the zonal shift. You can initially set a zonal shift to expire
    # in a maximum of three days (72 hours). However, you can update a zonal
    # shift to set a new expiration at any time.
    #
    # When you start a zonal shift, you specify how long you want it to be
    # active, which ARC converts to an expiry time (expiration time). You
    # can cancel a zonal shift when you're ready to restore traffic to the
    # Availability Zone, or just wait for it to expire. Or you can update
    # the zonal shift to specify another length of time to expire in.
    member expiry_time : ::Time, "expiryTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time (UTC) when the zonal shift starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A status for a zonal shift.
    #
    # The `Status` for a zonal shift can have one of the following values:
    #
    # - **ACTIVE:** The zonal shift has been started and is active.
    # - **EXPIRED:** The zonal shift has expired (the expiry time was
    #   exceeded).
    # - **CANCELED:** The zonal shift was canceled.
    member status : (AWS::ARCZonalShift::ZonalShiftStatus | ::String), "status", converter: AWS::ARCZonalShift::Converters::ZonalShiftStatus, required: true

    # **Required.**
    # A comment that you enter about the zonal shift. Only the latest
    # comment is retained; no comment history is maintained. That is, a new
    # comment overwrites any existing comment string.
    member comment : ::String, "comment", required: true

    # Defines the zonal shift type.
    member shift_type : (AWS::ARCZonalShift::ShiftType | ::String), "shiftType", converter: AWS::ARCZonalShift::Converters::ShiftType

    # The outcome, or end state, of a practice run. The following values can
    # be returned:
    #
    # - **PENDING:** Outcome value when the practice run is in progress.
    # - **SUCCEEDED:** Outcome value when the outcome alarm specified for
    #   the practice run configuration does not go into an `ALARM` state
    #   during the practice run, and the practice run was not interrupted
    #   before it completed.
    # - **INTERRUPTED:** Outcome value when the practice run did not run for
    #   the expected 30 minutes or there was another problem with the
    #   practice run that created an inconclusive outcome.
    # - **FAILED:** Outcome value when the outcome alarm specified for the
    #   practice run configuration goes into an `ALARM` state during the
    #   practice run, and the practice run was not interrupted before it
    #   completed.
    # - **CAPACITY_CHECK_FAILED:** The check for balanced capacity across
    #   Availability Zones for your load balancing and Auto Scaling group
    #   resources failed.
    #
    # For more information about practice run outcomes, see [Considerations
    # when you configure zonal
    # autoshift](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.configure.html)
    # in the Amazon Application Recovery Controller Developer Guide.
    member practice_run_outcome : (AWS::ARCZonalShift::PracticeRunOutcome | ::String), "practiceRunOutcome", converter: AWS::ARCZonalShift::Converters::PracticeRunOutcome

    define_shape_methods
  end
end
