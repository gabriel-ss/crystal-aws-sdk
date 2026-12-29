require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Route53RecoveryCluster
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("ToggleCustomerAPI", "route53-recovery-cluster", "1.0", config, sdk_id: "Route53 Recovery Cluster")
    end

    # Get the state for a routing control. A routing control is a simple
    # on/off switch that you 				can use to route traffic to cells. When a
    # routing control state is set to ON, traffic flows to a cell. When
    # 				the state is set to OFF, traffic does not flow.
    #
    # Before you can create a routing control, you must first create a
    # cluster, and then host the control 				in a control panel on the
    # cluster. For more information, see [Create routing control
    # structures](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.create.html)
    # in the Amazon Route 53 Application Recovery Controller Developer
    # Guide. 				You access one of the endpoints for the cluster to get or
    # update the routing control state to 				redirect traffic for your
    # application.
    #
    # *You must specify Regional endpoints when you work with API cluster
    # operations 				to get or update routing control states in Route 53
    # ARC.*
    #
    # To see a code example for getting a routing control state, including
    # accessing Regional cluster endpoints 				in sequence, see [API
    # examples](https://docs.aws.amazon.com/r53recovery/latest/dg/service_code_examples_actions.html)
    # 				in the Amazon Route 53 Application Recovery Controller Developer
    # Guide.
    #
    # Learn more about working with routing controls in the following topics
    # in the 				Amazon Route 53 Application Recovery Controller Developer
    # Guide:
    #
    # - [Viewing and updating routing control
    #   states](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.update.html)
    # - [Working with routing controls in Route 53
    #   ARC](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.html)
    json_operation get_routing_control_state, "GetRoutingControlState", ::AWS::Route53RecoveryCluster::GetRoutingControlStateRequest, ::AWS::Route53RecoveryCluster::GetRoutingControlStateResponse,
      errors: [AccessDeniedException, EndpointTemporarilyUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List routing control names and Amazon Resource Names (ARNs), as well
    # as the routing control 			state for each routing control, along with
    # the control panel name and control panel ARN for the routing controls.
    # 			If you specify a control panel ARN, this call lists the routing
    # controls in the control panel. Otherwise, it lists 			all the routing
    # controls in the cluster.
    #
    # A routing control is a simple on/off switch in Route 53 ARC that you
    # 			can use to route traffic to cells. When a routing control state is
    # set to ON, traffic flows to a cell. When 			the state is set to OFF,
    # traffic does not flow.
    #
    # Before you can create a routing control, you must first create a
    # cluster, and then host the control 			in a control panel on the
    # cluster. For more information, see [Create routing control
    # structures](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.create.html)
    # in the Amazon Route 53 Application Recovery Controller Developer
    # Guide. 			You access one of the endpoints for the cluster to get or
    # update the routing control state to 			redirect traffic for your
    # application.
    #
    # *You must specify Regional endpoints when you work with API cluster
    # operations 			to use this API operation to list routing controls in
    # Route 53 ARC.*
    #
    # Learn more about working with routing controls in the following topics
    # in the 			Amazon Route 53 Application Recovery Controller Developer
    # Guide:
    #
    # - [Viewing and updating routing control
    #   states](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.update.html)
    # - [Working with routing controls in Route 53
    #   ARC](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.html)
    json_operation list_routing_controls, "ListRoutingControls", ::AWS::Route53RecoveryCluster::ListRoutingControlsRequest, ::AWS::Route53RecoveryCluster::ListRoutingControlsResponse,
      errors: [AccessDeniedException, EndpointTemporarilyUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Set the state of the routing control to reroute traffic. You can set
    # the value to ON or 			OFF. When the state is ON, traffic flows to a
    # cell. When the state is OFF, traffic does not 			flow.
    #
    # With Route 53 ARC, you can add safety rules for routing controls,
    # which are safeguards for routing 				control state updates that help
    # prevent unexpected outcomes, like fail open traffic routing. However,
    # 				there are scenarios when you might want to bypass the routing
    # control safeguards that are enforced with 				safety rules that you've
    # configured. For example, you might want to fail over quickly for
    # disaster recovery, 				and one or more safety rules might be
    # unexpectedly preventing you from updating a routing control state to
    # 				reroute traffic. In a "break glass" scenario like this, you can
    # override one or more safety rules to change 				a routing control
    # state and fail over your application.
    #
    # The `SafetyRulesToOverride` property enables you override one or more
    # safety rules and 				update routing control states. For more
    # information, see 				[Override safety rules to reroute
    # traffic](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.override-safety-rule.html)
    # in the Amazon Route 53 Application Recovery Controller Developer
    # Guide.
    #
    # *You must specify Regional endpoints when you work with API cluster
    # operations 				to get or update routing control states in Route 53
    # ARC.*
    #
    # To see a code example for getting a routing control state, including
    # accessing Regional cluster endpoints 				in sequence, see [API
    # examples](https://docs.aws.amazon.com/r53recovery/latest/dg/service_code_examples_actions.html)
    # 				in the Amazon Route 53 Application Recovery Controller Developer
    # Guide.
    #
    # - [Viewing and updating routing control
    #   states](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.update.html)
    # - [Working with routing controls
    #   overall](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.html)
    json_operation update_routing_control_state, "UpdateRoutingControlState", ::AWS::Route53RecoveryCluster::UpdateRoutingControlStateRequest, ::AWS::Route53RecoveryCluster::UpdateRoutingControlStateResponse,
      errors: [AccessDeniedException, ConflictException, EndpointTemporarilyUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Set multiple routing control states. You can set the value for each
    # state to be ON or OFF. 			When the state is ON, traffic flows to a
    # cell. When it's OFF, traffic does not 			flow.
    #
    # With Route 53 ARC, you can add safety rules for routing controls,
    # which are safeguards for routing 				control state updates that help
    # prevent unexpected outcomes, like fail open traffic routing. However,
    # 				there are scenarios when you might want to bypass the routing
    # control safeguards that are enforced with 				safety rules that you've
    # configured. For example, you might want to fail over quickly for
    # disaster recovery, 				and one or more safety rules might be
    # unexpectedly preventing you from updating a routing control state to
    # 				reroute traffic. In a "break glass" scenario like this, you can
    # override one or more safety rules to change 				a routing control
    # state and fail over your application.
    #
    # The `SafetyRulesToOverride` property enables you override one or more
    # safety rules and 				update routing control states. For more
    # information, see 				[Override safety rules to reroute
    # traffic](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.override-safety-rule.html)
    # in the Amazon Route 53 Application Recovery Controller Developer
    # Guide.
    #
    # *You must specify Regional endpoints when you work with API cluster
    # operations 				to get or update routing control states in Route 53
    # ARC.*
    #
    # To see a code example for getting a routing control state, including
    # accessing Regional cluster endpoints 				in sequence, see [API
    # examples](https://docs.aws.amazon.com/r53recovery/latest/dg/service_code_examples_actions.html)
    # 				in the Amazon Route 53 Application Recovery Controller Developer
    # Guide.
    #
    # - [Viewing and updating routing control
    #   states](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.update.html)
    # - [Working with routing controls
    #   overall](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.html)
    json_operation update_routing_control_states, "UpdateRoutingControlStates", ::AWS::Route53RecoveryCluster::UpdateRoutingControlStatesRequest, ::AWS::Route53RecoveryCluster::UpdateRoutingControlStatesResponse,
      errors: [AccessDeniedException, ConflictException, EndpointTemporarilyUnavailableException, InternalServerException, ResourceNotFoundException, ServiceLimitExceededException, ThrottlingException, ValidationException]

    def list_routing_controls_pages(input : ListRoutingControlsRequest) : ::Iterator(ListRoutingControlsResponse)
      Paginators::ListRoutingControls.new(self, input)
    end

    define_kwargs_overload(:list_routing_controls_pages, ListRoutingControlsRequest, ::Iterator(ListRoutingControlsResponse))

    def list_routing_controls_each_item(input : ListRoutingControlsRequest) : ::Iterator(RoutingControl)
      list_routing_controls_pages(input).flat_map do |page|
        page.routing_controls || ::Array(RoutingControl?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_routing_controls_each_item, ListRoutingControlsRequest, ::Iterator(RoutingControl))
    OPERATIONS = {
      {name: :get_routing_control_state, input: GetRoutingControlStateRequest, output: GetRoutingControlStateResponse, kind: :request},
      {name: :list_routing_controls, input: ListRoutingControlsRequest, output: ListRoutingControlsResponse, kind: :request},
      {name: :update_routing_control_state, input: UpdateRoutingControlStateRequest, output: UpdateRoutingControlStateResponse, kind: :request},
      {name: :update_routing_control_states, input: UpdateRoutingControlStatesRequest, output: UpdateRoutingControlStatesResponse, kind: :request},
    }
  end
end
