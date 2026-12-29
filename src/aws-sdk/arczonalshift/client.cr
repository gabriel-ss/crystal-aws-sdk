require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ARCZonalShift
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("arc-zonal-shift", config, sdk_id: "ARC Zonal Shift")
    end

    # Returns the autoshifts for an Amazon Web Services Region. By default,
    # the call returns only `ACTIVE` autoshifts. Optionally, you can specify
    # the `status` parameter to return `COMPLETED` autoshifts.
    rest_operation list_autoshifts, "ListAutoshifts", ::AWS::ARCZonalShift::ListAutoshiftsRequest, ::AWS::ARCZonalShift::ListAutoshiftsResponse, "GET", "/autoshifts",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns the status of the autoshift observer notification. Autoshift
    # observer notifications notify you through Amazon EventBridge when
    # there is an autoshift event for zonal autoshift. The status can be
    # `ENABLED` or `DISABLED`. When `ENABLED`, a notification is sent when
    # an autoshift is triggered. When `DISABLED`, notifications are not
    # sent.
    rest_operation get_autoshift_observer_notification_status, "GetAutoshiftObserverNotificationStatus", ::AWS::ARCZonalShift::GetAutoshiftObserverNotificationStatusRequest, ::AWS::ARCZonalShift::GetAutoshiftObserverNotificationStatusResponse, "GET", "/autoshift-observer-notification",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException]

    # Update the status of autoshift observer notification. Autoshift
    # observer notification enables you to be notified, through Amazon
    # EventBridge, when there is an autoshift event for zonal autoshift.
    #
    # If the status is `ENABLED`, ARC includes all autoshift events when you
    # use the EventBridge pattern `Autoshift In Progress`. When the status
    # is `DISABLED`, ARC includes only autoshift events for autoshifts when
    # one or more of your resources is included in the autoshift.
    #
    # For more information, see [Notifications for practice runs and
    # autoshifts](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.how-it-works.html#ZAShiftNotification)
    # in the Amazon Application Recovery Controller Developer Guide.
    rest_operation update_autoshift_observer_notification_status, "UpdateAutoshiftObserverNotificationStatus", ::AWS::ARCZonalShift::UpdateAutoshiftObserverNotificationStatusRequest, ::AWS::ARCZonalShift::UpdateAutoshiftObserverNotificationStatusResponse, "PUT", "/autoshift-observer-notification",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Get information about a resource that's been registered for zonal
    # shifts with Amazon Application Recovery Controller in this Amazon Web
    # Services Region. Resources that are registered for zonal shifts are
    # managed resources in ARC. You can start zonal shifts and configure
    # zonal autoshift for managed resources.
    rest_operation get_managed_resource, "GetManagedResource", ::AWS::ARCZonalShift::GetManagedResourceRequest, ::AWS::ARCZonalShift::GetManagedResourceResponse, "GET", "/managedresources/{resourceIdentifier}", path_shape: "GetManagedResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all the resources in your Amazon Web Services account in this
    # Amazon Web Services Region that are managed for zonal shifts in Amazon
    # Application Recovery Controller, and information about them. The
    # information includes the zonal autoshift status for the resource, as
    # well as the Amazon Resource Name (ARN), the Availability Zones that
    # each resource is deployed in, and the resource name.
    rest_operation list_managed_resources, "ListManagedResources", ::AWS::ARCZonalShift::ListManagedResourcesRequest, ::AWS::ARCZonalShift::ListManagedResourcesResponse, "GET", "/managedresources",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # The zonal autoshift configuration for a resource includes the practice
    # run configuration and the status for running autoshifts, zonal
    # autoshift status. When a resource has a practice run configuration,
    # ARC starts weekly zonal shifts for the resource, to shift traffic away
    # from an Availability Zone. Weekly practice runs help you to make sure
    # that your application can continue to operate normally with the loss
    # of one Availability Zone.
    #
    # You can update the zonal autoshift status to enable or disable zonal
    # autoshift. When zonal autoshift is `ENABLED`, you authorize Amazon Web
    # Services to shift away resource traffic for an application from an
    # Availability Zone during events, on your behalf, to help reduce time
    # to recovery. Traffic is also shifted away for the required weekly
    # practice runs.
    rest_operation update_zonal_autoshift_configuration, "UpdateZonalAutoshiftConfiguration", ::AWS::ARCZonalShift::UpdateZonalAutoshiftConfigurationRequest, ::AWS::ARCZonalShift::UpdateZonalAutoshiftConfigurationResponse, "PUT", "/managedresources/{resourceIdentifier}", path_shape: "UpdateZonalAutoshiftConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update a practice run configuration to change one or more of the
    # following: add, change, or remove the blocking alarm; change the
    # outcome alarm; or add, change, or remove blocking dates or time
    # windows.
    rest_operation update_practice_run_configuration, "UpdatePracticeRunConfiguration", ::AWS::ARCZonalShift::UpdatePracticeRunConfigurationRequest, ::AWS::ARCZonalShift::UpdatePracticeRunConfigurationResponse, "PATCH", "/configuration/{resourceIdentifier}", path_shape: "UpdatePracticeRunConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes the practice run configuration for a resource. Before you can
    # delete a practice run configuration for a resource., you must disable
    # zonal autoshift for the resource. Practice runs must be configured for
    # zonal autoshift to be enabled.
    rest_operation delete_practice_run_configuration, "DeletePracticeRunConfiguration", ::AWS::ARCZonalShift::DeletePracticeRunConfigurationRequest, ::AWS::ARCZonalShift::DeletePracticeRunConfigurationResponse, "DELETE", "/configuration/{resourceIdentifier}", path_shape: "DeletePracticeRunConfigurationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # A practice run configuration for zonal autoshift is required when you
    # enable zonal autoshift. A practice run configuration includes
    # specifications for blocked dates and blocked time windows, and for
    # Amazon CloudWatch alarms that you create to use with practice runs.
    # The alarms that you specify are an *outcome alarm*, to monitor
    # application health during practice runs and, optionally, a *blocking
    # alarm*, to block practice runs from starting.
    #
    # When a resource has a practice run configuration, ARC starts zonal
    # shifts for the resource weekly, to shift traffic for practice runs.
    # Practice runs help you to ensure that shifting away traffic from an
    # Availability Zone during an autoshift is safe for your application.
    #
    # For more information, see [Considerations when you configure zonal
    # autoshift](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.considerations.html)
    # in the Amazon Application Recovery Controller Developer Guide.
    rest_operation create_practice_run_configuration, "CreatePracticeRunConfiguration", ::AWS::ARCZonalShift::CreatePracticeRunConfigurationRequest, ::AWS::ARCZonalShift::CreatePracticeRunConfigurationResponse, "POST", "/configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancel an in-progress practice run zonal shift in Amazon Application
    # Recovery Controller.
    rest_operation cancel_practice_run, "CancelPracticeRun", ::AWS::ARCZonalShift::CancelPracticeRunRequest, ::AWS::ARCZonalShift::CancelPracticeRunResponse, "DELETE", "/practiceruns/{zonalShiftId}", path_shape: "CancelPracticeRunRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Cancel a zonal shift in Amazon Application Recovery Controller. To
    # cancel the zonal shift, specify the zonal shift ID.
    #
    # A zonal shift can be one that you've started for a resource in your
    # Amazon Web Services account in an Amazon Web Services Region, or it
    # can be a zonal shift started by a practice run with zonal autoshift.
    rest_operation cancel_zonal_shift, "CancelZonalShift", ::AWS::ARCZonalShift::CancelZonalShiftRequest, ::AWS::ARCZonalShift::ZonalShift, "DELETE", "/zonalshifts/{zonalShiftId}", path_shape: "CancelZonalShiftRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update an active zonal shift in Amazon Application Recovery Controller
    # in your Amazon Web Services account. You can update a zonal shift to
    # set a new expiration, or edit or replace the comment for the zonal
    # shift.
    rest_operation update_zonal_shift, "UpdateZonalShift", ::AWS::ARCZonalShift::UpdateZonalShiftRequest, ::AWS::ARCZonalShift::ZonalShift, "PATCH", "/zonalshifts/{zonalShiftId}", path_shape: "UpdateZonalShiftRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all active and completed zonal shifts in Amazon Application
    # Recovery Controller in your Amazon Web Services account in this Amazon
    # Web Services Region. `ListZonalShifts` returns customer-initiated
    # zonal shifts, as well as practice run zonal shifts that ARC started on
    # your behalf for zonal autoshift.
    #
    # For more information about listing autoshifts, see
    # [">ListAutoshifts](https://docs.aws.amazon.com/arc-zonal-shift/latest/api/API_ListAutoshifts.html).
    rest_operation list_zonal_shifts, "ListZonalShifts", ::AWS::ARCZonalShift::ListZonalShiftsRequest, ::AWS::ARCZonalShift::ListZonalShiftsResponse, "GET", "/zonalshifts",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Start an on-demand practice run zonal shift in Amazon Application
    # Recovery Controller. With zonal autoshift enabled, you can start an
    # on-demand practice run to verify preparedness at any time. Amazon Web
    # Services also runs automated practice runs about weekly when you have
    # enabled zonal autoshift.
    #
    # For more information, see [Considerations when you configure zonal
    # autoshift](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-autoshift.considerations.html)
    # in the Amazon Application Recovery Controller Developer Guide.
    rest_operation start_practice_run, "StartPracticeRun", ::AWS::ARCZonalShift::StartPracticeRunRequest, ::AWS::ARCZonalShift::StartPracticeRunResponse, "POST", "/practiceruns",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # You start a zonal shift to temporarily move load balancer traffic away
    # from an Availability Zone in an Amazon Web Services Region, to help
    # your application recover immediately, for example, from a developer's
    # bad code deployment or from an Amazon Web Services infrastructure
    # failure in a single Availability Zone. You can start a zonal shift in
    # ARC only for managed resources in your Amazon Web Services account in
    # an Amazon Web Services Region. Resources are automatically registered
    # with ARC by Amazon Web Services services.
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
    #
    # When you start a zonal shift, traffic for the resource is no longer
    # routed to the Availability Zone. The zonal shift is created
    # immediately in ARC. However, it can take a short time, typically up to
    # a few minutes, for existing, in-progress connections in the
    # Availability Zone to complete.
    #
    # For more information, see [Zonal
    # shift](https://docs.aws.amazon.com/r53recovery/latest/dg/arc-zonal-shift.html)
    # in the Amazon Application Recovery Controller Developer Guide.
    rest_operation start_zonal_shift, "StartZonalShift", ::AWS::ARCZonalShift::StartZonalShiftRequest, ::AWS::ARCZonalShift::ZonalShift, "POST", "/zonalshifts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_autoshifts_pages(input : ListAutoshiftsRequest) : ::Iterator(ListAutoshiftsResponse)
      Paginators::ListAutoshifts.new(self, input)
    end

    define_kwargs_overload(:list_autoshifts_pages, ListAutoshiftsRequest, ::Iterator(ListAutoshiftsResponse))

    def list_autoshifts_each_item(input : ListAutoshiftsRequest) : ::Iterator(AutoshiftSummary)
      list_autoshifts_pages(input).flat_map do |page|
        page.items || ::Array(AutoshiftSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_autoshifts_each_item, ListAutoshiftsRequest, ::Iterator(AutoshiftSummary))

    def list_managed_resources_pages(input : ListManagedResourcesRequest) : ::Iterator(ListManagedResourcesResponse)
      Paginators::ListManagedResources.new(self, input)
    end

    define_kwargs_overload(:list_managed_resources_pages, ListManagedResourcesRequest, ::Iterator(ListManagedResourcesResponse))

    def list_managed_resources_each_item(input : ListManagedResourcesRequest) : ::Iterator(ManagedResourceSummary)
      list_managed_resources_pages(input).flat_map do |page|
        page.items || ::Array(ManagedResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_managed_resources_each_item, ListManagedResourcesRequest, ::Iterator(ManagedResourceSummary))

    def list_zonal_shifts_pages(input : ListZonalShiftsRequest) : ::Iterator(ListZonalShiftsResponse)
      Paginators::ListZonalShifts.new(self, input)
    end

    define_kwargs_overload(:list_zonal_shifts_pages, ListZonalShiftsRequest, ::Iterator(ListZonalShiftsResponse))

    def list_zonal_shifts_each_item(input : ListZonalShiftsRequest) : ::Iterator(ZonalShiftSummary)
      list_zonal_shifts_pages(input).flat_map do |page|
        page.items || ::Array(ZonalShiftSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_zonal_shifts_each_item, ListZonalShiftsRequest, ::Iterator(ZonalShiftSummary))
    OPERATIONS = {
      {name: :list_autoshifts, input: ListAutoshiftsRequest, output: ListAutoshiftsResponse, kind: :request},
      {name: :get_autoshift_observer_notification_status, input: GetAutoshiftObserverNotificationStatusRequest, output: GetAutoshiftObserverNotificationStatusResponse, kind: :request},
      {name: :update_autoshift_observer_notification_status, input: UpdateAutoshiftObserverNotificationStatusRequest, output: UpdateAutoshiftObserverNotificationStatusResponse, kind: :request},
      {name: :get_managed_resource, input: GetManagedResourceRequest, output: GetManagedResourceResponse, kind: :request},
      {name: :list_managed_resources, input: ListManagedResourcesRequest, output: ListManagedResourcesResponse, kind: :request},
      {name: :update_zonal_autoshift_configuration, input: UpdateZonalAutoshiftConfigurationRequest, output: UpdateZonalAutoshiftConfigurationResponse, kind: :request},
      {name: :update_practice_run_configuration, input: UpdatePracticeRunConfigurationRequest, output: UpdatePracticeRunConfigurationResponse, kind: :request},
      {name: :delete_practice_run_configuration, input: DeletePracticeRunConfigurationRequest, output: DeletePracticeRunConfigurationResponse, kind: :request},
      {name: :create_practice_run_configuration, input: CreatePracticeRunConfigurationRequest, output: CreatePracticeRunConfigurationResponse, kind: :request},
      {name: :cancel_practice_run, input: CancelPracticeRunRequest, output: CancelPracticeRunResponse, kind: :request},
      {name: :cancel_zonal_shift, input: CancelZonalShiftRequest, output: ZonalShift, kind: :request},
      {name: :update_zonal_shift, input: UpdateZonalShiftRequest, output: ZonalShift, kind: :request},
      {name: :list_zonal_shifts, input: ListZonalShiftsRequest, output: ListZonalShiftsResponse, kind: :request},
      {name: :start_practice_run, input: StartPracticeRunRequest, output: StartPracticeRunResponse, kind: :request},
      {name: :start_zonal_shift, input: StartZonalShiftRequest, output: ZonalShift, kind: :request},
    }
  end
end
