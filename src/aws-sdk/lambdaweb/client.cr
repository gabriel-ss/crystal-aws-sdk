require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LambdaWeb
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("lambda", config, sdk_id: "Lambda Web")
    end

    private RETRYABLE_ERRORS_DELETERESOURCEPOLICY       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETERESOURCEPOLICY      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETRESOURCEPOLICY          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETRESOURCEPOLICY         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWEBACCOUNTSETTINGS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWEBACCOUNTSETTINGS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTRESOURCEPOLICY          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTRESOURCEPOLICY         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWEBFUNCTION             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWEBFUNCTION            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWEBFUNCTION          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEWEBFUNCTION         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWEBFUNCTION          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEWEBFUNCTION         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWEBFUNCTIONS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWEBFUNCTIONS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWEBFUNCTIONENDPOINT     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWEBFUNCTIONENDPOINT    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEWEBFUNCTIONENDPOINT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEWEBFUNCTIONENDPOINT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWEBFUNCTIONENDPOINT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEWEBFUNCTIONENDPOINT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWEBFUNCTIONENDPOINT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEWEBFUNCTIONENDPOINT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWEBFUNCTIONENDPOINTS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWEBFUNCTIONENDPOINTS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEWEBFUNCTIONREVISION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEWEBFUNCTIONREVISION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETWEBFUNCTIONREVISION     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETWEBFUNCTIONREVISION    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEWEBFUNCTIONREVISION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEWEBFUNCTIONREVISION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTWEBFUNCTIONREVISIONS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTWEBFUNCTIONREVISIONS  = ::Set(::String){"ThrottlingException"}
    # Removes the resource-based policy from a web function.
    rest_operation delete_resource_policy, "DeleteResourcePolicy", ::AWS::LambdaWeb::DeleteResourcePolicyRequest, nil, "DELETE", "/2025-03-07/resource-policy/{resourceArn}", return_type: Nil, path_shape: "DeleteResourcePolicyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_DELETERESOURCEPOLICY}

    # Retrieves the resource-based policy attached to a web function.
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::LambdaWeb::GetResourcePolicyRequest, ::AWS::LambdaWeb::GetResourcePolicyResponse, "GET", "/2025-03-07/resource-policy/{resourceArn}", path_shape: "GetResourcePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETRESOURCEPOLICY}

    # Retrieves details about your AWS Lambda Web Functions account settings
    # for the current AWS Region, including the quotas that apply to web
    # functions and your current usage.
    rest_operation get_web_account_settings, "GetWebAccountSettings", ::AWS::LambdaWeb::GetWebAccountSettingsRequest, ::AWS::LambdaWeb::GetWebAccountSettingsResponse, "GET", "/2025-03-07/web-account-settings",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWEBACCOUNTSETTINGS, throttling_error_codes: THROTTLING_ERRORS_GETWEBACCOUNTSETTINGS}

    # Returns a list of tags applied to a web function.
    rest_operation list_tags, "ListTags", ::AWS::LambdaWeb::ListTagsRequest, ::AWS::LambdaWeb::ListTagsResponse, "GET", "/2025-03-07/tags/{resource}", path_shape: "ListTagsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGS, throttling_error_codes: THROTTLING_ERRORS_LISTTAGS}

    # Adds or updates a resource-based policy on a web function. A
    # resource-based policy grants permissions to other AWS accounts or
    # services to perform actions on the web function.
    rest_operation put_resource_policy, "PutResourcePolicy", ::AWS::LambdaWeb::PutResourcePolicyRequest, ::AWS::LambdaWeb::PutResourcePolicyResponse, "PUT", "/2025-03-07/resource-policy/{resourceArn}", path_shape: "PutResourcePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTRESOURCEPOLICY, throttling_error_codes: THROTTLING_ERRORS_PUTRESOURCEPOLICY}

    # Adds tags to a web function. If a tag key already exists, the existing
    # value is overwritten with the new value.
    rest_operation tag_resource, "TagResource", ::AWS::LambdaWeb::TagResourceRequest, nil, "POST", "/2025-03-07/tags/{resource}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes tags from a web function.
    rest_operation untag_resource, "UntagResource", ::AWS::LambdaWeb::UntagResourceRequest, nil, "DELETE", "/2025-03-07/tags/{resource}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Retrieves details about a web function, including its current state
    # and configuration.
    rest_operation get_web_function, "GetWebFunction", ::AWS::LambdaWeb::GetWebFunctionRequest, ::AWS::LambdaWeb::GetWebFunctionResponse, "GET", "/2025-03-07/web-functions/{functionName}", path_shape: "GetWebFunctionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWEBFUNCTION, throttling_error_codes: THROTTLING_ERRORS_GETWEBFUNCTION}

    # Deletes a web function and all of its associated revisions and
    # endpoints.
    #
    # To use this operation, you must have the `DeleteWebFunction`
    # permission on the web function. You don't need the
    # `DeleteWebFunctionRevision` or `DeleteWebFunctionEndpoint` permission.
    rest_operation delete_web_function, "DeleteWebFunction", ::AWS::LambdaWeb::DeleteWebFunctionRequest, nil, "DELETE", "/2025-03-07/web-functions/{functionName}", return_type: Nil, path_shape: "DeleteWebFunctionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWEBFUNCTION, throttling_error_codes: THROTTLING_ERRORS_DELETEWEBFUNCTION}

    # Creates a web function with an initial revision and endpoint. To
    # create a web function, you provide the function name, revision
    # configuration (code and service settings), and endpoint configuration.
    #
    # To use this operation, you must have the `CreateWebFunction`
    # permission on the web function. You don't need separate permissions
    # for the initial revision or endpoint.
    rest_operation create_web_function, "CreateWebFunction", ::AWS::LambdaWeb::CreateWebFunctionRequest, ::AWS::LambdaWeb::CreateWebFunctionResponse, "PUT", "/2025-03-07/web-functions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWEBFUNCTION, throttling_error_codes: THROTTLING_ERRORS_CREATEWEBFUNCTION}

    # Lists web functions in your account. Use pagination to ensure that the
    # operation returns quickly and successfully.
    rest_operation list_web_functions, "ListWebFunctions", ::AWS::LambdaWeb::ListWebFunctionsRequest, ::AWS::LambdaWeb::ListWebFunctionsResponse, "POST", "/2025-03-07/web-functions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWEBFUNCTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTWEBFUNCTIONS}

    # Retrieves details about a web function endpoint, including its current
    # state, configuration, and domain name.
    rest_operation get_web_function_endpoint, "GetWebFunctionEndpoint", ::AWS::LambdaWeb::GetWebFunctionEndpointRequest, ::AWS::LambdaWeb::GetWebFunctionEndpointResponse, "GET", "/2025-03-07/web-functions/{functionName}/endpoints/{endpointName}", path_shape: "GetWebFunctionEndpointRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETWEBFUNCTIONENDPOINT, throttling_error_codes: THROTTLING_ERRORS_GETWEBFUNCTIONENDPOINT}

    # Updates the configuration of a web function endpoint. You can modify
    # the authorization type, auto-deployment mode, revision weights,
    # scaling, and throttling settings.
    rest_operation update_web_function_endpoint, "UpdateWebFunctionEndpoint", ::AWS::LambdaWeb::UpdateWebFunctionEndpointRequest, ::AWS::LambdaWeb::UpdateWebFunctionEndpointResponse, "PATCH", "/2025-03-07/web-functions/{functionName}/endpoints/{endpointName}", path_shape: "UpdateWebFunctionEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEWEBFUNCTIONENDPOINT, throttling_error_codes: THROTTLING_ERRORS_UPDATEWEBFUNCTIONENDPOINT}

    # Deletes a web function endpoint.
    rest_operation delete_web_function_endpoint, "DeleteWebFunctionEndpoint", ::AWS::LambdaWeb::DeleteWebFunctionEndpointRequest, nil, "DELETE", "/2025-03-07/web-functions/{functionName}/endpoints/{endpointName}", return_type: Nil, path_shape: "DeleteWebFunctionEndpointRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWEBFUNCTIONENDPOINT, throttling_error_codes: THROTTLING_ERRORS_DELETEWEBFUNCTIONENDPOINT}

    # Creates an endpoint for a web function. An endpoint exposes the web
    # function over HTTPS and routes traffic to one or more revisions.
    #
    # To use this operation, you must have the `CreateWebFunctionEndpoint`
    # permission on the web function, not on the endpoint being created.
    rest_operation create_web_function_endpoint, "CreateWebFunctionEndpoint", ::AWS::LambdaWeb::CreateWebFunctionEndpointRequest, ::AWS::LambdaWeb::CreateWebFunctionEndpointResponse, "PUT", "/2025-03-07/web-functions/{functionName}/endpoints", path_shape: "CreateWebFunctionEndpointRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEWEBFUNCTIONENDPOINT, throttling_error_codes: THROTTLING_ERRORS_CREATEWEBFUNCTIONENDPOINT}

    # Lists endpoints for a web function. Use pagination to ensure that the
    # operation returns quickly and successfully.
    rest_operation list_web_function_endpoints, "ListWebFunctionEndpoints", ::AWS::LambdaWeb::ListWebFunctionEndpointsRequest, ::AWS::LambdaWeb::ListWebFunctionEndpointsResponse, "POST", "/2025-03-07/web-functions/{functionName}/list-endpoints", path_shape: "ListWebFunctionEndpointsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWEBFUNCTIONENDPOINTS, throttling_error_codes: THROTTLING_ERRORS_LISTWEBFUNCTIONENDPOINTS}

    # Creates an immutable revision for a web function. A revision
    # represents a specific version of the function code and configuration.
    #
    # To use this operation, you must have the `CreateWebFunctionRevision`
    # permission on the web function, not on the revision being created.
    rest_operation create_web_function_revision, "CreateWebFunctionRevision", ::AWS::LambdaWeb::CreateWebFunctionRevisionRequest, ::AWS::LambdaWeb::CreateWebFunctionRevisionResponse, "POST", "/2025-03-07/web-functions/{functionName}/revisions", path_shape: "CreateWebFunctionRevisionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEWEBFUNCTIONREVISION, throttling_error_codes: THROTTLING_ERRORS_CREATEWEBFUNCTIONREVISION}

    # Retrieves details about a web function revision, including its state
    # and configuration.
    rest_operation get_web_function_revision, "GetWebFunctionRevision", ::AWS::LambdaWeb::GetWebFunctionRevisionRequest, ::AWS::LambdaWeb::GetWebFunctionRevisionResponse, "GET", "/2025-03-07/web-functions/{functionName}/revisions/{revisionId}", path_shape: "GetWebFunctionRevisionRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETWEBFUNCTIONREVISION, throttling_error_codes: THROTTLING_ERRORS_GETWEBFUNCTIONREVISION}

    # Deletes a web function revision. You cannot delete a revision that is
    # currently serving traffic on an endpoint.
    rest_operation delete_web_function_revision, "DeleteWebFunctionRevision", ::AWS::LambdaWeb::DeleteWebFunctionRevisionRequest, nil, "DELETE", "/2025-03-07/web-functions/{functionName}/revisions/{revisionId}", return_type: Nil, path_shape: "DeleteWebFunctionRevisionRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEWEBFUNCTIONREVISION, throttling_error_codes: THROTTLING_ERRORS_DELETEWEBFUNCTIONREVISION}

    # Lists revisions for a web function. Use pagination to ensure that the
    # operation returns quickly and successfully.
    rest_operation list_web_function_revisions, "ListWebFunctionRevisions", ::AWS::LambdaWeb::ListWebFunctionRevisionsRequest, ::AWS::LambdaWeb::ListWebFunctionRevisionsResponse, "POST", "/2025-03-07/web-functions/{functionName}/list-revisions", path_shape: "ListWebFunctionRevisionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTWEBFUNCTIONREVISIONS, throttling_error_codes: THROTTLING_ERRORS_LISTWEBFUNCTIONREVISIONS}

    def list_web_functions_pages(input : ListWebFunctionsRequest) : ::Iterator(ListWebFunctionsResponse)
      Paginators::ListWebFunctions.new(self, input)
    end

    define_kwargs_overload(:list_web_functions_pages, ListWebFunctionsRequest, ::Iterator(ListWebFunctionsResponse))

    def list_web_functions_each_item(input : ListWebFunctionsRequest) : ::Iterator(FunctionSummary)
      list_web_functions_pages(input).flat_map do |page|
        page.functions || ::Array(FunctionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_web_functions_each_item, ListWebFunctionsRequest, ::Iterator(FunctionSummary))

    def list_web_function_endpoints_pages(input : ListWebFunctionEndpointsRequest) : ::Iterator(ListWebFunctionEndpointsResponse)
      Paginators::ListWebFunctionEndpoints.new(self, input)
    end

    define_kwargs_overload(:list_web_function_endpoints_pages, ListWebFunctionEndpointsRequest, ::Iterator(ListWebFunctionEndpointsResponse))

    def list_web_function_endpoints_each_item(input : ListWebFunctionEndpointsRequest) : ::Iterator(FunctionEndpointSummary)
      list_web_function_endpoints_pages(input).flat_map do |page|
        page.endpoints || ::Array(FunctionEndpointSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_web_function_endpoints_each_item, ListWebFunctionEndpointsRequest, ::Iterator(FunctionEndpointSummary))

    def list_web_function_revisions_pages(input : ListWebFunctionRevisionsRequest) : ::Iterator(ListWebFunctionRevisionsResponse)
      Paginators::ListWebFunctionRevisions.new(self, input)
    end

    define_kwargs_overload(:list_web_function_revisions_pages, ListWebFunctionRevisionsRequest, ::Iterator(ListWebFunctionRevisionsResponse))

    def list_web_function_revisions_each_item(input : ListWebFunctionRevisionsRequest) : ::Iterator(FunctionRevisionSummary)
      list_web_function_revisions_pages(input).flat_map do |page|
        page.revisions || ::Array(FunctionRevisionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_web_function_revisions_each_item, ListWebFunctionRevisionsRequest, ::Iterator(FunctionRevisionSummary))

    # Waits for the web function's state to be Active. This should be used
    # after new function creation.
    def wait_until_web_function_active(input : GetWebFunctionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetWebFunctionResponse
      AWS::Waiters.poll(
        waiter_name: "WebFunctionActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetWebFunctionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_web_function(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Pending" }))))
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
      end.as(GetWebFunctionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_web_function_active, GetWebFunctionRequest, GetWebFunctionResponse)

    # Waits for the web function to be deleted. This should be used after
    # function deletion.
    def wait_until_web_function_deleted(input : GetWebFunctionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "WebFunctionDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetWebFunctionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_web_function(input)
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Deleting" }))))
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

    define_kwargs_overload_for_waiter(:wait_until_web_function_deleted, GetWebFunctionRequest, ::Nil)

    # Waits for the web function endpoint's state to be Active. This should
    # be used after new endpoint creation.
    def wait_until_web_function_endpoint_active(input : GetWebFunctionEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetWebFunctionEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "WebFunctionEndpointActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetWebFunctionEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_web_function_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Deleting" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Pending" }))))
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
      end.as(GetWebFunctionEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_web_function_endpoint_active, GetWebFunctionEndpointRequest, GetWebFunctionEndpointResponse)

    # Waits for the web function endpoint to be deleted. This should be used
    # after endpoint deletion.
    def wait_until_web_function_endpoint_deleted(input : GetWebFunctionEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ::Nil
      AWS::Waiters.poll(
        waiter_name: "WebFunctionEndpointDeleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetWebFunctionEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_web_function_endpoint(input)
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
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Deleting" }))))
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

    define_kwargs_overload_for_waiter(:wait_until_web_function_endpoint_deleted, GetWebFunctionEndpointRequest, ::Nil)

    # Waits for the web function endpoint's update status to be Successful.
    # This should be used after endpoint updates.
    def wait_until_web_function_endpoint_updated(input : GetWebFunctionEndpointRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetWebFunctionEndpointResponse
      AWS::Waiters.poll(
        waiter_name: "WebFunctionEndpointUpdated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetWebFunctionEndpointResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_web_function_endpoint(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.update_status).try { |__v| __v.to_s == "Successful" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.update_status).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.update_status).try { |__v| __v.to_s == "InProgress" }))))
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
      end.as(GetWebFunctionEndpointResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_web_function_endpoint_updated, GetWebFunctionEndpointRequest, GetWebFunctionEndpointResponse)

    # Waits for the web function revision's state to be Active. This should
    # be used after new revision creation.
    def wait_until_web_function_revision_active(input : GetWebFunctionRevisionRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetWebFunctionRevisionResponse
      AWS::Waiters.poll(
        waiter_name: "WebFunctionRevisionActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 1.seconds,
        max_delay: 300.seconds,
      ) do
        __output : GetWebFunctionRevisionResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_web_function_revision(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Active" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Failed" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Pending" }))))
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
      end.as(GetWebFunctionRevisionResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_web_function_revision_active, GetWebFunctionRevisionRequest, GetWebFunctionRevisionResponse)
    OPERATIONS = {
      {name: :delete_resource_policy, input: DeleteResourcePolicyRequest, output: Nil, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_web_account_settings, input: GetWebAccountSettingsRequest, output: GetWebAccountSettingsResponse, kind: :request},
      {name: :list_tags, input: ListTagsRequest, output: ListTagsResponse, kind: :request},
      {name: :put_resource_policy, input: PutResourcePolicyRequest, output: PutResourcePolicyResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :get_web_function, input: GetWebFunctionRequest, output: GetWebFunctionResponse, kind: :request},
      {name: :delete_web_function, input: DeleteWebFunctionRequest, output: Nil, kind: :request},
      {name: :create_web_function, input: CreateWebFunctionRequest, output: CreateWebFunctionResponse, kind: :request},
      {name: :list_web_functions, input: ListWebFunctionsRequest, output: ListWebFunctionsResponse, kind: :request},
      {name: :get_web_function_endpoint, input: GetWebFunctionEndpointRequest, output: GetWebFunctionEndpointResponse, kind: :request},
      {name: :update_web_function_endpoint, input: UpdateWebFunctionEndpointRequest, output: UpdateWebFunctionEndpointResponse, kind: :request},
      {name: :delete_web_function_endpoint, input: DeleteWebFunctionEndpointRequest, output: Nil, kind: :request},
      {name: :create_web_function_endpoint, input: CreateWebFunctionEndpointRequest, output: CreateWebFunctionEndpointResponse, kind: :request},
      {name: :list_web_function_endpoints, input: ListWebFunctionEndpointsRequest, output: ListWebFunctionEndpointsResponse, kind: :request},
      {name: :create_web_function_revision, input: CreateWebFunctionRevisionRequest, output: CreateWebFunctionRevisionResponse, kind: :request},
      {name: :get_web_function_revision, input: GetWebFunctionRevisionRequest, output: GetWebFunctionRevisionResponse, kind: :request},
      {name: :delete_web_function_revision, input: DeleteWebFunctionRevisionRequest, output: Nil, kind: :request},
      {name: :list_web_function_revisions, input: ListWebFunctionRevisionsRequest, output: ListWebFunctionRevisionsResponse, kind: :request},
    }
  end
end
