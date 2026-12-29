require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Route53RecoveryControlConfig
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("route53-recovery-control-config", config, sdk_id: "Route53 Recovery Control Config")
    end

    # Create a new cluster. A cluster is a set of redundant Regional
    # endpoints against which you can run API calls to update or get the
    # state of one or more routing controls. Each cluster has a name,
    # status, Amazon Resource Name (ARN), and an array of the five cluster
    # endpoints (one for each supported Amazon Web Services Region) that you
    # can use with API calls to the cluster data plane.
    rest_operation create_cluster, "CreateCluster", ::AWS::Route53RecoveryControlConfig::CreateClusterRequest, ::AWS::Route53RecoveryControlConfig::CreateClusterResponse, "POST", "/cluster",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new control panel. A control panel represents a group of
    # routing controls that can be changed together in a single transaction.
    # You can use a control panel to centrally view the operational status
    # of applications across your organization, and trigger multi-app
    # failovers in a single transaction, for example, to fail over an
    # Availability Zone or Amazon Web Services Region.
    rest_operation create_control_panel, "CreateControlPanel", ::AWS::Route53RecoveryControlConfig::CreateControlPanelRequest, ::AWS::Route53RecoveryControlConfig::CreateControlPanelResponse, "POST", "/controlpanel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new routing control.
    #
    # A routing control has one of two states: ON and OFF. You can map the
    # routing control state to the state of an Amazon Route 53 health check,
    # which can be used to control traffic routing.
    #
    # To get or update the routing control state, see the Recovery Cluster
    # (data plane) API actions for Amazon Route 53 Application Recovery
    # Controller.
    rest_operation create_routing_control, "CreateRoutingControl", ::AWS::Route53RecoveryControlConfig::CreateRoutingControlRequest, ::AWS::Route53RecoveryControlConfig::CreateRoutingControlResponse, "POST", "/routingcontrol",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a safety rule in a control panel. Safety rules let you add
    # safeguards around changing routing control states, and for enabling
    # and disabling routing controls, to help prevent unexpected outcomes.
    #
    # There are two types of safety rules: assertion rules and gating rules.
    #
    # Assertion rule: An assertion rule enforces that, when you change a
    # routing control state, that a certain criteria is met. For example,
    # the criteria might be that at least one routing control state is On
    # after the transaction so that traffic continues to flow to at least
    # one cell for the application. This ensures that you avoid a fail-open
    # scenario.
    #
    # Gating rule: A gating rule lets you configure a gating routing control
    # as an overall "on/off" switch for a group of routing controls. Or, you
    # can configure more complex gating scenarios, for example by
    # configuring multiple gating routing controls.
    #
    # For more information, see [Safety
    # rules](https://docs.aws.amazon.com/r53recovery/latest/dg/routing-control.safety-rules.html)
    # in the Amazon Route 53 Application Recovery Controller Developer
    # Guide.
    rest_operation create_safety_rule, "CreateSafetyRule", ::AWS::Route53RecoveryControlConfig::CreateSafetyRuleRequest, ::AWS::Route53RecoveryControlConfig::CreateSafetyRuleResponse, "POST", "/safetyrule",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ValidationException],
      idempotency_token: true

    # Delete a cluster.
    rest_operation delete_cluster, "DeleteCluster", ::AWS::Route53RecoveryControlConfig::DeleteClusterRequest, ::AWS::Route53RecoveryControlConfig::DeleteClusterResponse, "DELETE", "/cluster/{ClusterArn}", path_shape: "DeleteClusterRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a control panel.
    rest_operation delete_control_panel, "DeleteControlPanel", ::AWS::Route53RecoveryControlConfig::DeleteControlPanelRequest, ::AWS::Route53RecoveryControlConfig::DeleteControlPanelResponse, "DELETE", "/controlpanel/{ControlPanelArn}", path_shape: "DeleteControlPanelRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a routing control.
    rest_operation delete_routing_control, "DeleteRoutingControl", ::AWS::Route53RecoveryControlConfig::DeleteRoutingControlRequest, ::AWS::Route53RecoveryControlConfig::DeleteRoutingControlResponse, "DELETE", "/routingcontrol/{RoutingControlArn}", path_shape: "DeleteRoutingControlRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a safety rule.
    #
    # />
    rest_operation delete_safety_rule, "DeleteSafetyRule", ::AWS::Route53RecoveryControlConfig::DeleteSafetyRuleRequest, ::AWS::Route53RecoveryControlConfig::DeleteSafetyRuleResponse, "DELETE", "/safetyrule/{SafetyRuleArn}", path_shape: "DeleteSafetyRuleRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Display the details about a cluster. The response includes the cluster
    # name, endpoints, status, and Amazon Resource Name (ARN).
    rest_operation describe_cluster, "DescribeCluster", ::AWS::Route53RecoveryControlConfig::DescribeClusterRequest, ::AWS::Route53RecoveryControlConfig::DescribeClusterResponse, "GET", "/cluster/{ClusterArn}", path_shape: "DescribeClusterRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Displays details about a control panel.
    rest_operation describe_control_panel, "DescribeControlPanel", ::AWS::Route53RecoveryControlConfig::DescribeControlPanelRequest, ::AWS::Route53RecoveryControlConfig::DescribeControlPanelResponse, "GET", "/controlpanel/{ControlPanelArn}", path_shape: "DescribeControlPanelRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Displays details about a routing control. A routing control has one of
    # two states: ON and OFF. You can map the routing control state to the
    # state of an Amazon Route 53 health check, which can be used to control
    # routing.
    #
    # To get or update the routing control state, see the Recovery Cluster
    # (data plane) API actions for Amazon Route 53 Application Recovery
    # Controller.
    rest_operation describe_routing_control, "DescribeRoutingControl", ::AWS::Route53RecoveryControlConfig::DescribeRoutingControlRequest, ::AWS::Route53RecoveryControlConfig::DescribeRoutingControlResponse, "GET", "/routingcontrol/{RoutingControlArn}", path_shape: "DescribeRoutingControlRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns information about a safety rule.
    rest_operation describe_safety_rule, "DescribeSafetyRule", ::AWS::Route53RecoveryControlConfig::DescribeSafetyRuleRequest, ::AWS::Route53RecoveryControlConfig::DescribeSafetyRuleResponse, "GET", "/safetyrule/{SafetyRuleArn}", path_shape: "DescribeSafetyRuleRequest",
      errors: [ResourceNotFoundException, ValidationException]

    # Get information about the resource policy for a cluster.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::Route53RecoveryControlConfig::GetResourcePolicyRequest, ::AWS::Route53RecoveryControlConfig::GetResourcePolicyResponse, "GET", "/resourcePolicy/{ResourceArn}", path_shape: "GetResourcePolicyRequest",
      errors: [InternalServerException, ResourceNotFoundException]

    # Returns an array of all Amazon Route 53 health checks associated with
    # a specific routing control.
    rest_operation list_associated_route53_health_checks, "ListAssociatedRoute53HealthChecks", ::AWS::Route53RecoveryControlConfig::ListAssociatedRoute53HealthChecksRequest, ::AWS::Route53RecoveryControlConfig::ListAssociatedRoute53HealthChecksResponse, "GET", "/routingcontrol/{RoutingControlArn}/associatedRoute53HealthChecks", path_shape: "ListAssociatedRoute53HealthChecksRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Returns an array of all the clusters in an account.
    rest_operation list_clusters, "ListClusters", ::AWS::Route53RecoveryControlConfig::ListClustersRequest, ::AWS::Route53RecoveryControlConfig::ListClustersResponse, "GET", "/cluster",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns an array of control panels in an account or in a cluster.
    rest_operation list_control_panels, "ListControlPanels", ::AWS::Route53RecoveryControlConfig::ListControlPanelsRequest, ::AWS::Route53RecoveryControlConfig::ListControlPanelsResponse, "GET", "/controlpanels",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns an array of routing controls for a control panel. A routing
    # control is an Amazon Route 53 Application Recovery Controller
    # construct that has one of two states: ON and OFF. You can map the
    # routing control state to the state of an Amazon Route 53 health check,
    # which can be used to control routing.
    rest_operation list_routing_controls, "ListRoutingControls", ::AWS::Route53RecoveryControlConfig::ListRoutingControlsRequest, ::AWS::Route53RecoveryControlConfig::ListRoutingControlsResponse, "GET", "/controlpanel/{ControlPanelArn}/routingcontrols", path_shape: "ListRoutingControlsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List the safety rules (the assertion rules and gating rules) that
    # you've defined for the routing controls in a control panel.
    rest_operation list_safety_rules, "ListSafetyRules", ::AWS::Route53RecoveryControlConfig::ListSafetyRulesRequest, ::AWS::Route53RecoveryControlConfig::ListSafetyRulesResponse, "GET", "/controlpanel/{ControlPanelArn}/safetyrules", path_shape: "ListSafetyRulesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::Route53RecoveryControlConfig::ListTagsForResourceRequest, ::AWS::Route53RecoveryControlConfig::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Adds a tag to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::Route53RecoveryControlConfig::TagResourceRequest, ::AWS::Route53RecoveryControlConfig::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Removes a tag from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::Route53RecoveryControlConfig::UntagResourceRequest, ::AWS::Route53RecoveryControlConfig::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    # Updates an existing cluster. You can only update the network type of a
    # cluster.
    rest_operation update_cluster, "UpdateCluster", ::AWS::Route53RecoveryControlConfig::UpdateClusterRequest, ::AWS::Route53RecoveryControlConfig::UpdateClusterResponse, "PUT", "/cluster",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a control panel. The only update you can make to a control
    # panel is to change the name of the control panel.
    rest_operation update_control_panel, "UpdateControlPanel", ::AWS::Route53RecoveryControlConfig::UpdateControlPanelRequest, ::AWS::Route53RecoveryControlConfig::UpdateControlPanelResponse, "PUT", "/controlpanel",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates a routing control. You can only update the name of the routing
    # control. To get or update the routing control state, see the Recovery
    # Cluster (data plane) API actions for Amazon Route 53 Application
    # Recovery Controller.
    rest_operation update_routing_control, "UpdateRoutingControl", ::AWS::Route53RecoveryControlConfig::UpdateRoutingControlRequest, ::AWS::Route53RecoveryControlConfig::UpdateRoutingControlResponse, "PUT", "/routingcontrol",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update a safety rule (an assertion rule or gating rule). You can only
    # update the name and the waiting period for a safety rule. To make
    # other updates, delete the safety rule and create a new one.
    rest_operation update_safety_rule, "UpdateSafetyRule", ::AWS::Route53RecoveryControlConfig::UpdateSafetyRuleRequest, ::AWS::Route53RecoveryControlConfig::UpdateSafetyRuleResponse, "PUT", "/safetyrule",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ValidationException]

    def list_associated_route53_health_checks_pages(input : ListAssociatedRoute53HealthChecksRequest) : ::Iterator(ListAssociatedRoute53HealthChecksResponse)
      Paginators::ListAssociatedRoute53HealthChecks.new(self, input)
    end

    define_kwargs_overload(:list_associated_route53_health_checks_pages, ListAssociatedRoute53HealthChecksRequest, ::Iterator(ListAssociatedRoute53HealthChecksResponse))

    def list_associated_route53_health_checks_each_item(input : ListAssociatedRoute53HealthChecksRequest) : ::Iterator(::String)
      list_associated_route53_health_checks_pages(input).flat_map do |page|
        page.health_check_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_associated_route53_health_checks_each_item, ListAssociatedRoute53HealthChecksRequest, ::Iterator(::String))

    def list_clusters_pages(input : ListClustersRequest) : ::Iterator(ListClustersResponse)
      Paginators::ListClusters.new(self, input)
    end

    define_kwargs_overload(:list_clusters_pages, ListClustersRequest, ::Iterator(ListClustersResponse))

    def list_clusters_each_item(input : ListClustersRequest) : ::Iterator(Cluster)
      list_clusters_pages(input).flat_map do |page|
        page.clusters || ::Array(Cluster?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_clusters_each_item, ListClustersRequest, ::Iterator(Cluster))

    def list_control_panels_pages(input : ListControlPanelsRequest) : ::Iterator(ListControlPanelsResponse)
      Paginators::ListControlPanels.new(self, input)
    end

    define_kwargs_overload(:list_control_panels_pages, ListControlPanelsRequest, ::Iterator(ListControlPanelsResponse))

    def list_control_panels_each_item(input : ListControlPanelsRequest) : ::Iterator(ControlPanel)
      list_control_panels_pages(input).flat_map do |page|
        page.control_panels || ::Array(ControlPanel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_control_panels_each_item, ListControlPanelsRequest, ::Iterator(ControlPanel))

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

    def list_safety_rules_pages(input : ListSafetyRulesRequest) : ::Iterator(ListSafetyRulesResponse)
      Paginators::ListSafetyRules.new(self, input)
    end

    define_kwargs_overload(:list_safety_rules_pages, ListSafetyRulesRequest, ::Iterator(ListSafetyRulesResponse))

    def list_safety_rules_each_item(input : ListSafetyRulesRequest) : ::Iterator(Rule)
      list_safety_rules_pages(input).flat_map do |page|
        page.safety_rules || ::Array(Rule?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_safety_rules_each_item, ListSafetyRulesRequest, ::Iterator(Rule))

    # Wait until a cluster is created
    def wait_until_cluster_created(input : DescribeClusterRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeClusterResponse
      AWS::Waiters.poll(
        waiter_name: "ClusterCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeClusterResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_cluster(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try { |__v| __v.to_s == "DEPLOYED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try { |__v| __v.to_s == "PENDING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeClusterResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_created, DescribeClusterRequest, DescribeClusterResponse)

    # Wait for a cluster to be deleted
    def wait_until_cluster_deleted(input : DescribeClusterRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ClusterDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeClusterResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_cluster(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.cluster).try(&.status).try { |__v| __v.to_s == "PENDING_DELETION" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_cluster_deleted, DescribeClusterRequest, ::Nil)

    # Wait until a control panel is created
    def wait_until_control_panel_created(input : DescribeControlPanelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeControlPanelResponse
      AWS::Waiters.poll(
        waiter_name: "ControlPanelCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeControlPanelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_control_panel(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.control_panel).try(&.status).try { |__v| __v.to_s == "DEPLOYED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.control_panel).try(&.status).try { |__v| __v.to_s == "PENDING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeControlPanelResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_control_panel_created, DescribeControlPanelRequest, DescribeControlPanelResponse)

    # Wait until a control panel is deleted
    def wait_until_control_panel_deleted(input : DescribeControlPanelRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "ControlPanelDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeControlPanelResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_control_panel(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.control_panel).try(&.status).try { |__v| __v.to_s == "PENDING_DELETION" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_control_panel_deleted, DescribeControlPanelRequest, ::Nil)

    # Wait until a routing control is created
    def wait_until_routing_control_created(input : DescribeRoutingControlRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : DescribeRoutingControlResponse
      AWS::Waiters.poll(
        waiter_name: "RoutingControlCreated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeRoutingControlResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_routing_control(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.routing_control).try(&.status).try { |__v| __v.to_s == "DEPLOYED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.routing_control).try(&.status).try { |__v| __v.to_s == "PENDING" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(DescribeRoutingControlResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_routing_control_created, DescribeRoutingControlRequest, DescribeRoutingControlResponse)

    # Wait for a routing control to be deleted
    def wait_until_routing_control_deleted(input : DescribeRoutingControlRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "RoutingControlDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : DescribeRoutingControlResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_routing_control(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((!__succeeded && __error_code == "ResourceNotFoundException"))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.routing_control).try(&.status).try { |__v| __v.to_s == "PENDING_DELETION" }))))
          __matched_state = "retry"
        end
        if __matched_state.nil? && ((!__succeeded && __error_code == "InternalServerException"))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then nil
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(::Nil)
    end

    define_kwargs_overload_for_waiter(:wait_until_routing_control_deleted, DescribeRoutingControlRequest, ::Nil)
    OPERATIONS = {
      {name: :create_cluster, input: CreateClusterRequest, output: CreateClusterResponse, kind: :request},
      {name: :create_control_panel, input: CreateControlPanelRequest, output: CreateControlPanelResponse, kind: :request},
      {name: :create_routing_control, input: CreateRoutingControlRequest, output: CreateRoutingControlResponse, kind: :request},
      {name: :create_safety_rule, input: CreateSafetyRuleRequest, output: CreateSafetyRuleResponse, kind: :request},
      {name: :delete_cluster, input: DeleteClusterRequest, output: DeleteClusterResponse, kind: :request},
      {name: :delete_control_panel, input: DeleteControlPanelRequest, output: DeleteControlPanelResponse, kind: :request},
      {name: :delete_routing_control, input: DeleteRoutingControlRequest, output: DeleteRoutingControlResponse, kind: :request},
      {name: :delete_safety_rule, input: DeleteSafetyRuleRequest, output: DeleteSafetyRuleResponse, kind: :request},
      {name: :describe_cluster, input: DescribeClusterRequest, output: DescribeClusterResponse, kind: :request},
      {name: :describe_control_panel, input: DescribeControlPanelRequest, output: DescribeControlPanelResponse, kind: :request},
      {name: :describe_routing_control, input: DescribeRoutingControlRequest, output: DescribeRoutingControlResponse, kind: :request},
      {name: :describe_safety_rule, input: DescribeSafetyRuleRequest, output: DescribeSafetyRuleResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :list_associated_route53_health_checks, input: ListAssociatedRoute53HealthChecksRequest, output: ListAssociatedRoute53HealthChecksResponse, kind: :request},
      {name: :list_clusters, input: ListClustersRequest, output: ListClustersResponse, kind: :request},
      {name: :list_control_panels, input: ListControlPanelsRequest, output: ListControlPanelsResponse, kind: :request},
      {name: :list_routing_controls, input: ListRoutingControlsRequest, output: ListRoutingControlsResponse, kind: :request},
      {name: :list_safety_rules, input: ListSafetyRulesRequest, output: ListSafetyRulesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_cluster, input: UpdateClusterRequest, output: UpdateClusterResponse, kind: :request},
      {name: :update_control_panel, input: UpdateControlPanelRequest, output: UpdateControlPanelResponse, kind: :request},
      {name: :update_routing_control, input: UpdateRoutingControlRequest, output: UpdateRoutingControlResponse, kind: :request},
      {name: :update_safety_rule, input: UpdateSafetyRuleRequest, output: UpdateSafetyRuleResponse, kind: :request},
    }
  end
end
