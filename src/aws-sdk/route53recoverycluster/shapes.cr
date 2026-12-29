require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Route53RecoveryCluster
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the ConflictException error
    member message : ::String, "message"

    # **Required.**
    # Identifier of the resource in use
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Type of the resource in use
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # There was a conflict with this request. Try again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  struct EndpointTemporarilyUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The cluster endpoint isn't available. Try another cluster endpoint.
  class EndpointTemporarilyUnavailableException < ServiceError
    json_error EndpointTemporarilyUnavailableExceptionPayload, message: message, message_key: "message"
  end

  class GetRoutingControlStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the routing control that you want
    # to get the state for.
    member routing_control_arn : ::String, "RoutingControlArn", required: true

    define_shape_methods
  end

  class GetRoutingControlStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the response.
    member routing_control_arn : ::String, "RoutingControlArn", required: true

    # **Required.**
    # The state of the routing control.
    member routing_control_state : (AWS::Route53RecoveryCluster::RoutingControlState | ::String), "RoutingControlState", converter: AWS::Route53RecoveryCluster::Converters::RoutingControlState, required: true

    # The routing control name.
    member routing_control_name : ::String, "RoutingControlName"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # There was an unexpected error during processing of the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListRoutingControlsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the control panel of the routing
    # controls to list.
    member control_panel_arn : ::String, "ControlPanelArn"

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    # The number of routing controls objects that you want to return with
    # this call. The default value is 500.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListRoutingControlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of routing controls.
    member routing_controls : ::Array(AWS::Route53RecoveryCluster::RoutingControl), "RoutingControls", required: true

    # The token for the next set of results. You receive this token from a
    # previous call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Hypothetical resource identifier that was not found
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Hypothetical resource type that was not found
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request references a routing control or control panel that was not
  # found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A routing control, which is a simple on/off switch that you 			can use
  # to route traffic to cells. When a routing control state is set to ON,
  # traffic flows to a cell. When 			the state is set to OFF, traffic does
  # not flow.
  class RoutingControl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the control panel where the routing
    # control is located.
    member control_panel_arn : ::String, "ControlPanelArn"

    # The name of the control panel where the routing control is located.
    # Only ASCII characters are supported for control 		panel names.
    member control_panel_name : ::String, "ControlPanelName"

    # The Amazon Resource Name (ARN) of the routing control.
    member routing_control_arn : ::String, "RoutingControlArn"

    # The name of the routing control.
    member routing_control_name : ::String, "RoutingControlName"

    # The current state of the routing control. When a routing control state
    # is set to ON, traffic flows to a cell. When 			the state is set to
    # OFF, traffic does not flow.
    member routing_control_state : (AWS::Route53RecoveryCluster::RoutingControlState | ::String), "RoutingControlState", converter: AWS::Route53RecoveryCluster::Converters::RoutingControlState

    # The Amazon Web Services account ID of the routing control owner.
    member owner : ::String, "Owner"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Route53RecoveryCluster::RoutingControlState, RoutingControlState,
    {On, "On", ""},
    {Off, "Off", ""},
  )

  struct ServiceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The code of the limit that was exceeded.
    member limit_code : ::String, "limitCode"

    # **Required.**
    # The service code of the limit that was exceeded.
    member service_code : ::String, "serviceCode"

    # The resource identifier of the limit that was exceeded.
    member resource_id : ::String, "resourceId"

    # The resource type of the limit that was exceeded.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request can't update that many routing control states at the same
  # time. Try again with fewer routing control states.
  class ServiceLimitExceededException < ServiceError
    json_error ServiceLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request was denied because of request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # A routing control state entry.
  class UpdateRoutingControlStateEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for a routing control state entry.
    member routing_control_arn : ::String, "RoutingControlArn", required: true

    # **Required.**
    # The routing control state in a set of routing control state entries.
    member routing_control_state : (AWS::Route53RecoveryCluster::RoutingControlState | ::String), "RoutingControlState", converter: AWS::Route53RecoveryCluster::Converters::RoutingControlState, required: true

    define_shape_methods
  end

  class UpdateRoutingControlStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the routing control that you want
    # to update the state for.
    member routing_control_arn : ::String, "RoutingControlArn", required: true

    # **Required.**
    # The state of the routing control. You can set the value to ON or OFF.
    member routing_control_state : (AWS::Route53RecoveryCluster::RoutingControlState | ::String), "RoutingControlState", converter: AWS::Route53RecoveryCluster::Converters::RoutingControlState, required: true

    # The Amazon Resource Names (ARNs) for the safety rules that you want to
    # override when you're updating the state of 			a routing control. You
    # can override one safety rule or multiple safety rules by including one
    # or more ARNs, separated 			by commas.
    #
    # For more information, see [Override safety rules to reroute
    # traffic](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.override-safety-rule.html)
    # in the Amazon Route 53 Application Recovery Controller Developer
    # Guide.
    member safety_rules_to_override : ::Array(::String), "SafetyRulesToOverride"

    define_shape_methods
  end

  class UpdateRoutingControlStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRoutingControlStatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A set of routing control entries that you want to update.
    member update_routing_control_state_entries : ::Array(AWS::Route53RecoveryCluster::UpdateRoutingControlStateEntry), "UpdateRoutingControlStateEntries", required: true

    # The Amazon Resource Names (ARNs) for the safety rules that you want to
    # override when you're updating routing 			control states. You can
    # override one safety rule or multiple safety rules by including one or
    # more ARNs, separated 			by commas.
    #
    # For more information, see [Override safety rules to reroute
    # traffic](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.override-safety-rule.html)
    # in the Amazon Route 53 Application Recovery Controller Developer
    # Guide.
    member safety_rules_to_override : ::Array(::String), "SafetyRulesToOverride"

    define_shape_methods
  end

  class UpdateRoutingControlStatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    member reason : (AWS::Route53RecoveryCluster::ValidationExceptionReason | ::String), "reason", converter: AWS::Route53RecoveryCluster::Converters::ValidationExceptionReason

    member fields : ::Array(AWS::Route53RecoveryCluster::ValidationExceptionField), "fields"

    define_shape_methods
  end

  # There was a validation error on the request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # There was a validation error on the request.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field that had the validation exception.
    member name : ::String, "name", required: true

    # **Required.**
    # Information about the validation exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Reason the request failed validation
  ::AWS::Core.define_aws_enum(::AWS::Route53RecoveryCluster::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )
end
