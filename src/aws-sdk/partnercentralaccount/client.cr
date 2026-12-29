require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PartnerCentralAccount
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("PartnerCentralAccount", "partnercentral-account", "1.0", config, sdk_id: "PartnerCentral Account")
    end

    private RETRYABLE_ERRORS_GETBUSINESSPLANSETTINGS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETVERIFICATION                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTBUSINESSPLANSETTINGS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_SENDEMAILVERIFICATIONCODE                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTVERIFICATION                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEBUSINESSPLAN                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETBUSINESSPLAN                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEBUSINESSPLAN                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBUSINESSPLANS                               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEBUSINESSPLAN                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELBUSINESSPLAN                              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELBUSINESSPLANSUBMISSIONTASK                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEBUSINESSPLANITEM                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEBUSINESSPLANATTACHMENT                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEBUSINESSPLANITEM                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEBUSINESSPLAN                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETBUSINESSPLANATTACHMENT                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETBUSINESSPLANATTACHMENTIMPORTTASK             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETBUSINESSPLANITEM                             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETBUSINESSPLANITEMSCHEMA                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETBUSINESSPLANSUBMISSIONTASK                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBUSINESSPLANATTACHMENTIMPORTTASKS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBUSINESSPLANATTACHMENTS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBUSINESSPLANHISTORY                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBUSINESSPLANSUBMISSIONTASKS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTBUSINESSPLANATTACHMENTIMPORTTASK           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTBUSINESSPLANSUBMISSIONTASK                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEBUSINESSPLANITEM                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBUSINESSPLANASSOCIATIONS                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTBUSINESSPLANITEMS                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECONNECTIONINVITATION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONNECTIONINVITATION                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONNECTIONINVITATIONS                       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ACCEPTCONNECTIONINVITATION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELCONNECTIONINVITATION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTCONNECTIONINVITATION                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONNECTIONPREFERENCES                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATECONNECTIONPREFERENCES                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONNECTION                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONNECTIONS                                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELCONNECTION                                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPARTNER                                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPARTNER                                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPARTNERS                                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_ASSOCIATEAWSTRAININGCERTIFICATIONEMAILDOMAIN    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELPROFILEUPDATETASK                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_DISASSOCIATEAWSTRAININGCERTIFICATIONEMAILDOMAIN = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETALLIANCELEADCONTACT                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROFILEUPDATETASK                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETPROFILEVISIBILITY                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUALIFICATIONSASSOCIATIONDETAILS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUALIFICATIONSASSOCIATIONTASK                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_GETQUALIFICATIONSDISASSOCIATIONTASK             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTALLIANCELEADCONTACT                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_PUTPROFILEVISIBILITY                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTPROFILEUPDATETASK                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTQUALIFICATIONSASSOCIATIONTASK              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private RETRYABLE_ERRORS_STARTQUALIFICATIONSDISASSOCIATIONTASK           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    # Returns your business plan settings for a catalog, including whether
    # you allow AWS to make changes to your business plans. If you have
    # never turned on AWS engagement in the catalog, `AllowAwsEngagement` is
    # `DISABLED`.
    json_operation get_business_plan_settings, "GetBusinessPlanSettings", ::AWS::PartnerCentralAccount::GetBusinessPlanSettingsRequest, ::AWS::PartnerCentralAccount::GetBusinessPlanSettingsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBUSINESSPLANSETTINGS}

    # Retrieves the current status and details of a verification process for
    # a partner account. This operation allows partners to check the
    # progress and results of business or registrant verification processes.
    json_operation get_verification, "GetVerification", ::AWS::PartnerCentralAccount::GetVerificationRequest, ::AWS::PartnerCentralAccount::GetVerificationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETVERIFICATION}

    # Lists all tags associated with a specific AWS Partner Central Account
    # resource.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PartnerCentralAccount::ListTagsForResourceRequest, ::AWS::PartnerCentralAccount::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE}

    # Updates your business plan settings for a catalog. To allow AWS to
    # make changes to your business plans in the catalog, set
    # `AllowAwsEngagement` to `ENABLED`. To stop allowing changes, set it to
    # `DISABLED`. The setting doesn't affect AWS access to view your plans.
    #
    # AWS can make changes only when your account also has the
    # `AWSServiceRoleForPartnerCentralAccount` service-linked role. This
    # operation doesn't create the role. For more information, see [Managing
    # service-linked roles for business
    # plans](https://docs.aws.amazon.com/partner-central/latest/getting-started/using-roles-for-partner-central-account.html)
    # in the *AWS Partner Central Getting Started Guide*.
    json_operation put_business_plan_settings, "PutBusinessPlanSettings", ::AWS::PartnerCentralAccount::PutBusinessPlanSettingsRequest, ::AWS::PartnerCentralAccount::PutBusinessPlanSettingsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTBUSINESSPLANSETTINGS},
      idempotency_token: true

    # Sends an email verification code to the specified email address for
    # account verification purposes.
    json_operation send_email_verification_code, "SendEmailVerificationCode", ::AWS::PartnerCentralAccount::SendEmailVerificationCodeRequest, ::AWS::PartnerCentralAccount::SendEmailVerificationCodeResponse,
      errors: [AccessDeniedException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDEMAILVERIFICATIONCODE}

    # Initiates a new verification process for a partner account. This
    # operation begins the verification workflow for either business
    # registration or individual registrant identity verification as
    # required by AWS Partner Central.
    json_operation start_verification, "StartVerification", ::AWS::PartnerCentralAccount::StartVerificationRequest, ::AWS::PartnerCentralAccount::StartVerificationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTVERIFICATION},
      idempotency_token: true

    # Adds or updates tags for a specified AWS Partner Central Account
    # resource.
    json_operation tag_resource, "TagResource", ::AWS::PartnerCentralAccount::TagResourceRequest, ::AWS::PartnerCentralAccount::TagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE}

    # Removes specified tags from an AWS Partner Central Account resource.
    json_operation untag_resource, "UntagResource", ::AWS::PartnerCentralAccount::UntagResourceRequest, ::AWS::PartnerCentralAccount::UntagResourceResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE}

    # Creates a business plan in `DRAFT` status. The UTC calendar year of
    # `EndedAt` is the plan year, and it must be the current year or the
    # next year. Plan names must be unique in your account for each catalog.
    # If you don't provide an `AnalysisDocument`, the plan starts with a
    # narrative template.
    #
    # The *Rate of business plans per account per year* quota limits how
    # many business plans you can create each year. For more information,
    # see [Quotas for the AWS Partner Central Account
    # API](https://docs.aws.amazon.com/partner-central/latest/developer-guide/account-quotas.html).
    # For more information about business plans, see [Working with business
    # plans](https://docs.aws.amazon.com/partner-central/latest/developer-guide/working-with-business-plans-api.html)
    # in the *AWS Partner Central Developer Guide*.
    json_operation create_business_plan, "CreateBusinessPlan", ::AWS::PartnerCentralAccount::CreateBusinessPlanRequest, ::AWS::PartnerCentralAccount::CreateBusinessPlanResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEBUSINESSPLAN},
      idempotency_token: true

    # Returns the details of a business plan. To get the plan's items,
    # attachments, and change history, call `ListBusinessPlanItems`,
    # `ListBusinessPlanAttachments`, and `ListBusinessPlanHistory`.
    json_operation get_business_plan, "GetBusinessPlan", ::AWS::PartnerCentralAccount::GetBusinessPlanRequest, ::AWS::PartnerCentralAccount::GetBusinessPlanResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETBUSINESSPLAN}

    # Updates a business plan and returns the updated plan. Only the fields
    # that you provide change. The plan must be in `DRAFT` or `ACTIVE`
    # status. If you change `EndedAt`, the new end date must be in the same
    # UTC calendar year as the current one.
    json_operation update_business_plan, "UpdateBusinessPlan", ::AWS::PartnerCentralAccount::UpdateBusinessPlanRequest, ::AWS::PartnerCentralAccount::UpdateBusinessPlanResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEBUSINESSPLAN}

    # Lists your business plans in a catalog, most recently updated first.
    # You can filter the results by status, name, location, and end date. If
    # the response includes `NextToken`, call the operation again with that
    # token to get the next page.
    json_operation list_business_plans, "ListBusinessPlans", ::AWS::PartnerCentralAccount::ListBusinessPlansRequest, ::AWS::PartnerCentralAccount::ListBusinessPlansResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBUSINESSPLANS}

    # Links an item in a business plan to an opportunity or a campaign in
    # AWS Partner Central. If the link already exists, the request succeeds
    # without changing anything. You can link items in a plan of any status,
    # and each item can have up to 20 associations.
    json_operation associate_business_plan, "AssociateBusinessPlan", ::AWS::PartnerCentralAccount::AssociateBusinessPlanRequest, ::AWS::PartnerCentralAccount::AssociateBusinessPlanResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEBUSINESSPLAN}

    # Cancels a business plan in `DRAFT`, `IN_REVIEW`, or `ACTIVE` status
    # and returns the canceled plan. You can't undo this action. Canceling
    # an `IN_REVIEW` plan also cancels its open submission task.
    json_operation cancel_business_plan, "CancelBusinessPlan", ::AWS::PartnerCentralAccount::CancelBusinessPlanRequest, ::AWS::PartnerCentralAccount::CancelBusinessPlanResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CANCELBUSINESSPLAN},
      idempotency_token: true

    # Cancels the open submission task of a business plan, which withdraws
    # the plan from review. The task status changes to `CANCELED`, and the
    # plan returns from `IN_REVIEW` to `DRAFT` status. You can cancel only
    # the plan's most recent submission task, and only while its status is
    # `IN_PROGRESS`.
    json_operation cancel_business_plan_submission_task, "CancelBusinessPlanSubmissionTask", ::AWS::PartnerCentralAccount::CancelBusinessPlanSubmissionTaskRequest, ::AWS::PartnerCentralAccount::CancelBusinessPlanSubmissionTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELBUSINESSPLANSUBMISSIONTASK},
      idempotency_token: true

    # Creates an item in a business plan. An item is a goal, key performance
    # indicator (KPI), initiative, or activity. The plan must be in `DRAFT`
    # or `ACTIVE` status.
    #
    # The item's `Detail` must follow the plan's item schema. To get the
    # schema, call `GetBusinessPlanItemSchema`. The *Items per business
    # plan* quota limits how many items a plan can contain. For more
    # information, see [Quotas for the AWS Partner Central Account
    # API](https://docs.aws.amazon.com/partner-central/latest/developer-guide/account-quotas.html).
    json_operation create_business_plan_item, "CreateBusinessPlanItem", ::AWS::PartnerCentralAccount::CreateBusinessPlanItemRequest, ::AWS::PartnerCentralAccount::CreateBusinessPlanItemResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEBUSINESSPLANITEM},
      idempotency_token: true

    # Deletes an attachment from a business plan and returns the details of
    # the deleted attachment. The plan must be in `DRAFT` or `ACTIVE`
    # status. You can't delete an attachment while an attachment import task
    # for it is in progress.
    json_operation delete_business_plan_attachment, "DeleteBusinessPlanAttachment", ::AWS::PartnerCentralAccount::DeleteBusinessPlanAttachmentRequest, ::AWS::PartnerCentralAccount::DeleteBusinessPlanAttachmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEBUSINESSPLANATTACHMENT},
      idempotency_token: true

    # Permanently deletes an item from a business plan. The plan must be in
    # `DRAFT` status.
    #
    # Before you delete an item, remove its child activities, contribution
    # links, and associations.
    #
    # To stop working on an item without deleting it, call
    # `UpdateBusinessPlanItem` and set its `Status` to `DROPPED`.
    json_operation delete_business_plan_item, "DeleteBusinessPlanItem", ::AWS::PartnerCentralAccount::DeleteBusinessPlanItemRequest, ::AWS::PartnerCentralAccount::DeleteBusinessPlanItemResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEBUSINESSPLANITEM}

    # Removes the link between an item in a business plan and an opportunity
    # or a campaign. If the link doesn't exist, the request succeeds without
    # changing anything.
    json_operation disassociate_business_plan, "DisassociateBusinessPlan", ::AWS::PartnerCentralAccount::DisassociateBusinessPlanRequest, ::AWS::PartnerCentralAccount::DisassociateBusinessPlanResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEBUSINESSPLAN}

    # Returns the details of an attachment in a business plan and a
    # presigned URL that you can use to download the file. You can get an
    # attachment only after its attachment import task succeeds.
    json_operation get_business_plan_attachment, "GetBusinessPlanAttachment", ::AWS::PartnerCentralAccount::GetBusinessPlanAttachmentRequest, ::AWS::PartnerCentralAccount::GetBusinessPlanAttachmentResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETBUSINESSPLANATTACHMENT}

    # Returns the details of an attachment import task. If the task status
    # is `FAILED`, `ErrorDetailList` describes why the file wasn't attached.
    json_operation get_business_plan_attachment_import_task, "GetBusinessPlanAttachmentImportTask", ::AWS::PartnerCentralAccount::GetBusinessPlanAttachmentImportTaskRequest, ::AWS::PartnerCentralAccount::GetBusinessPlanAttachmentImportTaskResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBUSINESSPLANATTACHMENTIMPORTTASK}

    # Returns the details of an item in a business plan, including its
    # `Detail`. You can get the items of a plan in any status.
    json_operation get_business_plan_item, "GetBusinessPlanItem", ::AWS::PartnerCentralAccount::GetBusinessPlanItemRequest, ::AWS::PartnerCentralAccount::GetBusinessPlanItemResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETBUSINESSPLANITEM}

    # Returns the JSON Schema (draft-07) that the items of a business plan
    # must follow. Use the schema to build the `Detail` of each item. A plan
    # keeps the schema that it was created with.
    json_operation get_business_plan_item_schema, "GetBusinessPlanItemSchema", ::AWS::PartnerCentralAccount::GetBusinessPlanItemSchemaRequest, ::AWS::PartnerCentralAccount::GetBusinessPlanItemSchemaResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBUSINESSPLANITEMSCHEMA}

    # Returns the details of a submission task. When AWS approves the plan,
    # the task status is `SUCCEEDED` and the plan status is `ACTIVE`. When
    # AWS asks for changes, the task status is `FAILED`, `ErrorDetailList`
    # contains the reason `REWORK_NEEDED`, and the plan returns to `DRAFT`
    # status.
    json_operation get_business_plan_submission_task, "GetBusinessPlanSubmissionTask", ::AWS::PartnerCentralAccount::GetBusinessPlanSubmissionTaskRequest, ::AWS::PartnerCentralAccount::GetBusinessPlanSubmissionTaskResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETBUSINESSPLANSUBMISSIONTASK}

    # Lists the attachment import tasks of a business plan, newest first. If
    # the response includes `NextToken`, call the operation again with that
    # token to get the next page.
    json_operation list_business_plan_attachment_import_tasks, "ListBusinessPlanAttachmentImportTasks", ::AWS::PartnerCentralAccount::ListBusinessPlanAttachmentImportTasksRequest, ::AWS::PartnerCentralAccount::ListBusinessPlanAttachmentImportTasksResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBUSINESSPLANATTACHMENTIMPORTTASKS}

    # Lists the attachments of a business plan in file name order. The list
    # includes only attachments whose import task succeeded.
    #
    # A page can contain fewer results than `MaxResults`, or none, while
    # more results remain. If the response includes `NextToken`, call the
    # operation again with that token to get the next page. To download a
    # file, call `GetBusinessPlanAttachment`.
    json_operation list_business_plan_attachments, "ListBusinessPlanAttachments", ::AWS::PartnerCentralAccount::ListBusinessPlanAttachmentsRequest, ::AWS::PartnerCentralAccount::ListBusinessPlanAttachmentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBUSINESSPLANATTACHMENTS}

    # Lists the change history of a business plan and its items, newest
    # first. Each entry lists the attributes that one change modified, and
    # whether you or AWS made the change. If the response includes
    # `NextToken`, call the operation again with that token to get the next
    # page.
    json_operation list_business_plan_history, "ListBusinessPlanHistory", ::AWS::PartnerCentralAccount::ListBusinessPlanHistoryRequest, ::AWS::PartnerCentralAccount::ListBusinessPlanHistoryResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTBUSINESSPLANHISTORY}

    # Lists the submission tasks of a business plan, newest first. The list
    # includes every time that the plan was submitted for review. If the
    # response includes `NextToken`, call the operation again with that
    # token to get the next page.
    json_operation list_business_plan_submission_tasks, "ListBusinessPlanSubmissionTasks", ::AWS::PartnerCentralAccount::ListBusinessPlanSubmissionTasksRequest, ::AWS::PartnerCentralAccount::ListBusinessPlanSubmissionTasksResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBUSINESSPLANSUBMISSIONTASKS}

    # Starts a task that attaches a file to a business plan. In `FileUrl`,
    # provide an HTTPS URL for the file. The plan must be in `DRAFT` or
    # `ACTIVE` status.
    #
    # The attachment's file name is the last segment of the URL path. If the
    # plan already has an attachment with that name, the new file replaces
    # it. To check whether the file was attached, call
    # `GetBusinessPlanAttachmentImportTask`. The *Attachments per business
    # plan* quota limits how many attachments a plan can contain, including
    # imports in progress. For more information, see [Quotas for the AWS
    # Partner Central Account
    # API](https://docs.aws.amazon.com/partner-central/latest/developer-guide/account-quotas.html).
    json_operation start_business_plan_attachment_import_task, "StartBusinessPlanAttachmentImportTask", ::AWS::PartnerCentralAccount::StartBusinessPlanAttachmentImportTaskRequest, ::AWS::PartnerCentralAccount::StartBusinessPlanAttachmentImportTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTBUSINESSPLANATTACHMENTIMPORTTASK},
      idempotency_token: true

    # Submits a business plan in `DRAFT` status for AWS review. The plan
    # status changes to `IN_REVIEW`, and the task status is `IN_PROGRESS`.
    # To get the result of the review, call `GetBusinessPlanSubmissionTask`.
    #
    # The plan must contain the content that its item schema requires. A
    # plan can have only one open submission task. For more information, see
    # [Working with business
    # plans](https://docs.aws.amazon.com/partner-central/latest/developer-guide/working-with-business-plans-api.html)
    # in the *AWS Partner Central Developer Guide*.
    json_operation start_business_plan_submission_task, "StartBusinessPlanSubmissionTask", ::AWS::PartnerCentralAccount::StartBusinessPlanSubmissionTaskRequest, ::AWS::PartnerCentralAccount::StartBusinessPlanSubmissionTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTBUSINESSPLANSUBMISSIONTASK},
      idempotency_token: true

    # Updates an item in a business plan and returns the updated item. Only
    # the fields that you provide change. `ContributesToItemIds` and
    # `Keywords` are exceptions: a list that you provide replaces the
    # current list. The plan must be in `DRAFT` or `ACTIVE` status, and you
    # can't change the item's `Type`.
    #
    # You must provide `Name` in every update, even one that changes only
    # the `Status`. To stop working on an item without deleting it, set its
    # `Status` to `DROPPED`.
    json_operation update_business_plan_item, "UpdateBusinessPlanItem", ::AWS::PartnerCentralAccount::UpdateBusinessPlanItemRequest, ::AWS::PartnerCentralAccount::UpdateBusinessPlanItemResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_UPDATEBUSINESSPLANITEM}

    # Lists the associations between your business plan items and
    # opportunities or campaigns, newest first. To narrow the results,
    # filter by plan, by associated resource, or by both. Without filters,
    # the operation lists the associations of all your plans in the catalog.
    # If the response includes `NextToken`, call the operation again with
    # that token to get the next page.
    json_operation list_business_plan_associations, "ListBusinessPlanAssociations", ::AWS::PartnerCentralAccount::ListBusinessPlanAssociationsRequest, ::AWS::PartnerCentralAccount::ListBusinessPlanAssociationsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTBUSINESSPLANASSOCIATIONS}

    # Lists business plan items, most recently updated first. To list the
    # items of one plan, provide `PlanIdentifier`. If you don't, the
    # operation lists the items of all your plans in the catalog. If the
    # response includes `NextToken`, call the operation again with that
    # token to get the next page.
    #
    # The filters match item fields such as `Type` and `Status`, not the
    # fields in an item's `Detail`. Use `ParentItemId` to list an
    # initiative's activities, `ContributionByItemId` to list the goals and
    # key performance indicators (KPIs) that an item contributes to, and
    # `ContributionToItemId` to list the items that contribute to a goal or
    # KPI.
    json_operation list_business_plan_items, "ListBusinessPlanItems", ::AWS::PartnerCentralAccount::ListBusinessPlanItemsRequest, ::AWS::PartnerCentralAccount::ListBusinessPlanItemsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTBUSINESSPLANITEMS}

    # Creates a new connection invitation to establish a partnership with
    # another organization.
    json_operation create_connection_invitation, "CreateConnectionInvitation", ::AWS::PartnerCentralAccount::CreateConnectionInvitationRequest, ::AWS::PartnerCentralAccount::CreateConnectionInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATECONNECTIONINVITATION},
      idempotency_token: true

    # Retrieves detailed information about a specific connection invitation.
    json_operation get_connection_invitation, "GetConnectionInvitation", ::AWS::PartnerCentralAccount::GetConnectionInvitationRequest, ::AWS::PartnerCentralAccount::GetConnectionInvitationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCONNECTIONINVITATION}

    # Lists connection invitations for the partner account, with optional
    # filtering by status, type, and other criteria.
    json_operation list_connection_invitations, "ListConnectionInvitations", ::AWS::PartnerCentralAccount::ListConnectionInvitationsRequest, ::AWS::PartnerCentralAccount::ListConnectionInvitationsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONNECTIONINVITATIONS}

    # Accepts a connection invitation from another partner, establishing a
    # formal partnership connection between the two parties.
    json_operation accept_connection_invitation, "AcceptConnectionInvitation", ::AWS::PartnerCentralAccount::AcceptConnectionInvitationRequest, ::AWS::PartnerCentralAccount::AcceptConnectionInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ACCEPTCONNECTIONINVITATION},
      idempotency_token: true

    # Cancels a pending connection invitation before it has been accepted or
    # rejected.
    json_operation cancel_connection_invitation, "CancelConnectionInvitation", ::AWS::PartnerCentralAccount::CancelConnectionInvitationRequest, ::AWS::PartnerCentralAccount::CancelConnectionInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CANCELCONNECTIONINVITATION},
      idempotency_token: true

    # Rejects a connection invitation from another partner, declining the
    # partnership request.
    json_operation reject_connection_invitation, "RejectConnectionInvitation", ::AWS::PartnerCentralAccount::RejectConnectionInvitationRequest, ::AWS::PartnerCentralAccount::RejectConnectionInvitationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_REJECTCONNECTIONINVITATION},
      idempotency_token: true

    # Retrieves the connection preferences for a partner account, including
    # access settings and exclusions.
    json_operation get_connection_preferences, "GetConnectionPreferences", ::AWS::PartnerCentralAccount::GetConnectionPreferencesRequest, ::AWS::PartnerCentralAccount::GetConnectionPreferencesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONNECTIONPREFERENCES}

    # Updates the connection preferences for a partner account, modifying
    # access settings and exclusions.
    json_operation update_connection_preferences, "UpdateConnectionPreferences", ::AWS::PartnerCentralAccount::UpdateConnectionPreferencesRequest, ::AWS::PartnerCentralAccount::UpdateConnectionPreferencesResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATECONNECTIONPREFERENCES}

    # Retrieves detailed information about a specific connection between
    # partners.
    json_operation get_connection, "GetConnection", ::AWS::PartnerCentralAccount::GetConnectionRequest, ::AWS::PartnerCentralAccount::GetConnectionResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETCONNECTION}

    # Lists active connections for the partner account, with optional
    # filtering by connection type and participant.
    json_operation list_connections, "ListConnections", ::AWS::PartnerCentralAccount::ListConnectionsRequest, ::AWS::PartnerCentralAccount::ListConnectionsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONNECTIONS}

    # Cancels an existing connection between partners, terminating the
    # partnership relationship.
    json_operation cancel_connection, "CancelConnection", ::AWS::PartnerCentralAccount::CancelConnectionRequest, ::AWS::PartnerCentralAccount::CancelConnectionResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CANCELCONNECTION},
      idempotency_token: true

    # Creates a new partner account in the AWS Partner Network with the
    # specified details and configuration.
    json_operation create_partner, "CreatePartner", ::AWS::PartnerCentralAccount::CreatePartnerRequest, ::AWS::PartnerCentralAccount::CreatePartnerResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEPARTNER},
      idempotency_token: true

    # Retrieves detailed information about a specific partner account.
    json_operation get_partner, "GetPartner", ::AWS::PartnerCentralAccount::GetPartnerRequest, ::AWS::PartnerCentralAccount::GetPartnerResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETPARTNER}

    # Lists partner accounts in the catalog, providing a summary view of all
    # partners.
    json_operation list_partners, "ListPartners", ::AWS::PartnerCentralAccount::ListPartnersRequest, ::AWS::PartnerCentralAccount::ListPartnersResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPARTNERS}

    # Associates an email domain with AWS training and certification for the
    # partner account, enabling automatic verification of employee
    # certifications.
    json_operation associate_aws_training_certification_email_domain, "AssociateAwsTrainingCertificationEmailDomain", ::AWS::PartnerCentralAccount::AssociateAwsTrainingCertificationEmailDomainRequest, ::AWS::PartnerCentralAccount::AssociateAwsTrainingCertificationEmailDomainResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ASSOCIATEAWSTRAININGCERTIFICATIONEMAILDOMAIN},
      idempotency_token: true

    # Cancels an in-progress profile update task, stopping any pending
    # changes to the partner profile.
    json_operation cancel_profile_update_task, "CancelProfileUpdateTask", ::AWS::PartnerCentralAccount::CancelProfileUpdateTaskRequest, ::AWS::PartnerCentralAccount::CancelProfileUpdateTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELPROFILEUPDATETASK},
      idempotency_token: true

    # Removes the association between an email domain and AWS training and
    # certification for the partner account.
    json_operation disassociate_aws_training_certification_email_domain, "DisassociateAwsTrainingCertificationEmailDomain", ::AWS::PartnerCentralAccount::DisassociateAwsTrainingCertificationEmailDomainRequest, ::AWS::PartnerCentralAccount::DisassociateAwsTrainingCertificationEmailDomainResponse,
      errors: [AccessDeniedException, ConflictException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISASSOCIATEAWSTRAININGCERTIFICATIONEMAILDOMAIN},
      idempotency_token: true

    # Retrieves the alliance lead contact information for a partner account.
    json_operation get_alliance_lead_contact, "GetAllianceLeadContact", ::AWS::PartnerCentralAccount::GetAllianceLeadContactRequest, ::AWS::PartnerCentralAccount::GetAllianceLeadContactResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETALLIANCELEADCONTACT}

    # Retrieves information about a specific profile update task.
    json_operation get_profile_update_task, "GetProfileUpdateTask", ::AWS::PartnerCentralAccount::GetProfileUpdateTaskRequest, ::AWS::PartnerCentralAccount::GetProfileUpdateTaskResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROFILEUPDATETASK}

    # Retrieves the visibility settings for a partner profile, determining
    # who can see the profile information.
    json_operation get_profile_visibility, "GetProfileVisibility", ::AWS::PartnerCentralAccount::GetProfileVisibilityRequest, ::AWS::PartnerCentralAccount::GetProfileVisibilityResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPROFILEVISIBILITY}

    # Returns your current qualifications association status, the primary
    # partner, and the full list of partners associated under the primary
    # partner.
    json_operation get_qualifications_association_details, "GetQualificationsAssociationDetails", ::AWS::PartnerCentralAccount::GetQualificationsAssociationDetailsRequest, ::AWS::PartnerCentralAccount::GetQualificationsAssociationDetailsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUALIFICATIONSASSOCIATIONDETAILS}

    # Retrieves the status and details of the most recent qualifications
    # association task for your partner account. Use this operation to poll
    # the progress of an association task initiated by
    # `StartQualificationsAssociationTask`.
    json_operation get_qualifications_association_task, "GetQualificationsAssociationTask", ::AWS::PartnerCentralAccount::GetQualificationsAssociationTaskRequest, ::AWS::PartnerCentralAccount::GetQualificationsAssociationTaskResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUALIFICATIONSASSOCIATIONTASK}

    # Retrieves the status and details of the most recent qualifications
    # disassociation task for your partner account. Use this operation to
    # poll the progress of a disassociation task initiated by
    # `StartQualificationsDisassociationTask`.
    json_operation get_qualifications_disassociation_task, "GetQualificationsDisassociationTask", ::AWS::PartnerCentralAccount::GetQualificationsDisassociationTaskRequest, ::AWS::PartnerCentralAccount::GetQualificationsDisassociationTaskResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETQUALIFICATIONSDISASSOCIATIONTASK}

    # Creates or updates the alliance lead contact information for a partner
    # account.
    json_operation put_alliance_lead_contact, "PutAllianceLeadContact", ::AWS::PartnerCentralAccount::PutAllianceLeadContactRequest, ::AWS::PartnerCentralAccount::PutAllianceLeadContactResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_PUTALLIANCELEADCONTACT}

    # Sets the visibility level for a partner profile, controlling who can
    # view the profile information.
    json_operation put_profile_visibility, "PutProfileVisibility", ::AWS::PartnerCentralAccount::PutProfileVisibilityRequest, ::AWS::PartnerCentralAccount::PutProfileVisibilityResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTPROFILEVISIBILITY}

    # Initiates a profile update task to modify partner profile information
    # asynchronously.
    json_operation start_profile_update_task, "StartProfileUpdateTask", ::AWS::PartnerCentralAccount::StartProfileUpdateTaskRequest, ::AWS::PartnerCentralAccount::StartProfileUpdateTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTPROFILEUPDATETASK},
      idempotency_token: true

    # Initiates an asynchronous task to associate your partner
    # qualifications with a primary account. You must be a subsidiary of the
    # primary account with an active subsidiary connection. Use
    # `GetQualificationsAssociationTask` to monitor task progress.
    json_operation start_qualifications_association_task, "StartQualificationsAssociationTask", ::AWS::PartnerCentralAccount::StartQualificationsAssociationTaskRequest, ::AWS::PartnerCentralAccount::StartQualificationsAssociationTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTQUALIFICATIONSASSOCIATIONTASK},
      idempotency_token: true

    # Initiates an asynchronous task to disassociate your partner
    # qualifications from a primary account. You must currently be
    # associated and cannot disassociate if you are the primary partner. Use
    # `GetQualificationsDisassociationTask` to monitor task progress.
    json_operation start_qualifications_disassociation_task, "StartQualificationsDisassociationTask", ::AWS::PartnerCentralAccount::StartQualificationsDisassociationTaskRequest, ::AWS::PartnerCentralAccount::StartQualificationsDisassociationTaskResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTQUALIFICATIONSDISASSOCIATIONTASK},
      idempotency_token: true

    def list_business_plans_pages(input : ListBusinessPlansRequest) : ::Iterator(ListBusinessPlansResponse)
      Paginators::ListBusinessPlans.new(self, input)
    end

    define_kwargs_overload(:list_business_plans_pages, ListBusinessPlansRequest, ::Iterator(ListBusinessPlansResponse))

    def list_business_plans_each_item(input : ListBusinessPlansRequest) : ::Iterator(BusinessPlanSummary)
      list_business_plans_pages(input).flat_map do |page|
        page.business_plan_summary_list || ::Array(BusinessPlanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_business_plans_each_item, ListBusinessPlansRequest, ::Iterator(BusinessPlanSummary))

    def list_business_plan_attachment_import_tasks_pages(input : ListBusinessPlanAttachmentImportTasksRequest) : ::Iterator(ListBusinessPlanAttachmentImportTasksResponse)
      Paginators::ListBusinessPlanAttachmentImportTasks.new(self, input)
    end

    define_kwargs_overload(:list_business_plan_attachment_import_tasks_pages, ListBusinessPlanAttachmentImportTasksRequest, ::Iterator(ListBusinessPlanAttachmentImportTasksResponse))

    def list_business_plan_attachment_import_tasks_each_item(input : ListBusinessPlanAttachmentImportTasksRequest) : ::Iterator(BusinessPlanAttachmentImportTask)
      list_business_plan_attachment_import_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(BusinessPlanAttachmentImportTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_business_plan_attachment_import_tasks_each_item, ListBusinessPlanAttachmentImportTasksRequest, ::Iterator(BusinessPlanAttachmentImportTask))

    def list_business_plan_attachments_pages(input : ListBusinessPlanAttachmentsRequest) : ::Iterator(ListBusinessPlanAttachmentsResponse)
      Paginators::ListBusinessPlanAttachments.new(self, input)
    end

    define_kwargs_overload(:list_business_plan_attachments_pages, ListBusinessPlanAttachmentsRequest, ::Iterator(ListBusinessPlanAttachmentsResponse))

    def list_business_plan_attachments_each_item(input : ListBusinessPlanAttachmentsRequest) : ::Iterator(AttachmentSummary)
      list_business_plan_attachments_pages(input).flat_map do |page|
        page.attachment_summary_list || ::Array(AttachmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_business_plan_attachments_each_item, ListBusinessPlanAttachmentsRequest, ::Iterator(AttachmentSummary))

    def list_business_plan_history_pages(input : ListBusinessPlanHistoryRequest) : ::Iterator(ListBusinessPlanHistoryResponse)
      Paginators::ListBusinessPlanHistory.new(self, input)
    end

    define_kwargs_overload(:list_business_plan_history_pages, ListBusinessPlanHistoryRequest, ::Iterator(ListBusinessPlanHistoryResponse))

    def list_business_plan_history_each_item(input : ListBusinessPlanHistoryRequest) : ::Iterator(BusinessPlanHistoryEntry)
      list_business_plan_history_pages(input).flat_map do |page|
        page.entries || ::Array(BusinessPlanHistoryEntry?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_business_plan_history_each_item, ListBusinessPlanHistoryRequest, ::Iterator(BusinessPlanHistoryEntry))

    def list_business_plan_submission_tasks_pages(input : ListBusinessPlanSubmissionTasksRequest) : ::Iterator(ListBusinessPlanSubmissionTasksResponse)
      Paginators::ListBusinessPlanSubmissionTasks.new(self, input)
    end

    define_kwargs_overload(:list_business_plan_submission_tasks_pages, ListBusinessPlanSubmissionTasksRequest, ::Iterator(ListBusinessPlanSubmissionTasksResponse))

    def list_business_plan_submission_tasks_each_item(input : ListBusinessPlanSubmissionTasksRequest) : ::Iterator(BusinessPlanSubmissionTask)
      list_business_plan_submission_tasks_pages(input).flat_map do |page|
        page.tasks || ::Array(BusinessPlanSubmissionTask?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_business_plan_submission_tasks_each_item, ListBusinessPlanSubmissionTasksRequest, ::Iterator(BusinessPlanSubmissionTask))

    def list_business_plan_associations_pages(input : ListBusinessPlanAssociationsRequest) : ::Iterator(ListBusinessPlanAssociationsResponse)
      Paginators::ListBusinessPlanAssociations.new(self, input)
    end

    define_kwargs_overload(:list_business_plan_associations_pages, ListBusinessPlanAssociationsRequest, ::Iterator(ListBusinessPlanAssociationsResponse))

    def list_business_plan_associations_each_item(input : ListBusinessPlanAssociationsRequest) : ::Iterator(AssociationSummary)
      list_business_plan_associations_pages(input).flat_map do |page|
        page.associations || ::Array(AssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_business_plan_associations_each_item, ListBusinessPlanAssociationsRequest, ::Iterator(AssociationSummary))

    def list_business_plan_items_pages(input : ListBusinessPlanItemsRequest) : ::Iterator(ListBusinessPlanItemsResponse)
      Paginators::ListBusinessPlanItems.new(self, input)
    end

    define_kwargs_overload(:list_business_plan_items_pages, ListBusinessPlanItemsRequest, ::Iterator(ListBusinessPlanItemsResponse))

    def list_business_plan_items_each_item(input : ListBusinessPlanItemsRequest) : ::Iterator(BusinessPlanItemSummary)
      list_business_plan_items_pages(input).flat_map do |page|
        page.business_plan_item_summary_list || ::Array(BusinessPlanItemSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_business_plan_items_each_item, ListBusinessPlanItemsRequest, ::Iterator(BusinessPlanItemSummary))

    def list_connection_invitations_pages(input : ListConnectionInvitationsRequest) : ::Iterator(ListConnectionInvitationsResponse)
      Paginators::ListConnectionInvitations.new(self, input)
    end

    define_kwargs_overload(:list_connection_invitations_pages, ListConnectionInvitationsRequest, ::Iterator(ListConnectionInvitationsResponse))

    def list_connection_invitations_each_item(input : ListConnectionInvitationsRequest) : ::Iterator(ConnectionInvitationSummary)
      list_connection_invitations_pages(input).flat_map do |page|
        page.connection_invitation_summaries || ::Array(ConnectionInvitationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connection_invitations_each_item, ListConnectionInvitationsRequest, ::Iterator(ConnectionInvitationSummary))

    def list_connections_pages(input : ListConnectionsRequest) : ::Iterator(ListConnectionsResponse)
      Paginators::ListConnections.new(self, input)
    end

    define_kwargs_overload(:list_connections_pages, ListConnectionsRequest, ::Iterator(ListConnectionsResponse))

    def list_connections_each_item(input : ListConnectionsRequest) : ::Iterator(ConnectionSummary)
      list_connections_pages(input).flat_map do |page|
        page.connection_summaries || ::Array(ConnectionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connections_each_item, ListConnectionsRequest, ::Iterator(ConnectionSummary))

    def list_partners_pages(input : ListPartnersRequest) : ::Iterator(ListPartnersResponse)
      Paginators::ListPartners.new(self, input)
    end

    define_kwargs_overload(:list_partners_pages, ListPartnersRequest, ::Iterator(ListPartnersResponse))

    def list_partners_each_item(input : ListPartnersRequest) : ::Iterator(PartnerSummary)
      list_partners_pages(input).flat_map do |page|
        page.partner_summary_list || ::Array(PartnerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_partners_each_item, ListPartnersRequest, ::Iterator(PartnerSummary))
    OPERATIONS = {
      {name: :get_business_plan_settings, input: GetBusinessPlanSettingsRequest, output: GetBusinessPlanSettingsResponse, kind: :request},
      {name: :get_verification, input: GetVerificationRequest, output: GetVerificationResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_business_plan_settings, input: PutBusinessPlanSettingsRequest, output: PutBusinessPlanSettingsResponse, kind: :request},
      {name: :send_email_verification_code, input: SendEmailVerificationCodeRequest, output: SendEmailVerificationCodeResponse, kind: :request},
      {name: :start_verification, input: StartVerificationRequest, output: StartVerificationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_business_plan, input: CreateBusinessPlanRequest, output: CreateBusinessPlanResponse, kind: :request},
      {name: :get_business_plan, input: GetBusinessPlanRequest, output: GetBusinessPlanResponse, kind: :request},
      {name: :update_business_plan, input: UpdateBusinessPlanRequest, output: UpdateBusinessPlanResponse, kind: :request},
      {name: :list_business_plans, input: ListBusinessPlansRequest, output: ListBusinessPlansResponse, kind: :request},
      {name: :associate_business_plan, input: AssociateBusinessPlanRequest, output: AssociateBusinessPlanResponse, kind: :request},
      {name: :cancel_business_plan, input: CancelBusinessPlanRequest, output: CancelBusinessPlanResponse, kind: :request},
      {name: :cancel_business_plan_submission_task, input: CancelBusinessPlanSubmissionTaskRequest, output: CancelBusinessPlanSubmissionTaskResponse, kind: :request},
      {name: :create_business_plan_item, input: CreateBusinessPlanItemRequest, output: CreateBusinessPlanItemResponse, kind: :request},
      {name: :delete_business_plan_attachment, input: DeleteBusinessPlanAttachmentRequest, output: DeleteBusinessPlanAttachmentResponse, kind: :request},
      {name: :delete_business_plan_item, input: DeleteBusinessPlanItemRequest, output: DeleteBusinessPlanItemResponse, kind: :request},
      {name: :disassociate_business_plan, input: DisassociateBusinessPlanRequest, output: DisassociateBusinessPlanResponse, kind: :request},
      {name: :get_business_plan_attachment, input: GetBusinessPlanAttachmentRequest, output: GetBusinessPlanAttachmentResponse, kind: :request},
      {name: :get_business_plan_attachment_import_task, input: GetBusinessPlanAttachmentImportTaskRequest, output: GetBusinessPlanAttachmentImportTaskResponse, kind: :request},
      {name: :get_business_plan_item, input: GetBusinessPlanItemRequest, output: GetBusinessPlanItemResponse, kind: :request},
      {name: :get_business_plan_item_schema, input: GetBusinessPlanItemSchemaRequest, output: GetBusinessPlanItemSchemaResponse, kind: :request},
      {name: :get_business_plan_submission_task, input: GetBusinessPlanSubmissionTaskRequest, output: GetBusinessPlanSubmissionTaskResponse, kind: :request},
      {name: :list_business_plan_attachment_import_tasks, input: ListBusinessPlanAttachmentImportTasksRequest, output: ListBusinessPlanAttachmentImportTasksResponse, kind: :request},
      {name: :list_business_plan_attachments, input: ListBusinessPlanAttachmentsRequest, output: ListBusinessPlanAttachmentsResponse, kind: :request},
      {name: :list_business_plan_history, input: ListBusinessPlanHistoryRequest, output: ListBusinessPlanHistoryResponse, kind: :request},
      {name: :list_business_plan_submission_tasks, input: ListBusinessPlanSubmissionTasksRequest, output: ListBusinessPlanSubmissionTasksResponse, kind: :request},
      {name: :start_business_plan_attachment_import_task, input: StartBusinessPlanAttachmentImportTaskRequest, output: StartBusinessPlanAttachmentImportTaskResponse, kind: :request},
      {name: :start_business_plan_submission_task, input: StartBusinessPlanSubmissionTaskRequest, output: StartBusinessPlanSubmissionTaskResponse, kind: :request},
      {name: :update_business_plan_item, input: UpdateBusinessPlanItemRequest, output: UpdateBusinessPlanItemResponse, kind: :request},
      {name: :list_business_plan_associations, input: ListBusinessPlanAssociationsRequest, output: ListBusinessPlanAssociationsResponse, kind: :request},
      {name: :list_business_plan_items, input: ListBusinessPlanItemsRequest, output: ListBusinessPlanItemsResponse, kind: :request},
      {name: :create_connection_invitation, input: CreateConnectionInvitationRequest, output: CreateConnectionInvitationResponse, kind: :request},
      {name: :get_connection_invitation, input: GetConnectionInvitationRequest, output: GetConnectionInvitationResponse, kind: :request},
      {name: :list_connection_invitations, input: ListConnectionInvitationsRequest, output: ListConnectionInvitationsResponse, kind: :request},
      {name: :accept_connection_invitation, input: AcceptConnectionInvitationRequest, output: AcceptConnectionInvitationResponse, kind: :request},
      {name: :cancel_connection_invitation, input: CancelConnectionInvitationRequest, output: CancelConnectionInvitationResponse, kind: :request},
      {name: :reject_connection_invitation, input: RejectConnectionInvitationRequest, output: RejectConnectionInvitationResponse, kind: :request},
      {name: :get_connection_preferences, input: GetConnectionPreferencesRequest, output: GetConnectionPreferencesResponse, kind: :request},
      {name: :update_connection_preferences, input: UpdateConnectionPreferencesRequest, output: UpdateConnectionPreferencesResponse, kind: :request},
      {name: :get_connection, input: GetConnectionRequest, output: GetConnectionResponse, kind: :request},
      {name: :list_connections, input: ListConnectionsRequest, output: ListConnectionsResponse, kind: :request},
      {name: :cancel_connection, input: CancelConnectionRequest, output: CancelConnectionResponse, kind: :request},
      {name: :create_partner, input: CreatePartnerRequest, output: CreatePartnerResponse, kind: :request},
      {name: :get_partner, input: GetPartnerRequest, output: GetPartnerResponse, kind: :request},
      {name: :list_partners, input: ListPartnersRequest, output: ListPartnersResponse, kind: :request},
      {name: :associate_aws_training_certification_email_domain, input: AssociateAwsTrainingCertificationEmailDomainRequest, output: AssociateAwsTrainingCertificationEmailDomainResponse, kind: :request},
      {name: :cancel_profile_update_task, input: CancelProfileUpdateTaskRequest, output: CancelProfileUpdateTaskResponse, kind: :request},
      {name: :disassociate_aws_training_certification_email_domain, input: DisassociateAwsTrainingCertificationEmailDomainRequest, output: DisassociateAwsTrainingCertificationEmailDomainResponse, kind: :request},
      {name: :get_alliance_lead_contact, input: GetAllianceLeadContactRequest, output: GetAllianceLeadContactResponse, kind: :request},
      {name: :get_profile_update_task, input: GetProfileUpdateTaskRequest, output: GetProfileUpdateTaskResponse, kind: :request},
      {name: :get_profile_visibility, input: GetProfileVisibilityRequest, output: GetProfileVisibilityResponse, kind: :request},
      {name: :get_qualifications_association_details, input: GetQualificationsAssociationDetailsRequest, output: GetQualificationsAssociationDetailsResponse, kind: :request},
      {name: :get_qualifications_association_task, input: GetQualificationsAssociationTaskRequest, output: GetQualificationsAssociationTaskResponse, kind: :request},
      {name: :get_qualifications_disassociation_task, input: GetQualificationsDisassociationTaskRequest, output: GetQualificationsDisassociationTaskResponse, kind: :request},
      {name: :put_alliance_lead_contact, input: PutAllianceLeadContactRequest, output: PutAllianceLeadContactResponse, kind: :request},
      {name: :put_profile_visibility, input: PutProfileVisibilityRequest, output: PutProfileVisibilityResponse, kind: :request},
      {name: :start_profile_update_task, input: StartProfileUpdateTaskRequest, output: StartProfileUpdateTaskResponse, kind: :request},
      {name: :start_qualifications_association_task, input: StartQualificationsAssociationTaskRequest, output: StartQualificationsAssociationTaskResponse, kind: :request},
      {name: :start_qualifications_disassociation_task, input: StartQualificationsDisassociationTaskRequest, output: StartQualificationsDisassociationTaskResponse, kind: :request},
    }
  end
end
