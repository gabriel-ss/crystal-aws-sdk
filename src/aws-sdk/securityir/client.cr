require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SecurityIR
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "security-ir", sdk_id: "Security IR")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE           = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                   = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                 = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECASE                    = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECASE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCASE                       = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCASE                      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECASE                    = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECASE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCASES                     = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCASES                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CLOSECASE                     = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_CLOSECASE                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECASECOMMENT             = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECASECOMMENT            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCASEATTACHMENTDOWNLOADURL  = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCASEATTACHMENTDOWNLOADURL = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCASEATTACHMENTUPLOADURL    = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCASEATTACHMENTUPLOADURL   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCASEEDITS                 = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCASEEDITS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCOMMENTS                  = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCOMMENTS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTINVESTIGATIONS            = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTINVESTIGATIONS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDFEEDBACK                  = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDFEEDBACK                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECASECOMMENT             = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECASECOMMENT            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECASESTATUS              = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATECASESTATUS             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERESOLVERTYPE            = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATERESOLVERTYPE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEMEMBERSHIP              = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEMEMBERSHIP             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETMEMBERSHIP                 = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETMEMBERSHIP                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEMEMBERSHIP              = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEMEMBERSHIP             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTMEMBERSHIPS               = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTMEMBERSHIPS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETMEMBERACCOUNTDETAILS  = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_BATCHGETMEMBERACCOUNTDETAILS = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELMEMBERSHIP              = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELMEMBERSHIP             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFINDINGMETRICS             = ::Set(::String){"InternalServerException", "InvalidTokenException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFINDINGMETRICS            = ::Set(::String){"ThrottlingException"}
    # Returns currently configured tags on a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SecurityIR::ListTagsForResourceRequest, ::AWS::SecurityIR::ListTagsForResourceResponse, "GET", "/v1/tags/{resourceArn}", path_shape: "ListTagsForResourceInput",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException, ConflictException, InternalServerException, InvalidTokenException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds a tag(s) to a designated resource.
    rest_operation tag_resource, "TagResource", ::AWS::SecurityIR::TagResourceRequest, ::AWS::SecurityIR::TagResourceResponse, "POST", "/v1/tags/{resourceArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException, ConflictException, InternalServerException, InvalidTokenException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes a tag(s) from a designate resource.
    rest_operation untag_resource, "UntagResource", ::AWS::SecurityIR::UntagResourceRequest, ::AWS::SecurityIR::UntagResourceResponse, "DELETE", "/v1/tags/{resourceArn}", path_shape: "UntagResourceInput",
      errors: [AccessDeniedException, ResourceNotFoundException, ValidationException, ConflictException, InternalServerException, InvalidTokenException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a new case.
    rest_operation create_case, "CreateCase", ::AWS::SecurityIR::CreateCaseRequest, ::AWS::SecurityIR::CreateCaseResponse, "POST", "/v1/create-case",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECASE, throttling_error_codes: THROTTLING_ERRORS_CREATECASE},
      idempotency_token: true

    # Returns the attributes of a case.
    rest_operation get_case, "GetCase", ::AWS::SecurityIR::GetCaseRequest, ::AWS::SecurityIR::GetCaseResponse, "GET", "/v1/cases/{caseId}/get-case", path_shape: "GetCaseRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCASE, throttling_error_codes: THROTTLING_ERRORS_GETCASE}

    # Updates an existing case.
    rest_operation update_case, "UpdateCase", ::AWS::SecurityIR::UpdateCaseRequest, ::AWS::SecurityIR::UpdateCaseResponse, "POST", "/v1/cases/{caseId}/update-case", path_shape: "UpdateCaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECASE, throttling_error_codes: THROTTLING_ERRORS_UPDATECASE}

    # Lists all cases the requester has access to.
    rest_operation list_cases, "ListCases", ::AWS::SecurityIR::ListCasesRequest, ::AWS::SecurityIR::ListCasesResponse, "POST", "/v1/list-cases",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCASES, throttling_error_codes: THROTTLING_ERRORS_LISTCASES}

    # Closes an existing case.
    rest_operation close_case, "CloseCase", ::AWS::SecurityIR::CloseCaseRequest, ::AWS::SecurityIR::CloseCaseResponse, "POST", "/v1/cases/{caseId}/close-case", path_shape: "CloseCaseRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CLOSECASE, throttling_error_codes: THROTTLING_ERRORS_CLOSECASE}

    # Adds a comment to an existing case.
    rest_operation create_case_comment, "CreateCaseComment", ::AWS::SecurityIR::CreateCaseCommentRequest, ::AWS::SecurityIR::CreateCaseCommentResponse, "POST", "/v1/cases/{caseId}/create-comment", path_shape: "CreateCaseCommentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECASECOMMENT, throttling_error_codes: THROTTLING_ERRORS_CREATECASECOMMENT},
      idempotency_token: true

    # Returns a Pre-Signed URL for uploading attachments into a case.
    rest_operation get_case_attachment_download_url, "GetCaseAttachmentDownloadUrl", ::AWS::SecurityIR::GetCaseAttachmentDownloadUrlRequest, ::AWS::SecurityIR::GetCaseAttachmentDownloadUrlResponse, "GET", "/v1/cases/{caseId}/get-presigned-url/{attachmentId}", path_shape: "GetCaseAttachmentDownloadUrlRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCASEATTACHMENTDOWNLOADURL, throttling_error_codes: THROTTLING_ERRORS_GETCASEATTACHMENTDOWNLOADURL}

    # Uploads an attachment to a case.
    rest_operation get_case_attachment_upload_url, "GetCaseAttachmentUploadUrl", ::AWS::SecurityIR::GetCaseAttachmentUploadUrlRequest, ::AWS::SecurityIR::GetCaseAttachmentUploadUrlResponse, "POST", "/v1/cases/{caseId}/get-presigned-url", path_shape: "GetCaseAttachmentUploadUrlRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCASEATTACHMENTUPLOADURL, throttling_error_codes: THROTTLING_ERRORS_GETCASEATTACHMENTUPLOADURL},
      idempotency_token: true

    # Views the case history for edits made to a designated case.
    rest_operation list_case_edits, "ListCaseEdits", ::AWS::SecurityIR::ListCaseEditsRequest, ::AWS::SecurityIR::ListCaseEditsResponse, "POST", "/v1/cases/{caseId}/list-case-edits", path_shape: "ListCaseEditsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCASEEDITS, throttling_error_codes: THROTTLING_ERRORS_LISTCASEEDITS}

    # Returns comments for a designated case.
    rest_operation list_comments, "ListComments", ::AWS::SecurityIR::ListCommentsRequest, ::AWS::SecurityIR::ListCommentsResponse, "POST", "/v1/cases/{caseId}/list-comments", path_shape: "ListCommentsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTCOMMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTCOMMENTS}

    # Lists all investigations associated with cases that the requester has
    # access to. Investigations are performed by agents to analyze and
    # respond to security incidents.
    rest_operation list_investigations, "ListInvestigations", ::AWS::SecurityIR::ListInvestigationsRequest, ::AWS::SecurityIR::ListInvestigationsResponse, "GET", "/v1/cases/{caseId}/list-investigations", path_shape: "ListInvestigationsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTINVESTIGATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTINVESTIGATIONS}

    # Submits feedback about an investigation action or result. This
    # operation allows users to provide usefulness ratings and comments to
    # help improve the quality of investigation recommendations and actions.
    rest_operation send_feedback, "SendFeedback", ::AWS::SecurityIR::SendFeedbackRequest, ::AWS::SecurityIR::SendFeedbackResponse, "POST", "/v1/cases/{caseId}/feedback/{resultId}/send-feedback", path_shape: "SendFeedbackRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDFEEDBACK, throttling_error_codes: THROTTLING_ERRORS_SENDFEEDBACK}

    # Updates an existing case comment.
    rest_operation update_case_comment, "UpdateCaseComment", ::AWS::SecurityIR::UpdateCaseCommentRequest, ::AWS::SecurityIR::UpdateCaseCommentResponse, "PUT", "/v1/cases/{caseId}/update-case-comment/{commentId}", path_shape: "UpdateCaseCommentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATECASECOMMENT, throttling_error_codes: THROTTLING_ERRORS_UPDATECASECOMMENT}

    # Updates the state transitions for a designated cases.
    #
    # **Self-managed**: the following states are available for self-managed
    # cases.
    #
    # - Submitted → Detection and Analysis
    # - Submitted → Post-incident Activities
    # - Submitted → Containment, Eradication, and Recovery
    # - Detection and Analysis → Containment, Eradication, and Recovery
    # - Detection and Analysis → Post-incident Activities
    # - Containment, Eradication, and Recovery → Detection and Analysis
    # - Containment, Eradication, and Recovery → Post-incident Activities
    # - Post-incident Activities → Containment, Eradication, and Recovery
    # - Post-incident Activities → Detection and Analysis
    # - Any → Closed
    #
    # **AWS supported**: You must use the `CloseCase` API to close.
    rest_operation update_case_status, "UpdateCaseStatus", ::AWS::SecurityIR::UpdateCaseStatusRequest, ::AWS::SecurityIR::UpdateCaseStatusResponse, "POST", "/v1/cases/{caseId}/update-case-status", path_shape: "UpdateCaseStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECASESTATUS, throttling_error_codes: THROTTLING_ERRORS_UPDATECASESTATUS}

    # Updates the resolver type for a case.
    #
    # **Important:**
    #
    # This operation only supports changing a case from Self-managed to
    # AWS-supported resolution. Once a case is changed to AWS-supported, it
    # cannot be changed back to Self-managed.
    rest_operation update_resolver_type, "UpdateResolverType", ::AWS::SecurityIR::UpdateResolverTypeRequest, ::AWS::SecurityIR::UpdateResolverTypeResponse, "POST", "/v1/cases/{caseId}/update-resolver-type", path_shape: "UpdateResolverTypeRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATERESOLVERTYPE, throttling_error_codes: THROTTLING_ERRORS_UPDATERESOLVERTYPE}

    # Creates a new membership.
    rest_operation create_membership, "CreateMembership", ::AWS::SecurityIR::CreateMembershipRequest, ::AWS::SecurityIR::CreateMembershipResponse, "POST", "/v1/membership",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEMEMBERSHIP, throttling_error_codes: THROTTLING_ERRORS_CREATEMEMBERSHIP},
      idempotency_token: true

    # Returns the attributes of a membership.
    rest_operation get_membership, "GetMembership", ::AWS::SecurityIR::GetMembershipRequest, ::AWS::SecurityIR::GetMembershipResponse, "GET", "/v1/membership/{membershipId}", path_shape: "GetMembershipRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETMEMBERSHIP, throttling_error_codes: THROTTLING_ERRORS_GETMEMBERSHIP}

    # Updates membership configuration.
    rest_operation update_membership, "UpdateMembership", ::AWS::SecurityIR::UpdateMembershipRequest, ::AWS::SecurityIR::UpdateMembershipResponse, "PUT", "/v1/membership/{membershipId}/update-membership", path_shape: "UpdateMembershipRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEMEMBERSHIP, throttling_error_codes: THROTTLING_ERRORS_UPDATEMEMBERSHIP}

    # Returns the memberships that the calling principal can access.
    rest_operation list_memberships, "ListMemberships", ::AWS::SecurityIR::ListMembershipsRequest, ::AWS::SecurityIR::ListMembershipsResponse, "POST", "/v1/memberships",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTMEMBERSHIPS, throttling_error_codes: THROTTLING_ERRORS_LISTMEMBERSHIPS}

    # Provides information on whether the supplied account IDs are
    # associated with a membership.
    #
    # **Note:**
    #
    # AWS account ID's may appear less than 12 characters and need to be
    # zero-prepended. An example would be `123123123` which is nine digits,
    # and with zero-prepend would be `000123123123`. Not zero-prepending to
    # 12 digits could result in errors.
    rest_operation batch_get_member_account_details, "BatchGetMemberAccountDetails", ::AWS::SecurityIR::BatchGetMemberAccountDetailsRequest, ::AWS::SecurityIR::BatchGetMemberAccountDetailsResponse, "POST", "/v1/membership/{membershipId}/batch-member-details", path_shape: "BatchGetMemberAccountDetailsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETMEMBERACCOUNTDETAILS, throttling_error_codes: THROTTLING_ERRORS_BATCHGETMEMBERACCOUNTDETAILS}

    # Cancels an existing membership.
    #
    # **Note:**
    #
    # When you cancel a membership, it will be closed immediately. You will
    # lose access to all membership features and services right away.
    rest_operation cancel_membership, "CancelMembership", ::AWS::SecurityIR::CancelMembershipRequest, ::AWS::SecurityIR::CancelMembershipResponse, "PUT", "/v1/membership/{membershipId}", path_shape: "CancelMembershipRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELMEMBERSHIP, throttling_error_codes: THROTTLING_ERRORS_CANCELMEMBERSHIP}

    # Returns finding-lifecycle metrics for a membership over a specified
    # date range. This read-only operation provides aggregate counts that
    # describe how security findings progressed through the finding
    # lifecycle, from ingestion through triage, investigation, and
    # escalation, including false-positive, true-positive, and in-progress
    # counts. The metrics are scoped to a single membership and to a
    # day-aligned UTC date range.
    rest_operation get_finding_metrics, "GetFindingMetrics", ::AWS::SecurityIR::GetFindingMetricsRequest, ::AWS::SecurityIR::GetFindingMetricsResponse, "GET", "/v1/membership/{membershipId}/finding-metrics", path_shape: "GetFindingMetricsRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, InvalidTokenException, ResourceNotFoundException, SecurityIncidentResponseNotActiveException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFINDINGMETRICS, throttling_error_codes: THROTTLING_ERRORS_GETFINDINGMETRICS}

    def list_cases_pages(input : ListCasesRequest) : ::Iterator(ListCasesResponse)
      Paginators::ListCases.new(self, input)
    end

    define_kwargs_overload(:list_cases_pages, ListCasesRequest, ::Iterator(ListCasesResponse))

    def list_cases_each_item(input : ListCasesRequest) : ::Iterator(ListCasesItem)
      list_cases_pages(input).flat_map do |page|
        page.items || ::Array(ListCasesItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cases_each_item, ListCasesRequest, ::Iterator(ListCasesItem))

    def list_case_edits_pages(input : ListCaseEditsRequest) : ::Iterator(ListCaseEditsResponse)
      Paginators::ListCaseEdits.new(self, input)
    end

    define_kwargs_overload(:list_case_edits_pages, ListCaseEditsRequest, ::Iterator(ListCaseEditsResponse))

    def list_case_edits_each_item(input : ListCaseEditsRequest) : ::Iterator(CaseEditItem)
      list_case_edits_pages(input).flat_map do |page|
        page.items || ::Array(CaseEditItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_case_edits_each_item, ListCaseEditsRequest, ::Iterator(CaseEditItem))

    def list_comments_pages(input : ListCommentsRequest) : ::Iterator(ListCommentsResponse)
      Paginators::ListComments.new(self, input)
    end

    define_kwargs_overload(:list_comments_pages, ListCommentsRequest, ::Iterator(ListCommentsResponse))

    def list_comments_each_item(input : ListCommentsRequest) : ::Iterator(ListCommentsItem)
      list_comments_pages(input).flat_map do |page|
        page.items || ::Array(ListCommentsItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_comments_each_item, ListCommentsRequest, ::Iterator(ListCommentsItem))

    def list_investigations_pages(input : ListInvestigationsRequest) : ::Iterator(ListInvestigationsResponse)
      Paginators::ListInvestigations.new(self, input)
    end

    define_kwargs_overload(:list_investigations_pages, ListInvestigationsRequest, ::Iterator(ListInvestigationsResponse))

    def list_investigations_each_item(input : ListInvestigationsRequest) : ::Iterator(InvestigationAction)
      list_investigations_pages(input).flat_map do |page|
        page.investigation_actions || ::Array(InvestigationAction?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_investigations_each_item, ListInvestigationsRequest, ::Iterator(InvestigationAction))

    def list_memberships_pages(input : ListMembershipsRequest) : ::Iterator(ListMembershipsResponse)
      Paginators::ListMemberships.new(self, input)
    end

    define_kwargs_overload(:list_memberships_pages, ListMembershipsRequest, ::Iterator(ListMembershipsResponse))

    def list_memberships_each_item(input : ListMembershipsRequest) : ::Iterator(ListMembershipItem)
      list_memberships_pages(input).flat_map do |page|
        page.items || ::Array(ListMembershipItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_memberships_each_item, ListMembershipsRequest, ::Iterator(ListMembershipItem))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_case, input: CreateCaseRequest, output: CreateCaseResponse, kind: :request},
      {name: :get_case, input: GetCaseRequest, output: GetCaseResponse, kind: :request},
      {name: :update_case, input: UpdateCaseRequest, output: UpdateCaseResponse, kind: :request},
      {name: :list_cases, input: ListCasesRequest, output: ListCasesResponse, kind: :request},
      {name: :close_case, input: CloseCaseRequest, output: CloseCaseResponse, kind: :request},
      {name: :create_case_comment, input: CreateCaseCommentRequest, output: CreateCaseCommentResponse, kind: :request},
      {name: :get_case_attachment_download_url, input: GetCaseAttachmentDownloadUrlRequest, output: GetCaseAttachmentDownloadUrlResponse, kind: :request},
      {name: :get_case_attachment_upload_url, input: GetCaseAttachmentUploadUrlRequest, output: GetCaseAttachmentUploadUrlResponse, kind: :request},
      {name: :list_case_edits, input: ListCaseEditsRequest, output: ListCaseEditsResponse, kind: :request},
      {name: :list_comments, input: ListCommentsRequest, output: ListCommentsResponse, kind: :request},
      {name: :list_investigations, input: ListInvestigationsRequest, output: ListInvestigationsResponse, kind: :request},
      {name: :send_feedback, input: SendFeedbackRequest, output: SendFeedbackResponse, kind: :request},
      {name: :update_case_comment, input: UpdateCaseCommentRequest, output: UpdateCaseCommentResponse, kind: :request},
      {name: :update_case_status, input: UpdateCaseStatusRequest, output: UpdateCaseStatusResponse, kind: :request},
      {name: :update_resolver_type, input: UpdateResolverTypeRequest, output: UpdateResolverTypeResponse, kind: :request},
      {name: :create_membership, input: CreateMembershipRequest, output: CreateMembershipResponse, kind: :request},
      {name: :get_membership, input: GetMembershipRequest, output: GetMembershipResponse, kind: :request},
      {name: :update_membership, input: UpdateMembershipRequest, output: UpdateMembershipResponse, kind: :request},
      {name: :list_memberships, input: ListMembershipsRequest, output: ListMembershipsResponse, kind: :request},
      {name: :batch_get_member_account_details, input: BatchGetMemberAccountDetailsRequest, output: BatchGetMemberAccountDetailsResponse, kind: :request},
      {name: :cancel_membership, input: CancelMembershipRequest, output: CancelMembershipResponse, kind: :request},
      {name: :get_finding_metrics, input: GetFindingMetricsRequest, output: GetFindingMetricsResponse, kind: :request},
    }
  end
end
