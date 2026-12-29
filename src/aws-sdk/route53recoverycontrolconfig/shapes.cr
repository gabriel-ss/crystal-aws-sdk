require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Route53RecoveryControlConfig
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # 403 response - You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # An assertion rule enforces that, when you change a routing control
  # state, that the criteria that you set in the rule configuration is met.
  # Otherwise, the change to the routing control is not accepted. For
  # example, the criteria might be that at least one routing control state
  # is On after the transaction so that traffic continues to flow to at
  # least one cell for the application. This ensures that you avoid a
  # fail-open scenario.
  class AssertionRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The routing controls that are part of transactions that are evaluated
    # to determine if a request to change a routing control state is
    # allowed. For example, you might include three routing controls, one
    # for each of three Amazon Web Services Regions.
    member asserted_controls : ::Array(::String), "AssertedControls", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the control panel.
    member control_panel_arn : ::String, "ControlPanelArn", required: true

    # **Required.**
    # Name of the assertion rule. You can use any non-white space character
    # in the name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The criteria that you set for specific assertion routing controls
    # (AssertedControls) that designate how many routing control states must
    # be ON as the result of a transaction. For example, if you have three
    # assertion routing controls, you might specify ATLEAST 2 for your rule
    # configuration. This means that at least two assertion routing control
    # states must be ON, so that at least two Amazon Web Services Regions
    # have traffic flowing to them.
    member rule_config : AWS::Route53RecoveryControlConfig::RuleConfig, "RuleConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the assertion rule.
    member safety_rule_arn : ::String, "SafetyRuleArn", required: true

    # **Required.**
    # The deployment status of an assertion rule. Status can be one of the
    # following: PENDING, DEPLOYED, PENDING_DELETION.
    member status : (AWS::Route53RecoveryControlConfig::Status | ::String), "Status", converter: AWS::Route53RecoveryControlConfig::Converters::Status, required: true

    # **Required.**
    # An evaluation period, in milliseconds (ms), during which any request
    # against the target routing controls will fail. This helps prevent
    # "flapping" of state. The wait period is 5000 ms by default, but you
    # can choose a custom value.
    member wait_period_ms : ::Int32, "WaitPeriodMs", required: true

    # The Amazon Web Services account ID of the assertion rule owner.
    member owner : ::String, "Owner"

    define_shape_methods
  end

  # An update to an assertion rule. You can update the name or the
  # evaluation period (wait period). If you don't specify one of the items
  # to update, the item is unchanged.
  class AssertionRuleUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the assertion rule. You can use any non-white space
    # character in the name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the assertion rule.
    member safety_rule_arn : ::String, "SafetyRuleArn", required: true

    # **Required.**
    # An evaluation period, in milliseconds (ms), during which any request
    # against the target routing controls will fail. This helps prevent
    # "flapping" of state. The wait period is 5000 ms by default, but you
    # can choose a custom value.
    member wait_period_ms : ::Int32, "WaitPeriodMs", required: true

    define_shape_methods
  end

  # A set of five redundant Regional endpoints against which you can execute
  # API calls to update or get the state of routing controls. You can host
  # multiple control panels and routing controls on one cluster.
  class Cluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn"

    # Endpoints for a cluster. Specify one of these endpoints when you want
    # to set or retrieve a routing control state in the cluster.
    #
    # To get or update the routing control state, see the Amazon Route 53
    # Application Recovery Controller Routing Control Actions.
    member cluster_endpoints : ::Array(AWS::Route53RecoveryControlConfig::ClusterEndpoint), "ClusterEndpoints"

    # The name of the cluster.
    member name : ::String, "Name"

    # Deployment status of a resource. Status can be one of the following:
    # PENDING, DEPLOYED, PENDING_DELETION.
    member status : (AWS::Route53RecoveryControlConfig::Status | ::String), "Status", converter: AWS::Route53RecoveryControlConfig::Converters::Status

    # The Amazon Web Services account ID of the cluster owner.
    member owner : ::String, "Owner"

    # The network type of the cluster. NetworkType can be one of the
    # following: IPV4, DUALSTACK.
    member network_type : (AWS::Route53RecoveryControlConfig::NetworkType | ::String), "NetworkType", converter: AWS::Route53RecoveryControlConfig::Converters::NetworkType

    define_shape_methods
  end

  # A cluster endpoint. Specify an endpoint when you want to set or retrieve
  # a routing control state in the cluster.
  class ClusterEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A cluster endpoint. Specify an endpoint and Amazon Web Services Region
    # when you want to set or retrieve a routing control state in the
    # cluster.
    #
    # To get or update the routing control state, see the Amazon Route 53
    # Application Recovery Controller Routing Control Actions.
    member endpoint : ::String, "Endpoint"

    # The Amazon Web Services Region for a cluster endpoint.
    member region : ::String, "Region"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # 409 response - ConflictException. You might be using a predefined
  # variable.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # A control panel represents a group of routing controls that can be
  # changed together in a single transaction.
  class ControlPanel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the cluster that includes the
    # control panel.
    member cluster_arn : ::String, "ClusterArn"

    # The Amazon Resource Name (ARN) of the control panel.
    member control_panel_arn : ::String, "ControlPanelArn"

    # A flag that Amazon Route 53 Application Recovery Controller sets to
    # true to designate the default control panel for a cluster. When you
    # create a cluster, Amazon Route 53 Application Recovery Controller
    # creates a control panel, and sets this flag for that control panel. If
    # you create a control panel yourself, this flag is set to false.
    member default_control_panel : ::Bool, "DefaultControlPanel"

    # The name of the control panel. You can use any non-white space
    # character in the name.
    member name : ::String, "Name"

    # The number of routing controls in the control panel.
    member routing_control_count : ::Int32, "RoutingControlCount"

    # The deployment status of control panel. Status can be one of the
    # following: PENDING, DEPLOYED, PENDING_DELETION.
    member status : (AWS::Route53RecoveryControlConfig::Status | ::String), "Status", converter: AWS::Route53RecoveryControlConfig::Converters::Status

    # The Amazon Web Services account ID of the control panel owner.
    member owner : ::String, "Owner"

    define_shape_methods
  end

  # Creates a cluster.
  class CreateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive string of up to 64 ASCII characters. To make
    # an idempotent API request with an action, specify a client token in
    # the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The name of the cluster.
    member cluster_name : ::String, "ClusterName", required: true

    # The tags associated with the cluster.
    member tags : ::Hash(::String, ::String), "Tags"

    # The network type of the cluster. NetworkType can be one of the
    # following: IPV4, DUALSTACK.
    member network_type : (AWS::Route53RecoveryControlConfig::NetworkType | ::String), "NetworkType", converter: AWS::Route53RecoveryControlConfig::Converters::NetworkType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster that was created.
    member cluster : AWS::Route53RecoveryControlConfig::Cluster, "Cluster"

    define_shape_methods
  end

  # The details of the control panel that you're creating.
  class CreateControlPanelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive string of up to 64 ASCII characters. To make
    # an idempotent API request with an action, specify a client token in
    # the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster for the control panel.
    member cluster_arn : ::String, "ClusterArn", required: true

    # **Required.**
    # The name of the control panel.
    member control_panel_name : ::String, "ControlPanelName", required: true

    # The tags associated with the control panel.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateControlPanelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a control panel.
    member control_panel : AWS::Route53RecoveryControlConfig::ControlPanel, "ControlPanel"

    define_shape_methods
  end

  # The details of the routing control that you're creating.
  class CreateRoutingControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive string of up to 64 ASCII characters. To make
    # an idempotent API request with an action, specify a client token in
    # the request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster that includes the
    # routing control.
    member cluster_arn : ::String, "ClusterArn", required: true

    # The Amazon Resource Name (ARN) of the control panel that includes the
    # routing control.
    member control_panel_arn : ::String, "ControlPanelArn"

    # **Required.**
    # The name of the routing control.
    member routing_control_name : ::String, "RoutingControlName", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRoutingControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The routing control that is created.
    member routing_control : AWS::Route53RecoveryControlConfig::RoutingControl, "RoutingControl"

    define_shape_methods
  end

  # The request body that you include when you create a safety rule.
  class CreateSafetyRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The assertion rule requested.
    member assertion_rule : AWS::Route53RecoveryControlConfig::NewAssertionRule, "AssertionRule"

    # A unique, case-sensitive string of up to 64 ASCII characters. To make
    # an idempotent API request with an action, specify a client token in
    # the request.
    member client_token : ::String, "ClientToken"

    # The gating rule requested.
    member gating_rule : AWS::Route53RecoveryControlConfig::NewGatingRule, "GatingRule"

    # The tags associated with the safety rule.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSafetyRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assertion rule created.
    member assertion_rule : AWS::Route53RecoveryControlConfig::AssertionRule, "AssertionRule"

    # The gating rule created.
    member gating_rule : AWS::Route53RecoveryControlConfig::GatingRule, "GatingRule"

    define_shape_methods
  end

  class DeleteClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster that you're deleting.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  class DeleteClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteControlPanelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the control panel.
    member control_panel_arn : ::String, "ControlPanelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ControlPanelArn"}

    define_shape_methods
  end

  class DeleteControlPanelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRoutingControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the routing control that you're
    # deleting.
    member routing_control_arn : ::String, "RoutingControlArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RoutingControlArn"}

    define_shape_methods
  end

  class DeleteRoutingControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSafetyRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the safety rule.
    member safety_rule_arn : ::String, "SafetyRuleArn", ignore_serialize: true, required: true, http: {location: :label, wire: "SafetyRuleArn"}

    define_shape_methods
  end

  class DeleteSafetyRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ClusterArn"}

    define_shape_methods
  end

  class DescribeClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster for the DescribeCluster request.
    member cluster : AWS::Route53RecoveryControlConfig::Cluster, "Cluster"

    define_shape_methods
  end

  class DescribeControlPanelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the control panel.
    member control_panel_arn : ::String, "ControlPanelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ControlPanelArn"}

    define_shape_methods
  end

  class DescribeControlPanelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the control panel.
    member control_panel : AWS::Route53RecoveryControlConfig::ControlPanel, "ControlPanel"

    define_shape_methods
  end

  class DescribeRoutingControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the routing control.
    member routing_control_arn : ::String, "RoutingControlArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RoutingControlArn"}

    define_shape_methods
  end

  class DescribeRoutingControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the routing control.
    member routing_control : AWS::Route53RecoveryControlConfig::RoutingControl, "RoutingControl"

    define_shape_methods
  end

  class DescribeSafetyRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the safety rule.
    member safety_rule_arn : ::String, "SafetyRuleArn", ignore_serialize: true, required: true, http: {location: :label, wire: "SafetyRuleArn"}

    define_shape_methods
  end

  class DescribeSafetyRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assertion rule in the response.
    member assertion_rule : AWS::Route53RecoveryControlConfig::AssertionRule, "AssertionRule"

    # The gating rule in the response.
    member gating_rule : AWS::Route53RecoveryControlConfig::GatingRule, "GatingRule"

    define_shape_methods
  end

  # A gating rule verifies that a gating routing control or set of gating
  # routing controls, evaluates as true, based on a rule configuration that
  # you specify, which allows a set of routing control state changes to
  # complete.
  #
  # For example, if you specify one gating routing control and you set the
  # Type in the rule configuration to OR, that indicates that you must set
  # the gating routing control to On for the rule to evaluate as true; that
  # is, for the gating control "switch" to be "On". When you do that, then
  # you can update the routing control states for the target routing
  # controls that you specify in the gating rule.
  class GatingRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the control panel.
    member control_panel_arn : ::String, "ControlPanelArn", required: true

    # **Required.**
    # An array of gating routing control Amazon Resource Names (ARNs). For a
    # simple "on/off" switch, specify the ARN for one routing control. The
    # gating routing controls are evaluated by the rule configuration that
    # you specify to determine if the target routing control states can be
    # changed.
    member gating_controls : ::Array(::String), "GatingControls", required: true

    # **Required.**
    # The name for the gating rule. You can use any non-white space
    # character in the name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The criteria that you set for gating routing controls that designate
    # how many of the routing control states must be ON to allow you to
    # update target routing control states.
    member rule_config : AWS::Route53RecoveryControlConfig::RuleConfig, "RuleConfig", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the gating rule.
    member safety_rule_arn : ::String, "SafetyRuleArn", required: true

    # **Required.**
    # The deployment status of a gating rule. Status can be one of the
    # following: PENDING, DEPLOYED, PENDING_DELETION.
    member status : (AWS::Route53RecoveryControlConfig::Status | ::String), "Status", converter: AWS::Route53RecoveryControlConfig::Converters::Status, required: true

    # **Required.**
    # An array of target routing control Amazon Resource Names (ARNs) for
    # which the states can only be updated if the rule configuration that
    # you specify evaluates to true for the gating routing control. As a
    # simple example, if you have a single gating control, it acts as an
    # overall "on/off" switch for a set of target routing controls. You can
    # use this to manually override automated failover, for example.
    member target_controls : ::Array(::String), "TargetControls", required: true

    # **Required.**
    # An evaluation period, in milliseconds (ms), during which any request
    # against the target routing controls will fail. This helps prevent
    # "flapping" of state. The wait period is 5000 ms by default, but you
    # can choose a custom value.
    member wait_period_ms : ::Int32, "WaitPeriodMs", required: true

    # The Amazon Web Services account ID of the gating rule owner.
    member owner : ::String, "Owner"

    define_shape_methods
  end

  # Update to a gating rule. You can update the name or the evaluation
  # period (wait period). If you don't specify one of the items to update,
  # the item is unchanged.
  class GatingRuleUpdate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the gating rule. You can use any non-white space
    # character in the name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the gating rule.
    member safety_rule_arn : ::String, "SafetyRuleArn", required: true

    # **Required.**
    # An evaluation period, in milliseconds (ms), during which any request
    # against the target routing controls will fail. This helps prevent
    # "flapping" of state. The wait period is 5000 ms by default, but you
    # can choose a custom value.
    member wait_period_ms : ::Int32, "WaitPeriodMs", required: true

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource policy.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # 500 response - InternalServiceError. Temporary service error. Retry the
  # request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListAssociatedRoute53HealthChecksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the routing control.
    member routing_control_arn : ::String, "RoutingControlArn", ignore_serialize: true, required: true, http: {location: :label, wire: "RoutingControlArn"}

    define_shape_methods
  end

  class ListAssociatedRoute53HealthChecksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifiers for the health checks.
    member health_check_ids : ::Array(::String), "HealthCheckIds"

    # Next token for listing health checks.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListClustersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListClustersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of the clusters in an account.
    member clusters : ::Array(AWS::Route53RecoveryControlConfig::Cluster), "Clusters"

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListControlPanelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of a cluster.
    member cluster_arn : ::String, "ClusterArn", ignore_serialize: true, http: {location: :query, wire: "ClusterArn"}

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListControlPanelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result of a successful ListControlPanel request.
    member control_panels : ::Array(AWS::Route53RecoveryControlConfig::ControlPanel), "ControlPanels"

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRoutingControlsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the control panel.
    member control_panel_arn : ::String, "ControlPanelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ControlPanelArn"}

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListRoutingControlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken"

    # An array of routing controls.
    member routing_controls : ::Array(AWS::Route53RecoveryControlConfig::RoutingControl), "RoutingControls"

    define_shape_methods
  end

  class ListSafetyRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the control panel.
    member control_panel_arn : ::String, "ControlPanelArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ControlPanelArn"}

    # The number of objects that you want to return with this call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListSafetyRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token that identifies which batch of results you want to see.
    member next_token : ::String, "NextToken"

    # The list of safety rules in a control panel.
    member safety_rules : ::Array(AWS::Route53RecoveryControlConfig::Rule), "SafetyRules"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource that's tagged.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  # The network type of a cluster. NetworkType can be one of the following:
  #
  # IPV4: Cluster endpoints support IPv4 only.
  #
  # DUALSTACK: Cluster endpoints support both IPv4 and IPv6.
  ::AWS::Core.define_aws_enum(::AWS::Route53RecoveryControlConfig::NetworkType, NetworkType,
    {Ipv4, "IPV4", ""},
    {Dualstack, "DUALSTACK", ""},
  )

  # A new assertion rule for a control panel.
  class NewAssertionRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The routing controls that are part of transactions that are evaluated
    # to determine if a request to change a routing control state is
    # allowed. For example, you might include three routing controls, one
    # for each of three Amazon Web Services Regions.
    member asserted_controls : ::Array(::String), "AssertedControls", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the control panel.
    member control_panel_arn : ::String, "ControlPanelArn", required: true

    # **Required.**
    # The name of the assertion rule. You can use any non-white space
    # character in the name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The criteria that you set for specific assertion controls (routing
    # controls) that designate how many control states must be ON as the
    # result of a transaction. For example, if you have three assertion
    # controls, you might specify ATLEAST 2 for your rule configuration.
    # This means that at least two assertion controls must be ON, so that at
    # least two Amazon Web Services Regions have traffic flowing to them.
    member rule_config : AWS::Route53RecoveryControlConfig::RuleConfig, "RuleConfig", required: true

    # **Required.**
    # An evaluation period, in milliseconds (ms), during which any request
    # against the target routing controls will fail. This helps prevent
    # "flapping" of state. The wait period is 5000 ms by default, but you
    # can choose a custom value.
    member wait_period_ms : ::Int32, "WaitPeriodMs", required: true

    define_shape_methods
  end

  # A new gating rule for a control panel.
  class NewGatingRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the control panel.
    member control_panel_arn : ::String, "ControlPanelArn", required: true

    # **Required.**
    # The gating controls for the new gating rule. That is, routing controls
    # that are evaluated by the rule configuration that you specify.
    member gating_controls : ::Array(::String), "GatingControls", required: true

    # **Required.**
    # The name for the new gating rule.
    member name : ::String, "Name", required: true

    # **Required.**
    # The criteria that you set for specific gating controls (routing
    # controls) that designate how many control states must be ON to allow
    # you to change (set or unset) the target control states.
    member rule_config : AWS::Route53RecoveryControlConfig::RuleConfig, "RuleConfig", required: true

    # **Required.**
    # Routing controls that can only be set or unset if the specified
    # RuleConfig evaluates to true for the specified GatingControls. For
    # example, say you have three gating controls, one for each of three
    # Amazon Web Services Regions. Now you specify ATLEAST 2 as your
    # RuleConfig. With these settings, you can only change (set or unset)
    # the routing controls that you have specified as TargetControls if that
    # rule evaluates to true.
    #
    # In other words, your ability to change the routing controls that you
    # have specified as TargetControls is gated by the rule that you set for
    # the routing controls in GatingControls.
    member target_controls : ::Array(::String), "TargetControls", required: true

    # **Required.**
    # An evaluation period, in milliseconds (ms), during which any request
    # against the target routing controls will fail. This helps prevent
    # "flapping" of state. The wait period is 5000 ms by default, but you
    # can choose a custom value.
    member wait_period_ms : ::Int32, "WaitPeriodMs", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # 404 response - MalformedQueryString. The query string contains a syntax
  # error or resource not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A routing control has one of two states: ON and OFF. You can map the
  # routing control state to the state of an Amazon Route 53 health check,
  # which can be used to control traffic routing.
  class RoutingControl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the control panel that includes the
    # routing control.
    member control_panel_arn : ::String, "ControlPanelArn"

    # The name of the routing control.
    member name : ::String, "Name"

    # The Amazon Resource Name (ARN) of the routing control.
    member routing_control_arn : ::String, "RoutingControlArn"

    # The deployment status of a routing control. Status can be one of the
    # following: PENDING, DEPLOYED, PENDING_DELETION.
    member status : (AWS::Route53RecoveryControlConfig::Status | ::String), "Status", converter: AWS::Route53RecoveryControlConfig::Converters::Status

    # The Amazon Web Services account ID of the routing control owner.
    member owner : ::String, "Owner"

    define_shape_methods
  end

  # A safety rule. A safety rule can be an assertion rule or a gating rule.
  class Rule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An assertion rule enforces that, when a routing control state is
    # changed, the criteria set by the rule configuration is met. Otherwise,
    # the change to the routing control state is not accepted. For example,
    # the criteria might be that at least one routing control state is On
    # after the transaction so that traffic continues to flow to at least
    # one cell for the application. This ensures that you avoid a fail-open
    # scenario.
    member assertion : AWS::Route53RecoveryControlConfig::AssertionRule, "ASSERTION"

    # A gating rule verifies that a gating routing control or set of gating
    # routing controls, evaluates as true, based on a rule configuration
    # that you specify, which allows a set of routing control state changes
    # to complete.
    #
    # For example, if you specify one gating routing control and you set the
    # Type in the rule configuration to OR, that indicates that you must set
    # the gating routing control to On for the rule to evaluate as true;
    # that is, for the gating control "switch" to be "On". When you do that,
    # then you can update the routing control states for the target routing
    # controls that you specify in the gating rule.
    member gating : AWS::Route53RecoveryControlConfig::GatingRule, "GATING"

    define_shape_methods
  end

  # The rule configuration for an assertion rule. That is, the criteria that
  # you set for specific assertion controls (routing controls) that specify
  # how many control states must be ON after a transaction completes.
  class RuleConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Logical negation of the rule. If the rule would usually evaluate true,
    # it's evaluated as false, and vice versa.
    member inverted : ::Bool, "Inverted", required: true

    # **Required.**
    # The value of N, when you specify an ATLEAST rule type. That is,
    # Threshold is the number of controls that must be set when you specify
    # an ATLEAST type.
    member threshold : ::Int32, "Threshold", required: true

    # **Required.**
    # A rule can be one of the following: ATLEAST, AND, or OR.
    member type_ : (AWS::Route53RecoveryControlConfig::RuleType | ::String), "Type", converter: AWS::Route53RecoveryControlConfig::Converters::RuleType, required: true

    define_shape_methods
  end

  # An enumerated type that determines how the evaluated rules are
  # processed. RuleType can be one of the following:
  #
  # ATLEAST - At least N routing controls must be set. You specify N as the
  # Threshold in the rule configuration.
  #
  # AND - All routing controls must be set. This is a shortcut for "At least
  # N," where N is the total number of controls in the rule.
  #
  # OR - Any control must be set. This is a shortcut for "At least N," where
  # N is 1.
  ::AWS::Core.define_aws_enum(::AWS::Route53RecoveryControlConfig::RuleType, RuleType,
    {Atleast, "ATLEAST", ""},
    {And, "AND", ""},
    {Or, "OR", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # 402 response - You attempted to create more resources than the service
  # allows based on service quotas.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The deployment status of a resource. Status can be one of the following:
  #
  # PENDING: Amazon Route 53 Application Recovery Controller is creating the
  # resource.
  #
  # DEPLOYED: The resource is deployed and ready to use.
  #
  # PENDING_DELETION: Amazon Route 53 Application Recovery Controller is
  # deleting the resource.
  ::AWS::Core.define_aws_enum(::AWS::Route53RecoveryControlConfig::Status, Status,
    {Pending, "PENDING", ""},
    {Deployed, "DEPLOYED", ""},
    {PendingDeletion, "PENDING_DELETION", ""},
  )

  # Request of adding tag to the resource
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource that's tagged.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The tags associated with the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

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

  # 429 response - LimitExceededException or TooManyRequestsException.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) for the resource that's tagged.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Keys for the tags to be removed.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "TagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The details of the cluster that you're updating.
  class UpdateClusterRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the cluster.
    member cluster_arn : ::String, "ClusterArn", required: true

    # **Required.**
    # The network type of the cluster. NetworkType can be one of the
    # following: IPV4, DUALSTACK.
    member network_type : (AWS::Route53RecoveryControlConfig::NetworkType | ::String), "NetworkType", converter: AWS::Route53RecoveryControlConfig::Converters::NetworkType, required: true

    define_shape_methods
  end

  class UpdateClusterResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cluster that was updated.
    member cluster : AWS::Route53RecoveryControlConfig::Cluster, "Cluster"

    define_shape_methods
  end

  # The details of the control panel that you're updating.
  class UpdateControlPanelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the control panel.
    member control_panel_arn : ::String, "ControlPanelArn", required: true

    # **Required.**
    # The name of the control panel.
    member control_panel_name : ::String, "ControlPanelName", required: true

    define_shape_methods
  end

  class UpdateControlPanelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The control panel to update.
    member control_panel : AWS::Route53RecoveryControlConfig::ControlPanel, "ControlPanel"

    define_shape_methods
  end

  # The details of the routing control that you're updating.
  class UpdateRoutingControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the routing control.
    member routing_control_arn : ::String, "RoutingControlArn", required: true

    # **Required.**
    # The name of the routing control.
    member routing_control_name : ::String, "RoutingControlName", required: true

    define_shape_methods
  end

  class UpdateRoutingControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The routing control that was updated.
    member routing_control : AWS::Route53RecoveryControlConfig::RoutingControl, "RoutingControl"

    define_shape_methods
  end

  # A rule that you add to Application Recovery Controller to ensure that
  # recovery actions don't accidentally impair your application's
  # availability.
  class UpdateSafetyRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The assertion rule to update.
    member assertion_rule_update : AWS::Route53RecoveryControlConfig::AssertionRuleUpdate, "AssertionRuleUpdate"

    # The gating rule to update.
    member gating_rule_update : AWS::Route53RecoveryControlConfig::GatingRuleUpdate, "GatingRuleUpdate"

    define_shape_methods
  end

  class UpdateSafetyRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assertion rule updated.
    member assertion_rule : AWS::Route53RecoveryControlConfig::AssertionRule, "AssertionRule"

    # The gating rule updated.
    member gating_rule : AWS::Route53RecoveryControlConfig::GatingRule, "GatingRule"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # 400 response - Multiple causes. For example, you might have a malformed
  # query string and input parameter might be out of range, or you might
  # have used parameters together incorrectly.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
