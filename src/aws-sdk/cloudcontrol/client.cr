require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CloudControl
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("CloudApiService", "cloudcontrolapi", "1.0", config, sdk_id: "CloudControl")
    end

    # Cancels the specified resource operation request. For more
    # information, see [Canceling resource operation
    # requests](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-manage-requests.html#resource-operations-manage-requests-cancel)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    #
    # Only resource operations requests with a status of `PENDING` or
    # `IN_PROGRESS` can be canceled.
    json_operation cancel_resource_request, "CancelResourceRequest", ::AWS::CloudControl::CancelResourceRequestRequest, ::AWS::CloudControl::CancelResourceRequestResponse,
      errors: [ConcurrentModificationException, RequestTokenNotFoundException],
      traits: {response_contains_sensitive: true}

    # Creates the specified resource. For more information, see [Creating a
    # resource](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-create.html)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    #
    # After you have initiated a resource creation request, you can monitor
    # the progress of your request by calling
    # [GetResourceRequestStatus](https://docs.aws.amazon.com/cloudcontrolapi/latest/APIReference/API_GetResourceRequestStatus.html)
    # using the `RequestToken` of the `ProgressEvent` type returned by
    # `CreateResource`.
    json_operation create_resource, "CreateResource", ::AWS::CloudControl::CreateResourceRequest, ::AWS::CloudControl::CreateResourceResponse,
      errors: [AlreadyExistsException, ClientTokenConflictException, ConcurrentOperationException, GeneralServiceException, HandlerFailureException, HandlerInternalFailureException, InvalidCredentialsException, InvalidRequestException, NetworkFailureException, NotStabilizedException, NotUpdatableException, PrivateTypeException, ResourceConflictException, ResourceNotFoundException, ServiceInternalErrorException, ServiceLimitExceededException, ThrottlingException, TypeNotFoundException, UnsupportedActionException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes the specified resource. For details, see [Deleting a
    # resource](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-delete.html)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    #
    # After you have initiated a resource deletion request, you can monitor
    # the progress of your request by calling
    # [GetResourceRequestStatus](https://docs.aws.amazon.com/cloudcontrolapi/latest/APIReference/API_GetResourceRequestStatus.html)
    # using the `RequestToken` of the `ProgressEvent` returned by
    # `DeleteResource`.
    json_operation delete_resource, "DeleteResource", ::AWS::CloudControl::DeleteResourceRequest, ::AWS::CloudControl::DeleteResourceResponse,
      errors: [AlreadyExistsException, ClientTokenConflictException, ConcurrentOperationException, GeneralServiceException, HandlerFailureException, HandlerInternalFailureException, InvalidCredentialsException, InvalidRequestException, NetworkFailureException, NotStabilizedException, NotUpdatableException, PrivateTypeException, ResourceConflictException, ResourceNotFoundException, ServiceInternalErrorException, ServiceLimitExceededException, ThrottlingException, TypeNotFoundException, UnsupportedActionException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Returns information about the current state of the specified resource.
    # For details, see [Reading a resource's current
    # state](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-read.html).
    #
    # You can use this action to return information about an existing
    # resource in your account and Amazon Web Services Region, whether those
    # resources were provisioned using Cloud Control API.
    json_operation get_resource, "GetResource", ::AWS::CloudControl::GetResourceRequest, ::AWS::CloudControl::GetResourceResponse,
      errors: [AlreadyExistsException, GeneralServiceException, HandlerFailureException, HandlerInternalFailureException, InvalidCredentialsException, InvalidRequestException, NetworkFailureException, NotStabilizedException, NotUpdatableException, PrivateTypeException, ResourceConflictException, ResourceNotFoundException, ServiceInternalErrorException, ServiceLimitExceededException, ThrottlingException, TypeNotFoundException, UnsupportedActionException],
      traits: {response_contains_sensitive: true}

    # Returns the current status of a resource operation request. For more
    # information, see [Tracking the progress of resource operation
    # requests](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-manage-requests.html#resource-operations-manage-requests-track)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    json_operation get_resource_request_status, "GetResourceRequestStatus", ::AWS::CloudControl::GetResourceRequestStatusRequest, ::AWS::CloudControl::GetResourceRequestStatusResponse,
      errors: [RequestTokenNotFoundException],
      traits: {response_contains_sensitive: true}

    # Returns existing resource operation requests. This includes requests
    # of all status types. For more information, see [Listing active
    # resource operation
    # requests](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-manage-requests.html#resource-operations-manage-requests-list)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    #
    # **Note:**
    #
    # Resource operation requests expire after 7 days.
    json_operation list_resource_requests, "ListResourceRequests", ::AWS::CloudControl::ListResourceRequestsRequest, ::AWS::CloudControl::ListResourceRequestsResponse,
      traits: {response_contains_sensitive: true}

    # Returns information about the specified resources. For more
    # information, see [Discovering
    # resources](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-list.html)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    #
    # You can use this action to return information about existing resources
    # in your account and Amazon Web Services Region, whether those
    # resources were provisioned using Cloud Control API.
    json_operation list_resources, "ListResources", ::AWS::CloudControl::ListResourcesRequest, ::AWS::CloudControl::ListResourcesResponse,
      errors: [AlreadyExistsException, GeneralServiceException, HandlerFailureException, HandlerInternalFailureException, InvalidCredentialsException, InvalidRequestException, NetworkFailureException, NotStabilizedException, NotUpdatableException, PrivateTypeException, ResourceConflictException, ResourceNotFoundException, ServiceInternalErrorException, ServiceLimitExceededException, ThrottlingException, TypeNotFoundException, UnsupportedActionException],
      traits: {response_contains_sensitive: true}

    # Updates the specified property values in the resource.
    #
    # You specify your resource property updates as a list of patch
    # operations contained in a JSON patch document that adheres to the [RFC
    # 6902 - JavaScript Object Notation (JSON)
    # Patch](https://datatracker.ietf.org/doc/html/rfc6902) standard.
    #
    # For details on how Cloud Control API performs resource update
    # operations, see [Updating a
    # resource](https://docs.aws.amazon.com/cloudcontrolapi/latest/userguide/resource-operations-update.html)
    # in the *Amazon Web Services Cloud Control API User Guide*.
    #
    # After you have initiated a resource update request, you can monitor
    # the progress of your request by calling
    # [GetResourceRequestStatus](https://docs.aws.amazon.com/cloudcontrolapi/latest/APIReference/API_GetResourceRequestStatus.html)
    # using the `RequestToken` of the `ProgressEvent` returned by
    # `UpdateResource`.
    #
    # For more information about the properties of a specific resource,
    # refer to the related topic for the resource in the [Resource and
    # property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the *CloudFormation Users Guide*.
    json_operation update_resource, "UpdateResource", ::AWS::CloudControl::UpdateResourceRequest, ::AWS::CloudControl::UpdateResourceResponse,
      errors: [AlreadyExistsException, ClientTokenConflictException, ConcurrentOperationException, GeneralServiceException, HandlerFailureException, HandlerInternalFailureException, InvalidCredentialsException, InvalidRequestException, NetworkFailureException, NotStabilizedException, NotUpdatableException, PrivateTypeException, ResourceConflictException, ResourceNotFoundException, ServiceInternalErrorException, ServiceLimitExceededException, ThrottlingException, TypeNotFoundException, UnsupportedActionException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    def list_resource_requests_pages(input : ListResourceRequestsRequest) : ::Iterator(ListResourceRequestsResponse)
      Paginators::ListResourceRequests.new(self, input)
    end

    define_kwargs_overload(:list_resource_requests_pages, ListResourceRequestsRequest, ::Iterator(ListResourceRequestsResponse))

    def list_resource_requests_each_item(input : ListResourceRequestsRequest) : ::Iterator(ProgressEvent)
      list_resource_requests_pages(input).flat_map do |page|
        page.resource_request_status_summaries || ::Array(ProgressEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_requests_each_item, ListResourceRequestsRequest, ::Iterator(ProgressEvent))

    def list_resources_pages(input : ListResourcesRequest) : ::Iterator(ListResourcesResponse)
      Paginators::ListResources.new(self, input)
    end

    define_kwargs_overload(:list_resources_pages, ListResourcesRequest, ::Iterator(ListResourcesResponse))

    def list_resources_each_item(input : ListResourcesRequest) : ::Iterator(ResourceDescription)
      list_resources_pages(input).flat_map do |page|
        page.resource_descriptions || ::Array(ResourceDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resources_each_item, ListResourcesRequest, ::Iterator(ResourceDescription))

    # Wait until resource operation request is successful
    def wait_until_resource_request_success(input : GetResourceRequestStatusRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetResourceRequestStatusResponse
      AWS::Waiters.poll(
        waiter_name: "ResourceRequestSuccess",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetResourceRequestStatusResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_resource_request_status(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.progress_event).try(&.operation_status).try { |__v| __v.to_s == "SUCCESS" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.progress_event).try(&.operation_status).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.progress_event).try(&.operation_status).try { |__v| __v.to_s == "CANCEL_COMPLETE" }))))
          __matched_state = "failure"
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
      end.as(GetResourceRequestStatusResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_resource_request_success, GetResourceRequestStatusRequest, GetResourceRequestStatusResponse)
    OPERATIONS = {
      {name: :cancel_resource_request, input: CancelResourceRequestRequest, output: CancelResourceRequestResponse, kind: :request},
      {name: :create_resource, input: CreateResourceRequest, output: CreateResourceResponse, kind: :request},
      {name: :delete_resource, input: DeleteResourceRequest, output: DeleteResourceResponse, kind: :request},
      {name: :get_resource, input: GetResourceRequest, output: GetResourceResponse, kind: :request},
      {name: :get_resource_request_status, input: GetResourceRequestStatusRequest, output: GetResourceRequestStatusResponse, kind: :request},
      {name: :list_resource_requests, input: ListResourceRequestsRequest, output: ListResourceRequestsResponse, kind: :request},
      {name: :list_resources, input: ListResourcesRequest, output: ListResourcesResponse, kind: :request},
      {name: :update_resource, input: UpdateResourceRequest, output: UpdateResourceResponse, kind: :request},
    }
  end
end
