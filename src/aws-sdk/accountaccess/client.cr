require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AccountAccess
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "account-access", sdk_id: "Account Access")
    end

    # Lists the tags associated with an account access manager resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AccountAccess::ListTagsForResourceRequest, ::AWS::AccountAccess::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds tags to an account access manager resource.
    rest_operation tag_resource, "TagResource", ::AWS::AccountAccess::TagResourceRequest, ::AWS::AccountAccess::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes tags from an account access manager resource.
    rest_operation untag_resource, "UntagResource", ::AWS::AccountAccess::UntagResourceRequest, ::AWS::AccountAccess::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an account access manager instance and its Amazon Web Services
    # account access application in the associated IAM Identity Center
    # instance. This operation is idempotent; calling it multiple times with
    # the same parameters returns the existing application.
    rest_operation create_application, "CreateApplication", ::AWS::AccountAccess::CreateApplicationRequest, ::AWS::AccountAccess::CreateApplicationResponse, "POST", "/applications",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, AlreadyCreatedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves details about an account access manager application,
    # including its status, identity source, and tags.
    rest_operation get_application, "GetApplication", ::AWS::AccountAccess::GetApplicationRequest, ::AWS::AccountAccess::GetApplicationResponse, "GET", "/applications/{applicationArn}", path_shape: "GetApplicationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an account access manager application. This operation is
    # idempotent; deleting an application that has already been deleted does
    # not return an error.
    rest_operation delete_application, "DeleteApplication", ::AWS::AccountAccess::DeleteApplicationRequest, ::AWS::AccountAccess::DeleteApplicationResponse, "DELETE", "/applications/{applicationArn}", path_shape: "DeleteApplicationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the account access manager applications in your account. Use
    # pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation list_applications, "ListApplications", ::AWS::AccountAccess::ListApplicationsRequest, ::AWS::AccountAccess::ListApplicationsResponse, "POST", "/applications-list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Creates an entitlement (assignment) in account access manager. An
    # entitlement (assignment) grants a principal (IAM Identity Center user
    # or group) permission to assume a specified IAM role in an Amazon Web
    # Services account. This operation is idempotent.
    rest_operation create_entitlement, "CreateEntitlement", ::AWS::AccountAccess::CreateEntitlementRequest, ::AWS::AccountAccess::CreateEntitlementResponse, "POST", "/entitlements",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Deletes an entitlement from an account access manager application.
    # This operation is idempotent; deleting an entitlement that has already
    # been deleted does not return an error.
    rest_operation delete_entitlement, "DeleteEntitlement", ::AWS::AccountAccess::DeleteEntitlementRequest, ::AWS::AccountAccess::DeleteEntitlementResponse, "DELETE", "/entitlements/{entitlementId}", path_shape: "DeleteEntitlementRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves details about a specific entitlement for an account access
    # manager application, including the principal, IAM role, and target
    # account.
    rest_operation get_entitlement, "GetEntitlement", ::AWS::AccountAccess::GetEntitlementRequest, ::AWS::AccountAccess::GetEntitlementResponse, "GET", "/entitlements/{entitlementId}", path_shape: "GetEntitlementRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the entitlements for a specified account access manager
    # application. You can filter results by principal, IAM role, or
    # account. Use pagination to ensure that the operation returns quickly
    # and successfully.
    rest_operation list_entitlements, "ListEntitlements", ::AWS::AccountAccess::ListEntitlementsRequest, ::AWS::AccountAccess::ListEntitlementsResponse, "POST", "/entitlements-list",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(ListApplicationsResponse)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(ListApplicationsResponse))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(ApplicationSummary)
      list_applications_pages(input).flat_map do |page|
        page.applications || ::Array(ApplicationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(ApplicationSummary))

    def list_entitlements_pages(input : ListEntitlementsRequest) : ::Iterator(ListEntitlementsResponse)
      Paginators::ListEntitlements.new(self, input)
    end

    define_kwargs_overload(:list_entitlements_pages, ListEntitlementsRequest, ::Iterator(ListEntitlementsResponse))

    def list_entitlements_each_item(input : ListEntitlementsRequest) : ::Iterator(EntitlementsListMember)
      list_entitlements_pages(input).flat_map do |page|
        page.entitlements || ::Array(EntitlementsListMember?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_entitlements_each_item, ListEntitlementsRequest, ::Iterator(EntitlementsListMember))

    def wait_until_application_active(input : GetApplicationRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetApplicationResponse
      AWS::Waiters.poll(
        waiter_name: "ApplicationActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 5.seconds,
        max_delay: 120.seconds,
      ) do
        __output : GetApplicationResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_application(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.status).try { |__v| __v.to_s == "DELETE_FAILED" }))))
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
      end.as(GetApplicationResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_application_active, GetApplicationRequest, GetApplicationResponse)
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_application, input: CreateApplicationRequest, output: CreateApplicationResponse, kind: :request},
      {name: :get_application, input: GetApplicationRequest, output: GetApplicationResponse, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: DeleteApplicationResponse, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: ListApplicationsResponse, kind: :request},
      {name: :create_entitlement, input: CreateEntitlementRequest, output: CreateEntitlementResponse, kind: :request},
      {name: :delete_entitlement, input: DeleteEntitlementRequest, output: DeleteEntitlementResponse, kind: :request},
      {name: :get_entitlement, input: GetEntitlementRequest, output: GetEntitlementResponse, kind: :request},
      {name: :list_entitlements, input: ListEntitlementsRequest, output: ListEntitlementsResponse, kind: :request},
    }
  end
end
