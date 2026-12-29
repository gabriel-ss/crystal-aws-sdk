require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ConnectCases
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("cases", config, sdk_id: "ConnectCases")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECASE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCASE                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECASE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECASE                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCASEAUDITEVENTS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETMERGECASESSTATUS       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTMERGECASES           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHCREATERELATEDITEM    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHUPDATECASE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCASESFORCONTACT       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHCASES               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATERELATEDITEM         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATERELATEDITEM         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETERELATEDITEM         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHRELATEDITEMS        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECASERULE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECASERULE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECASERULE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCASERULES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETCASERULE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDOMAIN              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETDOMAIN                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDOMAIN              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDOMAINS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCASEEVENTCONFIGURATION = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTCASEEVENTCONFIGURATION = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHALLRELATEDITEMS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEFIELD               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEFIELD               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEFIELD               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFIELDS                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHPUTFIELDOPTIONS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFIELDOPTIONS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHGETFIELD             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATELAYOUT              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETLAYOUT                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATELAYOUT              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETELAYOUT              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTLAYOUTS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETEMPLATE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETTEMPLATE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETEMPLATE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETEMPLATE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTEMPLATES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Lists tags for a resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ConnectCases::ListTagsForResourceRequest, ::AWS::ConnectCases::ListTagsForResourceResponse, "GET", "/tags/{arn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Adds tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::ConnectCases::TagResourceRequest, nil, "POST", "/tags/{arn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Untags a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::ConnectCases::UntagResourceRequest, nil, "DELETE", "/tags/{arn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # **Note:**
    #
    # If you provide a value for `PerformedBy.UserArn`, you must also have
    # the
    # [connect:DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
    # permission on the user ARN that you provide.
    #
    # Creates a case in the specified Cases domain. Case system and custom
    # fields are taken as an array id/value pairs with a declared data
    # types.
    #
    # You can also set the title, status, and customer profile of the case
    # through the top-level `title`, `status`, and `customerId` parameters.
    # Don't set the same value both at the top level and in `fields`.
    #
    # When creating a case from a template that has tag propagation
    # configurations, the specified tags are automatically applied to the
    # case.
    #
    # The following field is always required when creating a case:
    #
    # - `title` - Provide it in `fields` or through the top-level `title`
    #   parameter.
    #
    # The following field may be required depending on the template
    # configuration:
    #
    # - `customer_id` - Required only if the template's `requiredFields`
    #   list includes `customer_id`. When required, provide the full
    #   customer profile ARN in this format:
    #   `arn:aws:profile:your_AWS_Region:your_AWS_account_ID:domains/your_profiles_domain_name/profiles/profile_ID`.
    #   When not required, the field is optional and can be omitted, added,
    #   changed, or removed after case creation.
    rest_operation create_case, "CreateCase", ::AWS::ConnectCases::CreateCaseRequest, ::AWS::ConnectCases::CreateCaseResponse, "POST", "/domains/{domainId}/cases", path_shape: "CreateCaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECASE},
      idempotency_token: true

    # Returns information about a specific case if it exists.
    #
    # To return all fields on the case, omit `fields` or provide an empty
    # list. For a case with many fields, the response can be large. If you
    # need only some fields, list them in `fields`.
    rest_operation get_case, "GetCase", ::AWS::ConnectCases::GetCaseRequest, ::AWS::ConnectCases::GetCaseResponse, "POST", "/domains/{domainId}/cases/{caseId}", path_shape: "GetCaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCASE}

    # **Note:**
    #
    # If you provide a value for `PerformedBy.UserArn`, you must also have
    # the
    # [connect:DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
    # permission on the user ARN that you provide.
    #
    # Updates the values of fields on a case. Fields to be updated are
    # received as an array of id/value pairs identical to the `CreateCase`
    # input.
    #
    # You can also update the title, status, and customer profile of the
    # case through the top-level `title`, `status`, and `customerId`
    # parameters. Don't set the same value both at the top level and in
    # `fields`.
    #
    # If the case is the secondary case of a merge that is running, the
    # request fails with a `ConflictException`. For more information, see
    # [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html).
    #
    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    rest_operation update_case, "UpdateCase", ::AWS::ConnectCases::UpdateCaseRequest, ::AWS::ConnectCases::UpdateCaseResponse, "PUT", "/domains/{domainId}/cases/{caseId}", path_shape: "UpdateCaseRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECASE}

    # The DeleteCase API permanently deletes a case and all its associated
    # resources from the cases data store. After a successful deletion, you
    # cannot:
    #
    # - Retrieve related items
    # - Access audit history
    # - Perform any operations that require the CaseID
    #
    # You can't delete a case while it's part of a merge that is running, as
    # either the primary or the secondary case. The request fails with a
    # `ConflictException`. For more information, see
    # [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html).
    #
    # **Important:**
    #
    # This action is irreversible. After you delete a case, you cannot
    # recover its data.
    rest_operation delete_case, "DeleteCase", ::AWS::ConnectCases::DeleteCaseRequest, ::AWS::ConnectCases::DeleteCaseResponse, "DELETE", "/domains/{domainId}/cases/{caseId}", path_shape: "DeleteCaseRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECASE}

    # Returns the audit history about a specific case if it exists.
    rest_operation get_case_audit_events, "GetCaseAuditEvents", ::AWS::ConnectCases::GetCaseAuditEventsRequest, ::AWS::ConnectCases::GetCaseAuditEventsResponse, "POST", "/domains/{domainId}/cases/{caseId}/audit-history", path_shape: "GetCaseAuditEventsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCASEAUDITEVENTS}

    # Returns the merge status of a case. Use this operation to track a
    # merge that you started with
    # [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html),
    # or to check whether a case is part of a merge before you modify it.
    #
    # The operation returns the following, depending on the case:
    #
    # - For the primary case or the secondary case of a merge that is
    #   running, it returns `IN_PROGRESS`.
    # - For a case that was merged into another case as the secondary case,
    #   it returns `COMPLETED`.
    # - For any other case, it returns a `ResourceNotFoundException`. This
    #   includes the primary case after its merge finishes.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation get_merge_cases_status, "GetMergeCasesStatus", ::AWS::ConnectCases::GetMergeCasesStatusRequest, ::AWS::ConnectCases::GetMergeCasesStatusResponse, "POST", "/domains/{domainId}/cases/{caseId}/merge-status", path_shape: "GetMergeCasesStatusRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETMERGECASESSTATUS}

    # Merges a secondary case into a primary case. The primary case, which
    # you specify in the request URI, remains active. Both cases must belong
    # to the same domain.
    #
    # The merge runs asynchronously. To track its progress, call
    # [GetMergeCasesStatus](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetMergeCasesStatus.html).
    # When the merge finishes, the selected field values and related items
    # from the secondary case are on the primary case, the two cases are
    # linked, and the secondary case is closed. Both cases record the merge
    # in their audit history. For more information, see
    # [GetCaseAuditEvents](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetCaseAuditEvents.html).
    #
    # **Important things to know**
    #
    # - Both cases must have the same customer, or at least one of them must
    #   have no customer.
    # - While the merge runs, you can't modify the secondary case or its
    #   related items, and you can't delete the primary case. These requests
    #   return a `ConflictException`.
    # - After the merge, the secondary case can be reopened, updated, and
    #   deleted, but it can't be merged again.
    #
    # The request fails with a `ValidationException`, and no merge starts,
    # if:
    #
    # - The primary case and the secondary case are the same case.
    # - Either case is closed.
    # - Both cases have a customer, and the customers are different.
    # - `fieldsConfiguration` selects a field that can't be merged, or a
    #   field that the secondary case doesn't have.
    # - After the merge, the primary case would have more than 500 field
    #   values, or would exceed the maximum case size.
    #
    # The request fails with a `ServiceQuotaExceededException` if, after the
    # merge, either case would exceed the quota for related items per case.
    # For the primary case, the count is its existing related items, plus
    # the related items moved from the secondary case, plus the new case
    # link. See [Connect Customer Cases
    # quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#cases-quotas).
    #
    # The request fails with a `ConflictException` if either case is already
    # part of a merge that is running, or was previously merged into another
    # case as the secondary case.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation start_merge_cases, "StartMergeCases", ::AWS::ConnectCases::StartMergeCasesRequest, ::AWS::ConnectCases::StartMergeCasesResponse, "POST", "/domains/{domainId}/cases/{caseId}/merge", path_shape: "StartMergeCasesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTMERGECASES}

    # Creates a comment and associates it with multiple cases in a single
    # request. All cases must belong to the same domain. This operation
    # supports only the Comment related item type.
    #
    # Each case is processed independently. If some cases fail, the
    # remaining cases still receive the related item. To determine whether
    # individual items failed, inspect the `failedItems` array in the
    # response.
    #
    # The entire request fails, and no related items are created, in the
    # following cases:
    #
    # - The specified domain doesn't exist.
    # - A reference ID doesn't match any case in the domain.
    # - The request contains duplicate case IDs.
    # - The content isn't comment content.
    #
    # **Note:**
    #
    # This operation uses the same IAM action as
    # [CreateRelatedItem](https://docs.aws.amazon.com/cases/latest/APIReference/API_CreateRelatedItem.html)
    # (`cases:CreateRelatedItem`). You can use the `cases:IsBatchAction`
    # condition key in IAM policies to allow or deny batch operations
    # independently from single-case operations.
    #
    # **Note:**
    #
    # If you provide a value for `performedBy.userArn`, you must also have
    # [DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
    # permission on the ARN of the user that you provide.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation batch_create_related_item, "BatchCreateRelatedItem", ::AWS::ConnectCases::BatchCreateRelatedItemRequest, ::AWS::ConnectCases::BatchCreateRelatedItemResponse, "POST", "/cases:batchCreateRelatedItem",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHCREATERELATEDITEM},
      idempotency_token: true

    # Updates fields on multiple cases in a single request. All cases must
    # belong to the same domain. Set the title, status, and customer ID
    # through the top-level `title`, `status`, and `customerId` parameters,
    # and set other fields through the `fields` array.
    #
    # Each case is processed independently. If some cases fail, the
    # remaining cases are still updated. To determine whether individual
    # cases failed, inspect the `failedCases` array in the response.
    #
    # The entire request fails, and no cases are updated, in the following
    # cases:
    #
    # - The specified domain doesn't exist.
    # - A reference ID doesn't match any case in the domain.
    # - The request contains duplicate case IDs.
    # - The request doesn't specify any update. Provide at least one entry
    #   in `fields`, or a `title`, `status`, or `customerId`.
    # - A field identifier in `fields` doesn't resolve to a field in the
    #   domain, for example, an unknown field name.
    # - A field name contains a pipe (`|`) or comma (`,`) character.
    # - `fields` includes `title`, `status`, or `customerId`.
    #
    # **Note:**
    #
    # This operation uses the same IAM action as
    # [UpdateCase](https://docs.aws.amazon.com/cases/latest/APIReference/API_UpdateCase.html)
    # (`cases:UpdateCase`). You can use the `cases:IsBatchAction` condition
    # key in IAM policies to allow or deny batch operations independently
    # from single-case operations.
    #
    # **Note:**
    #
    # If you provide a value for `performedBy.userArn`, you must also have
    # [DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
    # permission on the ARN of the user that you provide.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation batch_update_case, "BatchUpdateCase", ::AWS::ConnectCases::BatchUpdateCaseRequest, ::AWS::ConnectCases::BatchUpdateCaseResponse, "PUT", "/cases:batchUpdateCase",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHUPDATECASE},
      idempotency_token: true

    # Lists cases for a given contact.
    rest_operation list_cases_for_contact, "ListCasesForContact", ::AWS::ConnectCases::ListCasesForContactRequest, ::AWS::ConnectCases::ListCasesForContactResponse, "POST", "/domains/{domainId}/list-cases-for-contact", path_shape: "ListCasesForContactRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCASESFORCONTACT}

    # Searches for cases within their associated Cases domain. Search
    # results are returned as a paginated list of abridged case documents.
    #
    # **Note:**
    #
    # For `customer_id` you must provide the full customer profile ARN in
    # this format: `arn:aws:profile:your AWS Region:your AWS account
    # ID:domains/profiles domain name/profiles/profile ID`.
    rest_operation search_cases, "SearchCases", ::AWS::ConnectCases::SearchCasesRequest, ::AWS::ConnectCases::SearchCasesResponse, "POST", "/domains/{domainId}/cases-search", path_shape: "SearchCasesRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SEARCHCASES}

    # Creates a related item (comments, tasks, and contacts) and associates
    # it with a case.
    #
    # There are quotas for the number of fields that you can add to a Custom
    # type related item and for the number of service level agreements
    # (SLAs) that you can attach to a case. See [Connect Customer Cases
    # quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#cases-quotas).
    #
    # **Use cases**
    #
    # Following are examples of related items that you may want to associate
    # with a case:
    #
    # - Related contacts, such as calls, chats, emails tasks
    # - Comments, for agent notes
    # - SLAs, to capture target resolution goals
    # - Cases, to capture related Connect Customer Cases
    # - Files, such as policy documentation or customer-provided attachments
    # - Custom related items, which provide flexibility for you to define
    #   related items that such as bookings, orders, products, notices, and
    #   more
    #
    # **Important things to know**
    #
    # - If you are associating a contact to a case by passing in `Contact`
    #   for a `type`, you must have
    #   [DescribeContact](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeContact.html)
    #   permission on the ARN of the contact that you provide in
    #   `content.contact.contactArn`.
    # - A Related Item is a resource that is associated with a case. It may
    #   or may not have an external identifier linking it to an external
    #   resource (for example, a `contactArn`). All Related Items have their
    #   own internal identifier, the `relatedItemArn`. Examples of related
    #   items include `comments` and `contacts`.
    # - If you provide a value for `performedBy.userArn`, you must also have
    #   [DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
    #   permission on the ARN of the user that you provide.
    # - If the case is the secondary case of a merge that is running, the
    #   request fails with a `ConflictException`. For more information, see
    #   [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html).
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation create_related_item, "CreateRelatedItem", ::AWS::ConnectCases::CreateRelatedItemRequest, ::AWS::ConnectCases::CreateRelatedItemResponse, "POST", "/domains/{domainId}/cases/{caseId}/related-items/", path_shape: "CreateRelatedItemRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATERELATEDITEM}

    # Updates the content of a related item associated with a case. The
    # following related item types are supported:
    #
    # - **Comment** - Update the text content of an existing comment
    # - **Custom** - Update the fields of a custom related item. You can
    #   add, modify, and remove fields from a custom related item. There's a
    #   quota for the number of fields allowed in a Custom type related
    #   item. See [Connect Customer Cases
    #   quotas](https://docs.aws.amazon.com/connect/latest/adminguide/amazon-connect-service-limits.html#cases-quotas).
    # - **Sla** - Update the target duration (`targetSlaMinutes`) of an SLA.
    #   The new deadline counts from the SLA's creation time, not from when
    #   you make the update. When you update the SLA, Cases recalculates its
    #   status against the new deadline: an open SLA becomes Active or
    #   Overdue, and a completed SLA becomes Met or NotMet.
    #
    # **Important things to know**
    #
    # - When updating a Custom related item, all existing and new fields,
    #   and their associated values should be included in the request.
    #   Fields not included as part of this request will be removed.
    # - If you provide a value for `performedBy.userArn`, you must also have
    #   [DescribeUser](https://docs.aws.amazon.com/connect/latest/APIReference/API_DescribeUser.html)
    #   permission on the ARN of the user that you provide.
    # - [System case
    #   fields](https://docs.aws.amazon.com/connect/latest/adminguide/case-fields.html#system-case-fields)
    #   cannot be used in a custom related item.
    # - If the case is the secondary case of a merge that is running, the
    #   request fails with a `ConflictException`. For more information, see
    #   [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html).
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation update_related_item, "UpdateRelatedItem", ::AWS::ConnectCases::UpdateRelatedItemRequest, ::AWS::ConnectCases::UpdateRelatedItemResponse, "PUT", "/domains/{domainId}/cases/{caseId}/related-items/{relatedItemId}", path_shape: "UpdateRelatedItemRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATERELATEDITEM}

    # Deletes the related item resource under a case.
    #
    # **Note:**
    #
    # This API cannot be used on a FILE type related attachment. To delete
    # this type of file, use the
    # [DeleteAttachedFile](https://docs.aws.amazon.com/connect/latest/APIReference/API_DeleteAttachedFile.html)
    # API
    #
    # If the case is the secondary case of a merge that is running, the
    # request fails with a `ConflictException`. For more information, see
    # [StartMergeCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_StartMergeCases.html).
    rest_operation delete_related_item, "DeleteRelatedItem", ::AWS::ConnectCases::DeleteRelatedItemRequest, ::AWS::ConnectCases::DeleteRelatedItemResponse, "DELETE", "/domains/{domainId}/cases/{caseId}/related-items/{relatedItemId}", path_shape: "DeleteRelatedItemRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETERELATEDITEM}

    # Searches for related items that are associated with a case.
    #
    # **Note:**
    #
    # If no filters are provided, this returns all related items associated
    # with a case.
    rest_operation search_related_items, "SearchRelatedItems", ::AWS::ConnectCases::SearchRelatedItemsRequest, ::AWS::ConnectCases::SearchRelatedItemsResponse, "POST", "/domains/{domainId}/cases/{caseId}/related-items-search", path_shape: "SearchRelatedItemsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHRELATEDITEMS}

    # Creates a new case rule. In the Connect Customer admin website, case
    # rules are known as *case field conditions*. For more information about
    # case field conditions, see [Add case field conditions to a case
    # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
    rest_operation create_case_rule, "CreateCaseRule", ::AWS::ConnectCases::CreateCaseRuleRequest, ::AWS::ConnectCases::CreateCaseRuleResponse, "POST", "/domains/{domainId}/case-rules", path_shape: "CreateCaseRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECASERULE}

    # Updates a case rule. In the Connect Customer admin website, case rules
    # are known as *case field conditions*. For more information about case
    # field conditions, see [Add case field conditions to a case
    # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
    rest_operation update_case_rule, "UpdateCaseRule", ::AWS::ConnectCases::UpdateCaseRuleRequest, ::AWS::ConnectCases::UpdateCaseRuleResponse, "PUT", "/domains/{domainId}/case-rules/{caseRuleId}", path_shape: "UpdateCaseRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECASERULE}

    # Deletes a case rule. In the Connect Customer admin website, case rules
    # are known as *case field conditions*. For more information about case
    # field conditions, see [Add case field conditions to a case
    # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
    rest_operation delete_case_rule, "DeleteCaseRule", ::AWS::ConnectCases::DeleteCaseRuleRequest, ::AWS::ConnectCases::DeleteCaseRuleResponse, "DELETE", "/domains/{domainId}/case-rules/{caseRuleId}", path_shape: "DeleteCaseRuleRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECASERULE}

    # Lists all case rules in a Cases domain. In the Connect Customer admin
    # website, case rules are known as *case field conditions*. For more
    # information about case field conditions, see [Add case field
    # conditions to a case
    # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
    rest_operation list_case_rules, "ListCaseRules", ::AWS::ConnectCases::ListCaseRulesRequest, ::AWS::ConnectCases::ListCaseRulesResponse, "POST", "/domains/{domainId}/rules-list/", path_shape: "ListCaseRulesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCASERULES}

    # Gets a batch of case rules. In the Connect Customer admin website,
    # case rules are known as *case field conditions*. For more information
    # about case field conditions, see [Add case field conditions to a case
    # template](https://docs.aws.amazon.com/connect/latest/adminguide/case-field-conditions.html).
    rest_operation batch_get_case_rule, "BatchGetCaseRule", ::AWS::ConnectCases::BatchGetCaseRuleRequest, ::AWS::ConnectCases::BatchGetCaseRuleResponse, "POST", "/domains/{domainId}/rules-batch", path_shape: "BatchGetCaseRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETCASERULE}

    # Creates a domain, which is a container for all case data, such as
    # cases, fields, templates and layouts. Each Connect Customer instance
    # can be associated with only one Cases domain.
    #
    # **Important:**
    #
    # This will not associate your connect instance to Cases domain.
    # Instead, use the Connect Customer
    # [CreateIntegrationAssociation](https://docs.aws.amazon.com/connect/latest/APIReference/API_CreateIntegrationAssociation.html)
    # API. You need specific IAM permissions to successfully associate the
    # Cases domain. For more information, see [Onboard to
    # Cases](https://docs.aws.amazon.com/connect/latest/adminguide/required-permissions-iam-cases.html#onboard-cases-iam).
    rest_operation create_domain, "CreateDomain", ::AWS::ConnectCases::CreateDomainRequest, ::AWS::ConnectCases::CreateDomainResponse, "POST", "/domains",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDOMAIN}

    # Returns information about a specific domain if it exists.
    rest_operation get_domain, "GetDomain", ::AWS::ConnectCases::GetDomainRequest, ::AWS::ConnectCases::GetDomainResponse, "POST", "/domains/{domainId}", path_shape: "GetDomainRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDOMAIN}

    # Deletes a Cases domain.
    #
    # **Note:**
    #
    # After deleting your domain you must disassociate the deleted domain
    # from your Connect Customer instance with another API call before being
    # able to use Cases again with this Connect Customer instance. See
    # [DeleteIntegrationAssociation](https://docs.aws.amazon.com/connect/latest/APIReference/API_DeleteIntegrationAssociation.html).
    rest_operation delete_domain, "DeleteDomain", ::AWS::ConnectCases::DeleteDomainRequest, ::AWS::ConnectCases::DeleteDomainResponse, "DELETE", "/domains/{domainId}", path_shape: "DeleteDomainRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDOMAIN}

    # Lists all cases domains in the Amazon Web Services account. Each list
    # item is a condensed summary object of the domain.
    rest_operation list_domains, "ListDomains", ::AWS::ConnectCases::ListDomainsRequest, ::AWS::ConnectCases::ListDomainsResponse, "POST", "/domains-list",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDOMAINS}

    # Returns the case event publishing configuration.
    rest_operation get_case_event_configuration, "GetCaseEventConfiguration", ::AWS::ConnectCases::GetCaseEventConfigurationRequest, ::AWS::ConnectCases::GetCaseEventConfigurationResponse, "POST", "/domains/{domainId}/case-event-configuration", path_shape: "GetCaseEventConfigurationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCASEEVENTCONFIGURATION}

    # Adds case event publishing configuration. For a complete list of
    # fields you can add to the event message, see [Create case
    # fields](https://docs.aws.amazon.com/connect/latest/adminguide/case-fields.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation put_case_event_configuration, "PutCaseEventConfiguration", ::AWS::ConnectCases::PutCaseEventConfigurationRequest, ::AWS::ConnectCases::PutCaseEventConfigurationResponse, "PUT", "/domains/{domainId}/case-event-configuration", path_shape: "PutCaseEventConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTCASEEVENTCONFIGURATION}

    # Searches for related items across all cases within a domain. This is a
    # global search operation that returns related items from multiple
    # cases, unlike the case-specific
    # [SearchRelatedItems](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_SearchRelatedItems.html)
    # API.
    #
    # **Use cases**
    #
    # Following are common uses cases for this API:
    #
    # - Find cases with similar issues across the domain. For example,
    #   search for all cases containing comments about "product defect" to
    #   identify patterns and existing solutions.
    # - Locate all cases associated with specific contacts or orders. For
    #   example, find all cases linked to a contactArn to understand the
    #   complete customer journey.
    # - Monitor SLA compliance across cases. For example, search for all
    #   cases with "Active" SLA status to prioritize remediation efforts.
    #
    # **Important things to know**
    #
    # - This API returns case identifiers, not complete case objects. To
    #   retrieve full case details, you must make additional calls to the
    #   [GetCase](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetCase.html)
    #   API for each returned case ID.
    # - This API searches across related items content, not case fields. Use
    #   the
    #   [SearchCases](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_SearchCases.html)
    #   API to search within case field values.
    #
    # **Endpoints**: See [Connect Customer endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/connect_region.html).
    rest_operation search_all_related_items, "SearchAllRelatedItems", ::AWS::ConnectCases::SearchAllRelatedItemsRequest, ::AWS::ConnectCases::SearchAllRelatedItemsResponse, "POST", "/domains/{domainId}/related-items-search", path_shape: "SearchAllRelatedItemsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHALLRELATEDITEMS}

    # Creates a field in the Cases domain. This field is used to define the
    # case object model (that is, defines what data can be captured on
    # cases) in a Cases domain.
    rest_operation create_field, "CreateField", ::AWS::ConnectCases::CreateFieldRequest, ::AWS::ConnectCases::CreateFieldResponse, "POST", "/domains/{domainId}/fields", path_shape: "CreateFieldRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEFIELD}

    # Updates the properties of an existing field.
    rest_operation update_field, "UpdateField", ::AWS::ConnectCases::UpdateFieldRequest, ::AWS::ConnectCases::UpdateFieldResponse, "PUT", "/domains/{domainId}/fields/{fieldId}", path_shape: "UpdateFieldRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFIELD}

    # Deletes a field from a Cases template.
    #
    # After a field is deleted:
    #
    # - You can still retrieve the field by calling `BatchGetField`.
    # - You cannot update a deleted field by calling `UpdateField`; it
    #   throws a `ValidationException`.
    # - Deleted fields are not included in the `ListFields` response.
    # - Calling `CreateCase` with a deleted field throws a
    #   `ValidationException` denoting which field identifiers in the
    #   request have been deleted.
    # - Calling `GetCase` with a deleted field identifier returns the
    #   deleted field's value if one exists.
    # - Calling `UpdateCase` with a deleted field ID throws a
    #   `ValidationException` if the case does not already contain a value
    #   for the deleted field. Otherwise it succeeds, allowing you to update
    #   or remove (using `emptyValue: {}`) the field's value from the case.
    # - `GetTemplate` does not return field IDs for deleted fields.
    # - `GetLayout` does not return field IDs for deleted fields.
    # - Calling `SearchCases` with the deleted field ID as a filter returns
    #   any cases that have a value for the deleted field that matches the
    #   filter criteria.
    # - Calling `SearchCases` with a `searchTerm` value that matches a
    #   deleted field's value on a case returns the case in the response.
    # - Calling `BatchPutFieldOptions` with a deleted field ID throw a
    #   `ValidationException`.
    # - Calling `GetCaseEventConfiguration` does not return field IDs for
    #   deleted fields.
    rest_operation delete_field, "DeleteField", ::AWS::ConnectCases::DeleteFieldRequest, ::AWS::ConnectCases::DeleteFieldResponse, "DELETE", "/domains/{domainId}/fields/{fieldId}", path_shape: "DeleteFieldRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEFIELD}

    # Lists all fields in a Cases domain.
    rest_operation list_fields, "ListFields", ::AWS::ConnectCases::ListFieldsRequest, ::AWS::ConnectCases::ListFieldsResponse, "POST", "/domains/{domainId}/fields-list", path_shape: "ListFieldsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFIELDS}

    # Creates and updates a set of field options for a single select field
    # in a Cases domain.
    rest_operation batch_put_field_options, "BatchPutFieldOptions", ::AWS::ConnectCases::BatchPutFieldOptionsRequest, ::AWS::ConnectCases::BatchPutFieldOptionsResponse, "PUT", "/domains/{domainId}/fields/{fieldId}/options", path_shape: "BatchPutFieldOptionsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHPUTFIELDOPTIONS}

    # Lists all of the field options for a field identifier in the domain.
    rest_operation list_field_options, "ListFieldOptions", ::AWS::ConnectCases::ListFieldOptionsRequest, ::AWS::ConnectCases::ListFieldOptionsResponse, "POST", "/domains/{domainId}/fields/{fieldId}/options-list", path_shape: "ListFieldOptionsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFIELDOPTIONS}

    # Returns the description for the list of fields in the request
    # parameters.
    rest_operation batch_get_field, "BatchGetField", ::AWS::ConnectCases::BatchGetFieldRequest, ::AWS::ConnectCases::BatchGetFieldResponse, "POST", "/domains/{domainId}/fields-batch", path_shape: "BatchGetFieldRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHGETFIELD}

    # Creates a layout in the Cases domain. Layouts define the following
    # configuration in the top section and More Info tab of the Cases user
    # interface:
    #
    # - Fields to display to the users
    # - Field ordering
    #
    # **Note:**
    #
    # Title and Status fields cannot be part of layouts since they are not
    # configurable.
    rest_operation create_layout, "CreateLayout", ::AWS::ConnectCases::CreateLayoutRequest, ::AWS::ConnectCases::CreateLayoutResponse, "POST", "/domains/{domainId}/layouts", path_shape: "CreateLayoutRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATELAYOUT}

    # Returns the details for the requested layout.
    rest_operation get_layout, "GetLayout", ::AWS::ConnectCases::GetLayoutRequest, ::AWS::ConnectCases::GetLayoutResponse, "POST", "/domains/{domainId}/layouts/{layoutId}", path_shape: "GetLayoutRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETLAYOUT}

    # Updates the attributes of an existing layout.
    #
    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # A `ValidationException` is returned when you add non-existent
    # `fieldIds` to a layout.
    #
    # **Note:**
    #
    # Title and Status fields cannot be part of layouts because they are not
    # configurable.
    rest_operation update_layout, "UpdateLayout", ::AWS::ConnectCases::UpdateLayoutRequest, ::AWS::ConnectCases::UpdateLayoutResponse, "PUT", "/domains/{domainId}/layouts/{layoutId}", path_shape: "UpdateLayoutRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATELAYOUT}

    # Deletes a layout from a Cases template. You can delete up to 100
    # layouts per domain.
    #
    # After a layout is deleted:
    #
    # - You can still retrieve the layout by calling `GetLayout`.
    # - You cannot update a deleted layout by calling `UpdateLayout`; it
    #   throws a `ValidationException`.
    # - Deleted layouts are not included in the `ListLayouts` response.
    rest_operation delete_layout, "DeleteLayout", ::AWS::ConnectCases::DeleteLayoutRequest, ::AWS::ConnectCases::DeleteLayoutResponse, "DELETE", "/domains/{domainId}/layouts/{layoutId}", path_shape: "DeleteLayoutRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETELAYOUT}

    # Lists all layouts in the given cases domain. Each list item is a
    # condensed summary object of the layout.
    rest_operation list_layouts, "ListLayouts", ::AWS::ConnectCases::ListLayoutsRequest, ::AWS::ConnectCases::ListLayoutsResponse, "POST", "/domains/{domainId}/layouts-list", path_shape: "ListLayoutsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTLAYOUTS}

    # Creates a template in the Cases domain. This template is used to
    # define the case object model (that is, to define what data can be
    # captured on cases) in a Cases domain. A template must have a unique
    # name within a domain, and it must reference existing field IDs and
    # layout IDs. Additionally, multiple fields with same IDs are not
    # allowed within the same Template. A template can be either Active or
    # Inactive, as indicated by its status. Inactive templates cannot be
    # used to create cases.
    #
    # Other template APIs are:
    #
    # - [DeleteTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_DeleteTemplate.html)
    # - [GetTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetTemplate.html)
    # - [ListTemplates](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_ListTemplates.html)
    # - [UpdateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_UpdateTemplate.html)
    rest_operation create_template, "CreateTemplate", ::AWS::ConnectCases::CreateTemplateRequest, ::AWS::ConnectCases::CreateTemplateResponse, "POST", "/domains/{domainId}/templates", path_shape: "CreateTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETEMPLATE}

    # Returns the details for the requested template. Other template APIs
    # are:
    #
    # - [CreateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_CreateTemplate.html)
    # - [DeleteTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_DeleteTemplate.html)
    # - [ListTemplates](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_ListTemplates.html)
    # - [UpdateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_UpdateTemplate.html)
    rest_operation get_template, "GetTemplate", ::AWS::ConnectCases::GetTemplateRequest, ::AWS::ConnectCases::GetTemplateResponse, "POST", "/domains/{domainId}/templates/{templateId}", path_shape: "GetTemplateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTEMPLATE}

    # Updates the attributes of an existing template. The template
    # attributes that can be modified include `name`, `description`,
    # `layoutConfiguration`, `requiredFields`, and `status`. At least one of
    # these attributes must not be null. If a null value is provided for a
    # given attribute, that attribute is ignored and its current value is
    # preserved.
    #
    # Other template APIs are:
    #
    # - [CreateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_CreateTemplate.html)
    # - [DeleteTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_DeleteTemplate.html)
    # - [GetTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetTemplate.html)
    # - [ListTemplates](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_ListTemplates.html)
    rest_operation update_template, "UpdateTemplate", ::AWS::ConnectCases::UpdateTemplateRequest, ::AWS::ConnectCases::UpdateTemplateResponse, "PUT", "/domains/{domainId}/templates/{templateId}", path_shape: "UpdateTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETEMPLATE}

    # Deletes a Cases template. You can delete up to 100 templates per
    # domain.
    #
    # After a Cases template is deleted:
    #
    # - You can still retrieve the template by calling `GetTemplate`.
    # - You cannot update the template.
    # - You cannot create a case by using the deleted template.
    # - Deleted templates are not included in the `ListTemplates` response.
    rest_operation delete_template, "DeleteTemplate", ::AWS::ConnectCases::DeleteTemplateRequest, ::AWS::ConnectCases::DeleteTemplateResponse, "DELETE", "/domains/{domainId}/templates/{templateId}", path_shape: "DeleteTemplateRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETEMPLATE}

    # Lists all of the templates in a Cases domain. Each list item is a
    # condensed summary object of the template.
    #
    # Other template APIs are:
    #
    # - [CreateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_CreateTemplate.html)
    # - [DeleteTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_DeleteTemplate.html)
    # - [GetTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_GetTemplate.html)
    # - [UpdateTemplate](https://docs.aws.amazon.com/connect/latest/APIReference/API_connect-cases_UpdateTemplate.html)
    rest_operation list_templates, "ListTemplates", ::AWS::ConnectCases::ListTemplatesRequest, ::AWS::ConnectCases::ListTemplatesResponse, "POST", "/domains/{domainId}/templates-list", path_shape: "ListTemplatesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTEMPLATES}

    def get_case_pages(input : GetCaseRequest) : ::Iterator(GetCaseResponse)
      Paginators::GetCase.new(self, input)
    end

    define_kwargs_overload(:get_case_pages, GetCaseRequest, ::Iterator(GetCaseResponse))

    def get_case_each_item(input : GetCaseRequest) : ::Iterator(FieldValue)
      get_case_pages(input).flat_map do |page|
        page.fields || ::Array(FieldValue?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_case_each_item, GetCaseRequest, ::Iterator(FieldValue))

    def get_case_audit_events_pages(input : GetCaseAuditEventsRequest) : ::Iterator(GetCaseAuditEventsResponse)
      Paginators::GetCaseAuditEvents.new(self, input)
    end

    define_kwargs_overload(:get_case_audit_events_pages, GetCaseAuditEventsRequest, ::Iterator(GetCaseAuditEventsResponse))

    def get_case_audit_events_each_item(input : GetCaseAuditEventsRequest) : ::Iterator(AuditEvent)
      get_case_audit_events_pages(input).flat_map do |page|
        page.audit_events || ::Array(AuditEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_case_audit_events_each_item, GetCaseAuditEventsRequest, ::Iterator(AuditEvent))

    def list_cases_for_contact_pages(input : ListCasesForContactRequest) : ::Iterator(ListCasesForContactResponse)
      Paginators::ListCasesForContact.new(self, input)
    end

    define_kwargs_overload(:list_cases_for_contact_pages, ListCasesForContactRequest, ::Iterator(ListCasesForContactResponse))

    def list_cases_for_contact_each_item(input : ListCasesForContactRequest) : ::Iterator(CaseSummary)
      list_cases_for_contact_pages(input).flat_map do |page|
        page.cases || ::Array(CaseSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_cases_for_contact_each_item, ListCasesForContactRequest, ::Iterator(CaseSummary))

    def search_cases_pages(input : SearchCasesRequest) : ::Iterator(SearchCasesResponse)
      Paginators::SearchCases.new(self, input)
    end

    define_kwargs_overload(:search_cases_pages, SearchCasesRequest, ::Iterator(SearchCasesResponse))

    def search_cases_each_item(input : SearchCasesRequest) : ::Iterator(SearchCasesResponseItem)
      search_cases_pages(input).flat_map do |page|
        page.cases || ::Array(SearchCasesResponseItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_cases_each_item, SearchCasesRequest, ::Iterator(SearchCasesResponseItem))

    def search_related_items_pages(input : SearchRelatedItemsRequest) : ::Iterator(SearchRelatedItemsResponse)
      Paginators::SearchRelatedItems.new(self, input)
    end

    define_kwargs_overload(:search_related_items_pages, SearchRelatedItemsRequest, ::Iterator(SearchRelatedItemsResponse))

    def search_related_items_each_item(input : SearchRelatedItemsRequest) : ::Iterator(SearchRelatedItemsResponseItem)
      search_related_items_pages(input).flat_map do |page|
        page.related_items || ::Array(SearchRelatedItemsResponseItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_related_items_each_item, SearchRelatedItemsRequest, ::Iterator(SearchRelatedItemsResponseItem))

    def list_case_rules_pages(input : ListCaseRulesRequest) : ::Iterator(ListCaseRulesResponse)
      Paginators::ListCaseRules.new(self, input)
    end

    define_kwargs_overload(:list_case_rules_pages, ListCaseRulesRequest, ::Iterator(ListCaseRulesResponse))

    def list_case_rules_each_item(input : ListCaseRulesRequest) : ::Iterator(CaseRuleSummary)
      list_case_rules_pages(input).flat_map do |page|
        page.case_rules || ::Array(CaseRuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_case_rules_each_item, ListCaseRulesRequest, ::Iterator(CaseRuleSummary))

    def list_domains_pages(input : ListDomainsRequest) : ::Iterator(ListDomainsResponse)
      Paginators::ListDomains.new(self, input)
    end

    define_kwargs_overload(:list_domains_pages, ListDomainsRequest, ::Iterator(ListDomainsResponse))

    def list_domains_each_item(input : ListDomainsRequest) : ::Iterator(DomainSummary)
      list_domains_pages(input).flat_map do |page|
        page.domains || ::Array(DomainSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_domains_each_item, ListDomainsRequest, ::Iterator(DomainSummary))

    def search_all_related_items_pages(input : SearchAllRelatedItemsRequest) : ::Iterator(SearchAllRelatedItemsResponse)
      Paginators::SearchAllRelatedItems.new(self, input)
    end

    define_kwargs_overload(:search_all_related_items_pages, SearchAllRelatedItemsRequest, ::Iterator(SearchAllRelatedItemsResponse))

    def search_all_related_items_each_item(input : SearchAllRelatedItemsRequest) : ::Iterator(SearchAllRelatedItemsResponseItem)
      search_all_related_items_pages(input).flat_map do |page|
        page.related_items || ::Array(SearchAllRelatedItemsResponseItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_all_related_items_each_item, SearchAllRelatedItemsRequest, ::Iterator(SearchAllRelatedItemsResponseItem))

    def list_fields_pages(input : ListFieldsRequest) : ::Iterator(ListFieldsResponse)
      Paginators::ListFields.new(self, input)
    end

    define_kwargs_overload(:list_fields_pages, ListFieldsRequest, ::Iterator(ListFieldsResponse))

    def list_fields_each_item(input : ListFieldsRequest) : ::Iterator(FieldSummary)
      list_fields_pages(input).flat_map do |page|
        page.fields || ::Array(FieldSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_fields_each_item, ListFieldsRequest, ::Iterator(FieldSummary))

    def list_field_options_pages(input : ListFieldOptionsRequest) : ::Iterator(ListFieldOptionsResponse)
      Paginators::ListFieldOptions.new(self, input)
    end

    define_kwargs_overload(:list_field_options_pages, ListFieldOptionsRequest, ::Iterator(ListFieldOptionsResponse))

    def list_field_options_each_item(input : ListFieldOptionsRequest) : ::Iterator(FieldOption)
      list_field_options_pages(input).flat_map do |page|
        page.options || ::Array(FieldOption?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_field_options_each_item, ListFieldOptionsRequest, ::Iterator(FieldOption))

    def list_layouts_pages(input : ListLayoutsRequest) : ::Iterator(ListLayoutsResponse)
      Paginators::ListLayouts.new(self, input)
    end

    define_kwargs_overload(:list_layouts_pages, ListLayoutsRequest, ::Iterator(ListLayoutsResponse))

    def list_layouts_each_item(input : ListLayoutsRequest) : ::Iterator(LayoutSummary)
      list_layouts_pages(input).flat_map do |page|
        page.layouts || ::Array(LayoutSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_layouts_each_item, ListLayoutsRequest, ::Iterator(LayoutSummary))

    def list_templates_pages(input : ListTemplatesRequest) : ::Iterator(ListTemplatesResponse)
      Paginators::ListTemplates.new(self, input)
    end

    define_kwargs_overload(:list_templates_pages, ListTemplatesRequest, ::Iterator(ListTemplatesResponse))

    def list_templates_each_item(input : ListTemplatesRequest) : ::Iterator(TemplateSummary)
      list_templates_pages(input).flat_map do |page|
        page.templates || ::Array(TemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_templates_each_item, ListTemplatesRequest, ::Iterator(TemplateSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :create_case, input: CreateCaseRequest, output: CreateCaseResponse, kind: :request},
      {name: :get_case, input: GetCaseRequest, output: GetCaseResponse, kind: :request},
      {name: :update_case, input: UpdateCaseRequest, output: UpdateCaseResponse, kind: :request},
      {name: :delete_case, input: DeleteCaseRequest, output: DeleteCaseResponse, kind: :request},
      {name: :get_case_audit_events, input: GetCaseAuditEventsRequest, output: GetCaseAuditEventsResponse, kind: :request},
      {name: :get_merge_cases_status, input: GetMergeCasesStatusRequest, output: GetMergeCasesStatusResponse, kind: :request},
      {name: :start_merge_cases, input: StartMergeCasesRequest, output: StartMergeCasesResponse, kind: :request},
      {name: :batch_create_related_item, input: BatchCreateRelatedItemRequest, output: BatchCreateRelatedItemResponse, kind: :request},
      {name: :batch_update_case, input: BatchUpdateCaseRequest, output: BatchUpdateCaseResponse, kind: :request},
      {name: :list_cases_for_contact, input: ListCasesForContactRequest, output: ListCasesForContactResponse, kind: :request},
      {name: :search_cases, input: SearchCasesRequest, output: SearchCasesResponse, kind: :request},
      {name: :create_related_item, input: CreateRelatedItemRequest, output: CreateRelatedItemResponse, kind: :request},
      {name: :update_related_item, input: UpdateRelatedItemRequest, output: UpdateRelatedItemResponse, kind: :request},
      {name: :delete_related_item, input: DeleteRelatedItemRequest, output: DeleteRelatedItemResponse, kind: :request},
      {name: :search_related_items, input: SearchRelatedItemsRequest, output: SearchRelatedItemsResponse, kind: :request},
      {name: :create_case_rule, input: CreateCaseRuleRequest, output: CreateCaseRuleResponse, kind: :request},
      {name: :update_case_rule, input: UpdateCaseRuleRequest, output: UpdateCaseRuleResponse, kind: :request},
      {name: :delete_case_rule, input: DeleteCaseRuleRequest, output: DeleteCaseRuleResponse, kind: :request},
      {name: :list_case_rules, input: ListCaseRulesRequest, output: ListCaseRulesResponse, kind: :request},
      {name: :batch_get_case_rule, input: BatchGetCaseRuleRequest, output: BatchGetCaseRuleResponse, kind: :request},
      {name: :create_domain, input: CreateDomainRequest, output: CreateDomainResponse, kind: :request},
      {name: :get_domain, input: GetDomainRequest, output: GetDomainResponse, kind: :request},
      {name: :delete_domain, input: DeleteDomainRequest, output: DeleteDomainResponse, kind: :request},
      {name: :list_domains, input: ListDomainsRequest, output: ListDomainsResponse, kind: :request},
      {name: :get_case_event_configuration, input: GetCaseEventConfigurationRequest, output: GetCaseEventConfigurationResponse, kind: :request},
      {name: :put_case_event_configuration, input: PutCaseEventConfigurationRequest, output: PutCaseEventConfigurationResponse, kind: :request},
      {name: :search_all_related_items, input: SearchAllRelatedItemsRequest, output: SearchAllRelatedItemsResponse, kind: :request},
      {name: :create_field, input: CreateFieldRequest, output: CreateFieldResponse, kind: :request},
      {name: :update_field, input: UpdateFieldRequest, output: UpdateFieldResponse, kind: :request},
      {name: :delete_field, input: DeleteFieldRequest, output: DeleteFieldResponse, kind: :request},
      {name: :list_fields, input: ListFieldsRequest, output: ListFieldsResponse, kind: :request},
      {name: :batch_put_field_options, input: BatchPutFieldOptionsRequest, output: BatchPutFieldOptionsResponse, kind: :request},
      {name: :list_field_options, input: ListFieldOptionsRequest, output: ListFieldOptionsResponse, kind: :request},
      {name: :batch_get_field, input: BatchGetFieldRequest, output: BatchGetFieldResponse, kind: :request},
      {name: :create_layout, input: CreateLayoutRequest, output: CreateLayoutResponse, kind: :request},
      {name: :get_layout, input: GetLayoutRequest, output: GetLayoutResponse, kind: :request},
      {name: :update_layout, input: UpdateLayoutRequest, output: UpdateLayoutResponse, kind: :request},
      {name: :delete_layout, input: DeleteLayoutRequest, output: DeleteLayoutResponse, kind: :request},
      {name: :list_layouts, input: ListLayoutsRequest, output: ListLayoutsResponse, kind: :request},
      {name: :create_template, input: CreateTemplateRequest, output: CreateTemplateResponse, kind: :request},
      {name: :get_template, input: GetTemplateRequest, output: GetTemplateResponse, kind: :request},
      {name: :update_template, input: UpdateTemplateRequest, output: UpdateTemplateResponse, kind: :request},
      {name: :delete_template, input: DeleteTemplateRequest, output: DeleteTemplateResponse, kind: :request},
      {name: :list_templates, input: ListTemplatesRequest, output: ListTemplatesResponse, kind: :request},
    }
  end
end
