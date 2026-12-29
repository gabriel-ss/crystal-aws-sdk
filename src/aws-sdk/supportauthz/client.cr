require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SupportAuthZ
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "supportauthz", sdk_id: "SupportAuthZ")
    end

    private RETRYABLE_ERRORS_CREATESUPPORTPERMIT         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESUPPORTPERMIT        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESUPPORTPERMIT         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESUPPORTPERMIT        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACTION                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACTION                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSUPPORTPERMIT            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSUPPORTPERMIT           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACTIONS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACTIONS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUPPORTPERMITREQUESTS   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSUPPORTPERMITREQUESTS  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSUPPORTPERMITS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSUPPORTPERMITS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTSUPPORTPERMITREQUEST  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REJECTSUPPORTPERMITREQUEST = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE              = ::Set(::String){"ThrottlingException"}
    # Creates a support permit that authorizes an AWS support operator to
    # perform specified actions on specified resources. The permit is
    # cryptographically signed using a customer-managed AWS KMS key
    # (ECC_NIST_P384, SIGN_VERIFY) to ensure non-repudiation.
    rest_operation create_support_permit, "CreateSupportPermit", ::AWS::SupportAuthZ::CreateSupportPermitRequest, ::AWS::SupportAuthZ::CreateSupportPermitResponse, "POST", "/support-permits",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESUPPORTPERMIT, throttling_error_codes: THROTTLING_ERRORS_CREATESUPPORTPERMIT},
      idempotency_token: true

    # Deletes a support permit, revoking the authorization previously
    # granted to the AWS support operator.
    rest_operation delete_support_permit, "DeleteSupportPermit", ::AWS::SupportAuthZ::DeleteSupportPermitRequest, ::AWS::SupportAuthZ::DeleteSupportPermitResponse, "DELETE", "/support-permits/{supportPermitIdentifier}", path_shape: "DeleteSupportPermitInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESUPPORTPERMIT, throttling_error_codes: THROTTLING_ERRORS_DELETESUPPORTPERMIT}

    # Retrieves the description of a specific support action.
    rest_operation get_action, "GetAction", ::AWS::SupportAuthZ::GetActionRequest, ::AWS::SupportAuthZ::GetActionResponse, "GET", "/actions/{action}", path_shape: "GetActionInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACTION, throttling_error_codes: THROTTLING_ERRORS_GETACTION}

    # Retrieves the details of a support permit by its ARN or name.
    rest_operation get_support_permit, "GetSupportPermit", ::AWS::SupportAuthZ::GetSupportPermitRequest, ::AWS::SupportAuthZ::GetSupportPermitResponse, "GET", "/support-permits/{supportPermitIdentifier}", path_shape: "GetSupportPermitInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSUPPORTPERMIT, throttling_error_codes: THROTTLING_ERRORS_GETSUPPORTPERMIT}

    # Lists available support actions for a specified AWS service. Use
    # pagination to ensure that the operation returns quickly and
    # successfully.
    rest_operation list_actions, "ListActions", ::AWS::SupportAuthZ::ListActionsRequest, ::AWS::SupportAuthZ::ListActionsResponse, "GET", "/actions",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACTIONS, throttling_error_codes: THROTTLING_ERRORS_LISTACTIONS}

    # Lists permit requests from AWS support operators. Use pagination to
    # ensure that the operation returns quickly and successfully.
    rest_operation list_support_permit_requests, "ListSupportPermitRequests", ::AWS::SupportAuthZ::ListSupportPermitRequestsRequest, ::AWS::SupportAuthZ::ListSupportPermitRequestsResponse, "GET", "/support-permit-requests",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSUPPORTPERMITREQUESTS, throttling_error_codes: THROTTLING_ERRORS_LISTSUPPORTPERMITREQUESTS}

    # Lists all support permits in the caller's account. Use pagination to
    # ensure that the operation returns quickly and successfully.
    rest_operation list_support_permits, "ListSupportPermits", ::AWS::SupportAuthZ::ListSupportPermitsRequest, ::AWS::SupportAuthZ::ListSupportPermitsResponse, "GET", "/support-permits",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSUPPORTPERMITS, throttling_error_codes: THROTTLING_ERRORS_LISTSUPPORTPERMITS}

    # Lists the tags associated with a support permit resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SupportAuthZ::ListTagsForResourceRequest, ::AWS::SupportAuthZ::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Rejects a permit request from an AWS support operator. The operator
    # cannot proceed with the requested action.
    rest_operation reject_support_permit_request, "RejectSupportPermitRequest", ::AWS::SupportAuthZ::RejectSupportPermitRequestRequest, ::AWS::SupportAuthZ::RejectSupportPermitRequestResponse, "PUT", "/support-permit-requests/{requestArn}/reject", path_shape: "RejectSupportPermitRequestInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REJECTSUPPORTPERMITREQUEST, throttling_error_codes: THROTTLING_ERRORS_REJECTSUPPORTPERMITREQUEST}

    # Adds or overwrites one or more tags for a support permit resource.
    rest_operation tag_resource, "TagResource", ::AWS::SupportAuthZ::TagResourceRequest, ::AWS::SupportAuthZ::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes one or more tags from a support permit resource.
    rest_operation untag_resource, "UntagResource", ::AWS::SupportAuthZ::UntagResourceRequest, ::AWS::SupportAuthZ::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    def list_actions_pages(input : ListActionsRequest) : ::Iterator(ListActionsResponse)
      Paginators::ListActions.new(self, input)
    end

    define_kwargs_overload(:list_actions_pages, ListActionsRequest, ::Iterator(ListActionsResponse))

    def list_actions_each_item(input : ListActionsRequest) : ::Iterator(ActionSummary)
      list_actions_pages(input).flat_map do |page|
        page.action_summaries || ::Array(ActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_actions_each_item, ListActionsRequest, ::Iterator(ActionSummary))

    def list_support_permit_requests_pages(input : ListSupportPermitRequestsRequest) : ::Iterator(ListSupportPermitRequestsResponse)
      Paginators::ListSupportPermitRequests.new(self, input)
    end

    define_kwargs_overload(:list_support_permit_requests_pages, ListSupportPermitRequestsRequest, ::Iterator(ListSupportPermitRequestsResponse))

    def list_support_permit_requests_each_item(input : ListSupportPermitRequestsRequest) : ::Iterator(SupportPermitRequest)
      list_support_permit_requests_pages(input).flat_map do |page|
        page.support_permit_requests || ::Array(SupportPermitRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_support_permit_requests_each_item, ListSupportPermitRequestsRequest, ::Iterator(SupportPermitRequest))

    def list_support_permits_pages(input : ListSupportPermitsRequest) : ::Iterator(ListSupportPermitsResponse)
      Paginators::ListSupportPermits.new(self, input)
    end

    define_kwargs_overload(:list_support_permits_pages, ListSupportPermitsRequest, ::Iterator(ListSupportPermitsResponse))

    def list_support_permits_each_item(input : ListSupportPermitsRequest) : ::Iterator(SupportPermitSummary)
      list_support_permits_pages(input).flat_map do |page|
        page.support_permits || ::Array(SupportPermitSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_support_permits_each_item, ListSupportPermitsRequest, ::Iterator(SupportPermitSummary))
    OPERATIONS = {
      {name: :create_support_permit, input: CreateSupportPermitRequest, output: CreateSupportPermitResponse, kind: :request},
      {name: :delete_support_permit, input: DeleteSupportPermitRequest, output: DeleteSupportPermitResponse, kind: :request},
      {name: :get_action, input: GetActionRequest, output: GetActionResponse, kind: :request},
      {name: :get_support_permit, input: GetSupportPermitRequest, output: GetSupportPermitResponse, kind: :request},
      {name: :list_actions, input: ListActionsRequest, output: ListActionsResponse, kind: :request},
      {name: :list_support_permit_requests, input: ListSupportPermitRequestsRequest, output: ListSupportPermitRequestsResponse, kind: :request},
      {name: :list_support_permits, input: ListSupportPermitsRequest, output: ListSupportPermitsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :reject_support_permit_request, input: RejectSupportPermitRequestRequest, output: RejectSupportPermitRequestResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
    }
  end
end
