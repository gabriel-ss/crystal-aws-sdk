require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ControlTower
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("controltower", config, sdk_id: "ControlTower")
    end

    private RETRYABLE_ERRORS_DISABLECONTROL             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISABLECONTROL            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETBASELINEOPERATION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETBASELINEOPERATION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETBASELINE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETBASELINE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBASELINES              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTBASELINES             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONTROLOPERATION        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCONTROLOPERATION       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONTROLOPERATIONS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCONTROLOPERATIONS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ENABLEBASELINE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ENABLEBASELINE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENABLEDBASELINE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENABLEDBASELINE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENABLEDBASELINE      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEENABLEDBASELINE     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISABLEBASELINE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISABLEBASELINE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENABLEDBASELINES       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENABLEDBASELINES      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RESETENABLEDBASELINE       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RESETENABLEDBASELINE      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ENABLECONTROL              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ENABLECONTROL             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETENABLEDCONTROL          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETENABLEDCONTROL         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEENABLEDCONTROL       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEENABLEDCONTROL      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTENABLEDCONTROLS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTENABLEDCONTROLS       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RESETENABLEDCONTROL        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RESETENABLEDCONTROL       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETLANDINGZONEOPERATION    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETLANDINGZONEOPERATION   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLANDINGZONEOPERATIONS  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTLANDINGZONEOPERATIONS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATELANDINGZONE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATELANDINGZONE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETLANDINGZONE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETLANDINGZONE            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELANDINGZONE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATELANDINGZONE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELANDINGZONE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETELANDINGZONE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLANDINGZONES           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTLANDINGZONES          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_RESETLANDINGZONE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_RESETLANDINGZONE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE        = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                = ::Set(::String){"InternalServerException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE              = ::Set(::String){"InternalServerException"}
    # This API call turns off a control. It starts an asynchronous operation
    # that deletes Amazon Web Services resources on the specified
    # organizational unit and the accounts it contains. The resources will
    # vary according to the control that you specify. For usage examples,
    # see the [Controls Reference
    # Guide](https://docs.aws.amazon.com/controltower/latest/controlreference/control-api-examples-short.html).
    rest_operation disable_control, "DisableControl", ::AWS::ControlTower::DisableControlRequest, ::AWS::ControlTower::DisableControlResponse, "POST", "/disable-control",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLECONTROL, throttling_error_codes: THROTTLING_ERRORS_DISABLECONTROL}

    # Returns the details of an asynchronous baseline operation, as
    # initiated by any of these APIs: `EnableBaseline`, `DisableBaseline`,
    # `UpdateEnabledBaseline`, `ResetEnabledBaseline`. A status message is
    # displayed in case of operation failure. For usage examples, see [the
    # Amazon Web Services Control Tower User
    # Guide](https://docs.aws.amazon.com/controltower/latest/userguide/baseline-api-examples.html).
    rest_operation get_baseline_operation, "GetBaselineOperation", ::AWS::ControlTower::GetBaselineOperationRequest, ::AWS::ControlTower::GetBaselineOperationResponse, "POST", "/get-baseline-operation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBASELINEOPERATION, throttling_error_codes: THROTTLING_ERRORS_GETBASELINEOPERATION}

    # Retrieve details about an existing `Baseline` resource by specifying
    # its identifier. For usage examples, see [the Amazon Web Services
    # Control Tower User
    # Guide](https://docs.aws.amazon.com/controltower/latest/userguide/baseline-api-examples.html).
    rest_operation get_baseline, "GetBaseline", ::AWS::ControlTower::GetBaselineRequest, ::AWS::ControlTower::GetBaselineResponse, "POST", "/get-baseline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBASELINE, throttling_error_codes: THROTTLING_ERRORS_GETBASELINE}

    # Returns a summary list of all available baselines. For usage examples,
    # see [the Amazon Web Services Control Tower User
    # Guide](https://docs.aws.amazon.com/controltower/latest/userguide/baseline-api-examples.html).
    rest_operation list_baselines, "ListBaselines", ::AWS::ControlTower::ListBaselinesRequest, ::AWS::ControlTower::ListBaselinesResponse, "POST", "/list-baselines",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBASELINES, throttling_error_codes: THROTTLING_ERRORS_LISTBASELINES}

    # Returns the status of a particular `EnableControl` or `DisableControl`
    # operation. Displays a message in case of error. Details for an
    # operation are available for 90 days. For usage examples, see the
    # [Controls Reference
    # Guide](https://docs.aws.amazon.com/controltower/latest/controlreference/control-api-examples-short.html).
    rest_operation get_control_operation, "GetControlOperation", ::AWS::ControlTower::GetControlOperationRequest, ::AWS::ControlTower::GetControlOperationResponse, "POST", "/get-control-operation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONTROLOPERATION, throttling_error_codes: THROTTLING_ERRORS_GETCONTROLOPERATION}

    # Provides a list of operations in progress or queued. For usage
    # examples, see [ListControlOperation
    # examples](https://docs.aws.amazon.com/controltower/latest/controlreference/control-api-examples-short.html#list-control-operations-api-examples).
    rest_operation list_control_operations, "ListControlOperations", ::AWS::ControlTower::ListControlOperationsRequest, ::AWS::ControlTower::ListControlOperationsResponse, "POST", "/list-control-operations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONTROLOPERATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTCONTROLOPERATIONS}

    # Enable (apply) a `Baseline` to a Target. This API starts an
    # asynchronous operation to deploy resources specified by the `Baseline`
    # to the specified Target. For usage examples, see [the Amazon Web
    # Services Control Tower User
    # Guide](https://docs.aws.amazon.com/controltower/latest/userguide/baseline-api-examples.html).
    rest_operation enable_baseline, "EnableBaseline", ::AWS::ControlTower::EnableBaselineRequest, ::AWS::ControlTower::EnableBaselineResponse, "POST", "/enable-baseline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLEBASELINE, throttling_error_codes: THROTTLING_ERRORS_ENABLEBASELINE}

    # Retrieve details of an `EnabledBaseline` resource by specifying its
    # identifier.
    rest_operation get_enabled_baseline, "GetEnabledBaseline", ::AWS::ControlTower::GetEnabledBaselineRequest, ::AWS::ControlTower::GetEnabledBaselineResponse, "POST", "/get-enabled-baseline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENABLEDBASELINE, throttling_error_codes: THROTTLING_ERRORS_GETENABLEDBASELINE}

    # Updates an `EnabledBaseline` resource's applied parameters or version.
    # For usage examples, see [the Amazon Web Services Control Tower User
    # Guide](https://docs.aws.amazon.com/controltower/latest/userguide/baseline-api-examples.html).
    rest_operation update_enabled_baseline, "UpdateEnabledBaseline", ::AWS::ControlTower::UpdateEnabledBaselineRequest, ::AWS::ControlTower::UpdateEnabledBaselineResponse, "POST", "/update-enabled-baseline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEENABLEDBASELINE, throttling_error_codes: THROTTLING_ERRORS_UPDATEENABLEDBASELINE}

    # Disable an `EnabledBaseline` resource on the specified Target. This
    # API starts an asynchronous operation to remove all resources deployed
    # as part of the baseline enablement. The resource will vary depending
    # on the enabled baseline. For usage examples, see [the Amazon Web
    # Services Control Tower User
    # Guide](https://docs.aws.amazon.com/controltower/latest/userguide/baseline-api-examples.html).
    rest_operation disable_baseline, "DisableBaseline", ::AWS::ControlTower::DisableBaselineRequest, ::AWS::ControlTower::DisableBaselineResponse, "POST", "/disable-baseline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLEBASELINE, throttling_error_codes: THROTTLING_ERRORS_DISABLEBASELINE}

    # Returns a list of summaries describing `EnabledBaseline` resources.
    # You can filter the list by the corresponding `Baseline` or `Target` of
    # the `EnabledBaseline` resources. For usage examples, see [the Amazon
    # Web Services Control Tower User
    # Guide](https://docs.aws.amazon.com/controltower/latest/userguide/baseline-api-examples.html).
    rest_operation list_enabled_baselines, "ListEnabledBaselines", ::AWS::ControlTower::ListEnabledBaselinesRequest, ::AWS::ControlTower::ListEnabledBaselinesResponse, "POST", "/list-enabled-baselines",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENABLEDBASELINES, throttling_error_codes: THROTTLING_ERRORS_LISTENABLEDBASELINES}

    # Re-enables an `EnabledBaseline` resource. For example, this API can
    # re-apply the existing `Baseline` after a new member account is moved
    # to the target OU. For usage examples, see [the Amazon Web Services
    # Control Tower User
    # Guide](https://docs.aws.amazon.com/controltower/latest/userguide/baseline-api-examples.html).
    rest_operation reset_enabled_baseline, "ResetEnabledBaseline", ::AWS::ControlTower::ResetEnabledBaselineRequest, ::AWS::ControlTower::ResetEnabledBaselineResponse, "POST", "/reset-enabled-baseline",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESETENABLEDBASELINE, throttling_error_codes: THROTTLING_ERRORS_RESETENABLEDBASELINE}

    # This API call activates a control. It starts an asynchronous operation
    # that creates Amazon Web Services resources on the specified
    # organizational unit and the accounts it contains. The resources
    # created will vary according to the control that you specify. For usage
    # examples, see the [Controls Reference
    # Guide](https://docs.aws.amazon.com/controltower/latest/controlreference/control-api-examples-short.html).
    rest_operation enable_control, "EnableControl", ::AWS::ControlTower::EnableControlRequest, ::AWS::ControlTower::EnableControlResponse, "POST", "/enable-control",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ENABLECONTROL, throttling_error_codes: THROTTLING_ERRORS_ENABLECONTROL}

    # Retrieves details about an enabled control. For usage examples, see
    # the [Controls Reference
    # Guide](https://docs.aws.amazon.com/controltower/latest/controlreference/control-api-examples-short.html).
    rest_operation get_enabled_control, "GetEnabledControl", ::AWS::ControlTower::GetEnabledControlRequest, ::AWS::ControlTower::GetEnabledControlResponse, "POST", "/get-enabled-control",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETENABLEDCONTROL, throttling_error_codes: THROTTLING_ERRORS_GETENABLEDCONTROL}

    # Updates the configuration of an already enabled control.
    #
    # If the enabled control shows an `EnablementStatus` of SUCCEEDED,
    # supply parameters that are different from the currently configured
    # parameters. Otherwise, Amazon Web Services Control Tower will not
    # accept the request.
    #
    # If the enabled control shows an `EnablementStatus` of FAILED, Amazon
    # Web Services Control Tower updates the control to match any valid
    # parameters that you supply.
    #
    # If the `DriftSummary` status for the control shows as `DRIFTED`, you
    # cannot call this API. Instead, you can update the control by calling
    # the `ResetEnabledControl` API. Alternatively, you can call
    # `DisableControl` and then call `EnableControl` again. Also, you can
    # run an extending governance operation to repair drift. For usage
    # examples, see the [Controls Reference
    # Guide](https://docs.aws.amazon.com/controltower/latest/controlreference/control-api-examples-short.html).
    rest_operation update_enabled_control, "UpdateEnabledControl", ::AWS::ControlTower::UpdateEnabledControlRequest, ::AWS::ControlTower::UpdateEnabledControlResponse, "POST", "/update-enabled-control",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEENABLEDCONTROL, throttling_error_codes: THROTTLING_ERRORS_UPDATEENABLEDCONTROL}

    # Lists the controls enabled by Amazon Web Services Control Tower on the
    # specified organizational unit and the accounts it contains. For usage
    # examples, see the [Controls Reference
    # Guide](https://docs.aws.amazon.com/controltower/latest/controlreference/control-api-examples-short.html).
    rest_operation list_enabled_controls, "ListEnabledControls", ::AWS::ControlTower::ListEnabledControlsRequest, ::AWS::ControlTower::ListEnabledControlsResponse, "POST", "/list-enabled-controls",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTENABLEDCONTROLS, throttling_error_codes: THROTTLING_ERRORS_LISTENABLEDCONTROLS}

    # Resets an enabled control. Does not work for controls implemented with
    # SCPs.
    rest_operation reset_enabled_control, "ResetEnabledControl", ::AWS::ControlTower::ResetEnabledControlRequest, ::AWS::ControlTower::ResetEnabledControlResponse, "POST", "/reset-enabled-control",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESETENABLEDCONTROL, throttling_error_codes: THROTTLING_ERRORS_RESETENABLEDCONTROL}

    # Returns the status of the specified landing zone operation. Details
    # for an operation are available for 90 days.
    rest_operation get_landing_zone_operation, "GetLandingZoneOperation", ::AWS::ControlTower::GetLandingZoneOperationRequest, ::AWS::ControlTower::GetLandingZoneOperationResponse, "POST", "/get-landingzone-operation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLANDINGZONEOPERATION, throttling_error_codes: THROTTLING_ERRORS_GETLANDINGZONEOPERATION}

    # Lists all landing zone operations from the past 90 days. Results are
    # sorted by time, with the most recent operation first.
    rest_operation list_landing_zone_operations, "ListLandingZoneOperations", ::AWS::ControlTower::ListLandingZoneOperationsRequest, ::AWS::ControlTower::ListLandingZoneOperationsResponse, "POST", "/list-landingzone-operations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLANDINGZONEOPERATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTLANDINGZONEOPERATIONS}

    # Creates a new landing zone. This API call starts an asynchronous
    # operation that creates and configures a landing zone, based on the
    # parameters specified in the manifest JSON file.
    rest_operation create_landing_zone, "CreateLandingZone", ::AWS::ControlTower::CreateLandingZoneRequest, ::AWS::ControlTower::CreateLandingZoneResponse, "POST", "/create-landingzone",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELANDINGZONE, throttling_error_codes: THROTTLING_ERRORS_CREATELANDINGZONE}

    # Returns details about the landing zone. Displays a message in case of
    # error.
    rest_operation get_landing_zone, "GetLandingZone", ::AWS::ControlTower::GetLandingZoneRequest, ::AWS::ControlTower::GetLandingZoneResponse, "POST", "/get-landingzone",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLANDINGZONE, throttling_error_codes: THROTTLING_ERRORS_GETLANDINGZONE}

    # This API call updates the landing zone. It starts an asynchronous
    # operation that updates the landing zone based on the new landing zone
    # version, or on the changed parameters specified in the updated
    # manifest file.
    rest_operation update_landing_zone, "UpdateLandingZone", ::AWS::ControlTower::UpdateLandingZoneRequest, ::AWS::ControlTower::UpdateLandingZoneResponse, "POST", "/update-landingzone",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELANDINGZONE, throttling_error_codes: THROTTLING_ERRORS_UPDATELANDINGZONE}

    # Decommissions a landing zone. This API call starts an asynchronous
    # operation that deletes Amazon Web Services Control Tower resources
    # deployed in accounts managed by Amazon Web Services Control Tower.
    #
    # Decommissioning a landing zone is a process with significant
    # consequences, and it cannot be undone. We strongly recommend that you
    # perform this decommissioning process only if you intend to stop using
    # your landing zone.
    rest_operation delete_landing_zone, "DeleteLandingZone", ::AWS::ControlTower::DeleteLandingZoneRequest, ::AWS::ControlTower::DeleteLandingZoneResponse, "POST", "/delete-landingzone",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELANDINGZONE, throttling_error_codes: THROTTLING_ERRORS_DELETELANDINGZONE}

    # Returns the landing zone ARN for the landing zone deployed in your
    # managed account. This API also creates an ARN for existing accounts
    # that do not yet have a landing zone ARN.
    #
    # Returns one landing zone ARN.
    rest_operation list_landing_zones, "ListLandingZones", ::AWS::ControlTower::ListLandingZonesRequest, ::AWS::ControlTower::ListLandingZonesResponse, "POST", "/list-landingzones",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLANDINGZONES, throttling_error_codes: THROTTLING_ERRORS_LISTLANDINGZONES}

    # This API call resets a landing zone. It starts an asynchronous
    # operation that resets the landing zone to the parameters specified in
    # the original configuration, which you specified in the manifest file.
    # Nothing in the manifest file's original landing zone configuration is
    # changed during the reset process, by default. This API is not the same
    # as a rollback of a landing zone version, which is not a supported
    # operation.
    rest_operation reset_landing_zone, "ResetLandingZone", ::AWS::ControlTower::ResetLandingZoneRequest, ::AWS::ControlTower::ResetLandingZoneResponse, "POST", "/reset-landingzone",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_RESETLANDINGZONE, throttling_error_codes: THROTTLING_ERRORS_RESETLANDINGZONE}

    # Returns a list of tags associated with the resource. For usage
    # examples, see the [Controls Reference
    # Guide](https://docs.aws.amazon.com/controltower/latest/controlreference/control-api-examples-short.html).
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ControlTower::ListTagsForResourceRequest, ::AWS::ControlTower::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Applies tags to a resource. For usage examples, see the [Controls
    # Reference
    # Guide](https://docs.aws.amazon.com/controltower/latest/controlreference/control-api-examples-short.html).
    rest_operation tag_resource, "TagResource", ::AWS::ControlTower::TagResourceRequest, ::AWS::ControlTower::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes tags from a resource. For usage examples, see the [Controls
    # Reference
    # Guide](https://docs.aws.amazon.com/controltower/latest/controlreference/control-api-examples-short.html).
    rest_operation untag_resource, "UntagResource", ::AWS::ControlTower::UntagResourceRequest, ::AWS::ControlTower::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    def list_baselines_pages(input : ListBaselinesRequest) : ::Iterator(ListBaselinesResponse)
      Paginators::ListBaselines.new(self, input)
    end

    define_kwargs_overload(:list_baselines_pages, ListBaselinesRequest, ::Iterator(ListBaselinesResponse))

    def list_baselines_each_item(input : ListBaselinesRequest) : ::Iterator(BaselineSummary)
      list_baselines_pages(input).flat_map do |page|
        page.baselines || ::Array(BaselineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_baselines_each_item, ListBaselinesRequest, ::Iterator(BaselineSummary))

    def list_control_operations_pages(input : ListControlOperationsRequest) : ::Iterator(ListControlOperationsResponse)
      Paginators::ListControlOperations.new(self, input)
    end

    define_kwargs_overload(:list_control_operations_pages, ListControlOperationsRequest, ::Iterator(ListControlOperationsResponse))

    def list_control_operations_each_item(input : ListControlOperationsRequest) : ::Iterator(ControlOperationSummary)
      list_control_operations_pages(input).flat_map do |page|
        page.control_operations || ::Array(ControlOperationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_control_operations_each_item, ListControlOperationsRequest, ::Iterator(ControlOperationSummary))

    def list_enabled_baselines_pages(input : ListEnabledBaselinesRequest) : ::Iterator(ListEnabledBaselinesResponse)
      Paginators::ListEnabledBaselines.new(self, input)
    end

    define_kwargs_overload(:list_enabled_baselines_pages, ListEnabledBaselinesRequest, ::Iterator(ListEnabledBaselinesResponse))

    def list_enabled_baselines_each_item(input : ListEnabledBaselinesRequest) : ::Iterator(EnabledBaselineSummary)
      list_enabled_baselines_pages(input).flat_map do |page|
        page.enabled_baselines || ::Array(EnabledBaselineSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_enabled_baselines_each_item, ListEnabledBaselinesRequest, ::Iterator(EnabledBaselineSummary))

    def list_enabled_controls_pages(input : ListEnabledControlsRequest) : ::Iterator(ListEnabledControlsResponse)
      Paginators::ListEnabledControls.new(self, input)
    end

    define_kwargs_overload(:list_enabled_controls_pages, ListEnabledControlsRequest, ::Iterator(ListEnabledControlsResponse))

    def list_enabled_controls_each_item(input : ListEnabledControlsRequest) : ::Iterator(EnabledControlSummary)
      list_enabled_controls_pages(input).flat_map do |page|
        page.enabled_controls || ::Array(EnabledControlSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_enabled_controls_each_item, ListEnabledControlsRequest, ::Iterator(EnabledControlSummary))

    def list_landing_zone_operations_pages(input : ListLandingZoneOperationsRequest) : ::Iterator(ListLandingZoneOperationsResponse)
      Paginators::ListLandingZoneOperations.new(self, input)
    end

    define_kwargs_overload(:list_landing_zone_operations_pages, ListLandingZoneOperationsRequest, ::Iterator(ListLandingZoneOperationsResponse))

    def list_landing_zone_operations_each_item(input : ListLandingZoneOperationsRequest) : ::Iterator(LandingZoneOperationSummary)
      list_landing_zone_operations_pages(input).flat_map do |page|
        page.landing_zone_operations || ::Array(LandingZoneOperationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_landing_zone_operations_each_item, ListLandingZoneOperationsRequest, ::Iterator(LandingZoneOperationSummary))

    def list_landing_zones_pages(input : ListLandingZonesRequest) : ::Iterator(ListLandingZonesResponse)
      Paginators::ListLandingZones.new(self, input)
    end

    define_kwargs_overload(:list_landing_zones_pages, ListLandingZonesRequest, ::Iterator(ListLandingZonesResponse))

    def list_landing_zones_each_item(input : ListLandingZonesRequest) : ::Iterator(LandingZoneSummary)
      list_landing_zones_pages(input).flat_map do |page|
        page.landing_zones || ::Array(LandingZoneSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_landing_zones_each_item, ListLandingZonesRequest, ::Iterator(LandingZoneSummary))
    OPERATIONS = {
      {name: :disable_control, input: DisableControlRequest, output: DisableControlResponse, kind: :request},
      {name: :get_baseline_operation, input: GetBaselineOperationRequest, output: GetBaselineOperationResponse, kind: :request},
      {name: :get_baseline, input: GetBaselineRequest, output: GetBaselineResponse, kind: :request},
      {name: :list_baselines, input: ListBaselinesRequest, output: ListBaselinesResponse, kind: :request},
      {name: :get_control_operation, input: GetControlOperationRequest, output: GetControlOperationResponse, kind: :request},
      {name: :list_control_operations, input: ListControlOperationsRequest, output: ListControlOperationsResponse, kind: :request},
      {name: :enable_baseline, input: EnableBaselineRequest, output: EnableBaselineResponse, kind: :request},
      {name: :get_enabled_baseline, input: GetEnabledBaselineRequest, output: GetEnabledBaselineResponse, kind: :request},
      {name: :update_enabled_baseline, input: UpdateEnabledBaselineRequest, output: UpdateEnabledBaselineResponse, kind: :request},
      {name: :disable_baseline, input: DisableBaselineRequest, output: DisableBaselineResponse, kind: :request},
      {name: :list_enabled_baselines, input: ListEnabledBaselinesRequest, output: ListEnabledBaselinesResponse, kind: :request},
      {name: :reset_enabled_baseline, input: ResetEnabledBaselineRequest, output: ResetEnabledBaselineResponse, kind: :request},
      {name: :enable_control, input: EnableControlRequest, output: EnableControlResponse, kind: :request},
      {name: :get_enabled_control, input: GetEnabledControlRequest, output: GetEnabledControlResponse, kind: :request},
      {name: :update_enabled_control, input: UpdateEnabledControlRequest, output: UpdateEnabledControlResponse, kind: :request},
      {name: :list_enabled_controls, input: ListEnabledControlsRequest, output: ListEnabledControlsResponse, kind: :request},
      {name: :reset_enabled_control, input: ResetEnabledControlRequest, output: ResetEnabledControlResponse, kind: :request},
      {name: :get_landing_zone_operation, input: GetLandingZoneOperationRequest, output: GetLandingZoneOperationResponse, kind: :request},
      {name: :list_landing_zone_operations, input: ListLandingZoneOperationsRequest, output: ListLandingZoneOperationsResponse, kind: :request},
      {name: :create_landing_zone, input: CreateLandingZoneRequest, output: CreateLandingZoneResponse, kind: :request},
      {name: :get_landing_zone, input: GetLandingZoneRequest, output: GetLandingZoneResponse, kind: :request},
      {name: :update_landing_zone, input: UpdateLandingZoneRequest, output: UpdateLandingZoneResponse, kind: :request},
      {name: :delete_landing_zone, input: DeleteLandingZoneRequest, output: DeleteLandingZoneResponse, kind: :request},
      {name: :list_landing_zones, input: ListLandingZonesRequest, output: ListLandingZonesResponse, kind: :request},
      {name: :reset_landing_zone, input: ResetLandingZoneRequest, output: ResetLandingZoneResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
