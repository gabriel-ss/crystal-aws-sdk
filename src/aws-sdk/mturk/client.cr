require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MTurk
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("MTurkRequesterServiceV20170117", "mturk-requester", "1.1", config, sdk_id: "MTurk")
    end

    # The `AcceptQualificationRequest` operation approves a Worker's request
    # for a Qualification.
    #
    # Only the owner of the Qualification type can grant a Qualification
    # request for that	type.
    #
    # A successful request for the `AcceptQualificationRequest` operation
    # returns with no errors and an empty body.
    json_operation accept_qualification_request, "AcceptQualificationRequest", ::AWS::MTurk::AcceptQualificationRequestRequest, ::AWS::MTurk::AcceptQualificationRequestResponse,
      errors: [RequestError, ServiceFault]

    # The `ApproveAssignment` operation approves the results of a completed
    # assignment.
    #
    # Approving an assignment initiates two payments from the Requester's
    # Amazon.com account
    #
    # - The Worker who submitted the results is paid the reward specified in
    #   the HIT.
    # - Amazon Mechanical Turk fees are debited.
    #
    # If the Requester's account does not have adequate funds for these
    # payments, the call to ApproveAssignment returns an exception, and the
    # approval is not processed. You can include an optional feedback
    # message with the approval, which the Worker can see in the Status
    # section of the web site.
    #
    # You can also call this operation for assignments that were previous
    # rejected and approve them by explicitly overriding the previous
    # rejection. This only works on rejected assignments that were submitted
    # within the previous 30 days and only if the assignment's related HIT
    # has not been deleted.
    json_operation approve_assignment, "ApproveAssignment", ::AWS::MTurk::ApproveAssignmentRequest, ::AWS::MTurk::ApproveAssignmentResponse,
      errors: [RequestError, ServiceFault]

    # The `AssociateQualificationWithWorker` operation gives a Worker a
    # Qualification. `AssociateQualificationWithWorker` does not require
    # that the Worker submit a Qualification request. It gives the
    # Qualification directly to the Worker.
    #
    # You can only assign a Qualification of a Qualification type that you
    # created (using the `CreateQualificationType` operation).
    #
    # **Note:**
    #
    # Note: `AssociateQualificationWithWorker` does not affect any pending
    # Qualification requests for the Qualification by the Worker. If you
    # assign a Qualification to a Worker, then later grant a Qualification
    # request made by the Worker, the granting of the request may modify the
    # Qualification score. To resolve a pending Qualification request
    # without affecting the Qualification the Worker already has, reject the
    # request with the `RejectQualificationRequest` operation.
    json_operation associate_qualification_with_worker, "AssociateQualificationWithWorker", ::AWS::MTurk::AssociateQualificationWithWorkerRequest, ::AWS::MTurk::AssociateQualificationWithWorkerResponse,
      errors: [RequestError, ServiceFault]

    # The `CreateAdditionalAssignmentsForHIT` operation increases the
    # maximum number of assignments of an existing HIT.
    #
    # To extend the maximum number of assignments, specify the number of
    # additional assignments.
    #
    # **Note:**
    #
    # - HITs created with fewer than 10 assignments cannot be extended to
    #   have 10 or more assignments. Attempting to add assignments in a way
    #   that brings the total number of assignments for a HIT from fewer
    #   than 10 assignments to 10 or more assignments will result in an
    #   `AWS.MechanicalTurk.InvalidMaximumAssignmentsIncrease` exception.
    # - HITs that were created before July 22, 2015 cannot be extended.
    #   Attempting to extend HITs that were created before July 22, 2015
    #   will result in an `AWS.MechanicalTurk.HITTooOldForExtension`
    #   exception.
    json_operation create_additional_assignments_for_hit, "CreateAdditionalAssignmentsForHIT", ::AWS::MTurk::CreateAdditionalAssignmentsForHITRequest, ::AWS::MTurk::CreateAdditionalAssignmentsForHITResponse,
      errors: [RequestError, ServiceFault]

    # The `CreateHIT` operation creates a new Human Intelligence Task (HIT).
    # The new HIT is made available for Workers to find and accept on the
    # Amazon Mechanical Turk website.
    #
    # This operation allows you to specify a new HIT by passing in values
    # for the properties of the HIT, such as its title, reward amount and
    # number of assignments. When you pass these values to `CreateHIT`, a
    # new HIT is created for you, with a new `HITTypeID`. The HITTypeID can
    # be used to create additional HITs in the future without needing to
    # specify common parameters such as the title, description and reward
    # amount each time.
    #
    # An alternative way to create HITs is to first generate a HITTypeID
    # using the `CreateHITType` operation and then call the
    # `CreateHITWithHITType` operation. This is the recommended best
    # practice for Requesters who are creating large numbers of HITs.
    #
    # CreateHIT also supports several ways to provide question data: by
    # providing a value for the `Question` parameter that fully specifies
    # the contents of the HIT, or by providing a `HitLayoutId` and
    # associated `HitLayoutParameters`.
    #
    # **Note:**
    #
    # If a HIT is created with 10 or more maximum assignments, there is an
    # additional fee. For more information, see [Amazon Mechanical Turk
    # Pricing](https://requester.mturk.com/pricing).
    json_operation create_hit, "CreateHIT", ::AWS::MTurk::CreateHITRequest, ::AWS::MTurk::CreateHITResponse,
      errors: [RequestError, ServiceFault]

    # The `CreateHITType` operation creates a new HIT type. This operation
    # allows you to define a standard set of HIT properties to use when
    # creating HITs. If you register a HIT type with values that match an
    # existing HIT type, the HIT type ID of the existing type will be
    # returned.
    json_operation create_hit_type, "CreateHITType", ::AWS::MTurk::CreateHITTypeRequest, ::AWS::MTurk::CreateHITTypeResponse,
      errors: [RequestError, ServiceFault]

    # The `CreateHITWithHITType` operation creates a new Human Intelligence
    # Task (HIT) using an existing HITTypeID generated by the
    # `CreateHITType` operation.
    #
    # This is an alternative way to create HITs from the `CreateHIT`
    # operation. This is the recommended best practice for Requesters who
    # are creating large numbers of HITs.
    #
    # CreateHITWithHITType also supports several ways to provide question
    # data: by providing a value for the `Question` parameter that fully
    # specifies the contents of the HIT, or by providing a `HitLayoutId` and
    # associated `HitLayoutParameters`.
    #
    # **Note:**
    #
    # If a HIT is created with 10 or more maximum assignments, there is an
    # additional fee. For more information, see [Amazon Mechanical Turk
    # Pricing](https://requester.mturk.com/pricing).
    json_operation create_hit_with_hit_type, "CreateHITWithHITType", ::AWS::MTurk::CreateHITWithHITTypeRequest, ::AWS::MTurk::CreateHITWithHITTypeResponse,
      errors: [RequestError, ServiceFault]

    # The `CreateQualificationType` operation creates a new Qualification
    # type, which is represented by a `QualificationType` data structure.
    json_operation create_qualification_type, "CreateQualificationType", ::AWS::MTurk::CreateQualificationTypeRequest, ::AWS::MTurk::CreateQualificationTypeResponse,
      errors: [RequestError, ServiceFault]

    # The `CreateWorkerBlock` operation allows you to prevent a Worker from
    # working on your HITs. For example, you can block a Worker who is
    # producing poor quality work. You can block up to 100,000 Workers.
    json_operation create_worker_block, "CreateWorkerBlock", ::AWS::MTurk::CreateWorkerBlockRequest, ::AWS::MTurk::CreateWorkerBlockResponse,
      errors: [RequestError, ServiceFault]

    # The `DeleteHIT` operation is used to delete HIT that is no longer
    # needed. Only the Requester who created the HIT can delete it.
    #
    # You can only dispose of HITs that are in the `Reviewable` state, with
    # all of their submitted assignments already either approved or
    # rejected. If you call the DeleteHIT operation on a HIT that is not in
    # the `Reviewable` state (for example, that has not expired, or still
    # has active assignments), or on a HIT that is Reviewable but without
    # all of its submitted assignments already approved or rejected, the
    # service will return an error.
    #
    # **Note:**
    #
    # - HITs are automatically disposed of after 120 days.
    # - After you dispose of a HIT, you can no longer approve the HIT's
    #   rejected assignments.
    # - Disposed HITs are not returned in results for the ListHITs
    #   operation.
    # - Disposing HITs can improve the performance of operations such as
    #   ListReviewableHITs and ListHITs.
    json_operation delete_hit, "DeleteHIT", ::AWS::MTurk::DeleteHITRequest, ::AWS::MTurk::DeleteHITResponse,
      errors: [RequestError, ServiceFault]

    # The `DeleteQualificationType` deletes a Qualification type and deletes
    # any HIT types that are associated with the Qualification type.
    #
    # This operation does not revoke Qualifications already assigned to
    # Workers because the Qualifications might be needed for active HITs. If
    # there are any pending requests for the Qualification type, Amazon
    # Mechanical Turk rejects those requests. After you delete a
    # Qualification type, you can no longer use it to create HITs or HIT
    # types.
    #
    # **Note:**
    #
    # DeleteQualificationType must wait for all the HITs that use the
    # deleted Qualification type to be deleted before completing. It may
    # take up to 48 hours before DeleteQualificationType completes and the
    # unique name of the Qualification type is available for reuse with
    # CreateQualificationType.
    json_operation delete_qualification_type, "DeleteQualificationType", ::AWS::MTurk::DeleteQualificationTypeRequest, ::AWS::MTurk::DeleteQualificationTypeResponse,
      errors: [RequestError, ServiceFault]

    # The `DeleteWorkerBlock` operation allows you to reinstate a blocked
    # Worker to work on your HITs. This operation reverses the effects of
    # the CreateWorkerBlock operation. You need the Worker ID to use this
    # operation. If the Worker ID is missing or invalid, this operation
    # fails and returns the message “WorkerId is invalid.” If the
    # specified Worker is not blocked, this operation returns successfully.
    json_operation delete_worker_block, "DeleteWorkerBlock", ::AWS::MTurk::DeleteWorkerBlockRequest, ::AWS::MTurk::DeleteWorkerBlockResponse,
      errors: [RequestError, ServiceFault]

    # The 	`DisassociateQualificationFromWorker` revokes a previously
    # granted Qualification from a user.
    #
    # You can provide a text message explaining why the Qualification was
    # revoked. The user who had the Qualification can see this message.
    json_operation disassociate_qualification_from_worker, "DisassociateQualificationFromWorker", ::AWS::MTurk::DisassociateQualificationFromWorkerRequest, ::AWS::MTurk::DisassociateQualificationFromWorkerResponse,
      errors: [RequestError, ServiceFault]

    # The `GetAccountBalance` operation retrieves the Prepaid HITs balance
    # in your Amazon Mechanical Turk account if you are a Prepaid Requester.
    # Alternatively, this operation will retrieve the remaining available
    # AWS Billing usage if you have enabled AWS Billing. Note: If you have
    # enabled AWS Billing and still have a remaining Prepaid HITs balance,
    # this balance can be viewed on the My Account page in the Requester
    # console.
    json_operation get_account_balance, "GetAccountBalance", ::AWS::MTurk::GetAccountBalanceRequest, ::AWS::MTurk::GetAccountBalanceResponse,
      errors: [RequestError, ServiceFault]

    # The `GetAssignment` operation retrieves the details of the specified
    # Assignment.
    json_operation get_assignment, "GetAssignment", ::AWS::MTurk::GetAssignmentRequest, ::AWS::MTurk::GetAssignmentResponse,
      errors: [RequestError, ServiceFault]

    # The `GetFileUploadURL` operation generates and returns a temporary
    # URL. You use the temporary URL to retrieve a file uploaded by a Worker
    # as an answer to a FileUploadAnswer question for a HIT. The temporary
    # URL is generated the instant the GetFileUploadURL operation is called,
    # and is valid for 60 seconds. You can get a temporary file upload URL
    # any time until the HIT is disposed. After the HIT is disposed, any
    # uploaded files are deleted, and cannot be retrieved.
    #
    # Pending Deprecation on December 12, 2017. The Answer Specification
    # structure will no longer support the `FileUploadAnswer` element to be
    # used for the QuestionForm data structure. Instead, we recommend that
    # Requesters who want to create HITs asking Workers to upload files to
    # use Amazon S3.
    json_operation get_file_upload_url, "GetFileUploadURL", ::AWS::MTurk::GetFileUploadURLRequest, ::AWS::MTurk::GetFileUploadURLResponse,
      errors: [RequestError, ServiceFault]

    # The `GetHIT` operation retrieves the details of the specified HIT.
    json_operation get_hit, "GetHIT", ::AWS::MTurk::GetHITRequest, ::AWS::MTurk::GetHITResponse,
      errors: [RequestError, ServiceFault]

    # The `GetQualificationScore` operation returns the value of a Worker's
    # Qualification for a given Qualification type.
    #
    # To get a Worker's Qualification, you must know the Worker's ID. The
    # Worker's ID is included in the assignment data returned by the
    # `ListAssignmentsForHIT` operation.
    #
    # Only the owner of a Qualification type can query the value of a
    # Worker's Qualification of that type.
    json_operation get_qualification_score, "GetQualificationScore", ::AWS::MTurk::GetQualificationScoreRequest, ::AWS::MTurk::GetQualificationScoreResponse,
      errors: [RequestError, ServiceFault]

    # The `GetQualificationType`operation retrieves information about a
    # Qualification type using its ID.
    json_operation get_qualification_type, "GetQualificationType", ::AWS::MTurk::GetQualificationTypeRequest, ::AWS::MTurk::GetQualificationTypeResponse,
      errors: [RequestError, ServiceFault]

    # The `ListAssignmentsForHIT` operation retrieves completed assignments
    # for a HIT. You can use this operation to retrieve the results for a
    # HIT.
    #
    # You can get assignments for a HIT at any time, even if the HIT is not
    # yet Reviewable. If a HIT requested multiple assignments, and has
    # received some results but has not yet become Reviewable, you can still
    # retrieve the partial results with this operation.
    #
    # Use the AssignmentStatus parameter to control which set of assignments
    # for a HIT are returned. The ListAssignmentsForHIT operation can return
    # submitted assignments awaiting approval, or it can return assignments
    # that have already been approved or rejected. You can set
    # AssignmentStatus=Approved,Rejected to get assignments that have
    # already been approved and rejected together in one result set.
    #
    # Only the Requester who created the HIT can retrieve the assignments
    # for that HIT.
    #
    # Results are sorted and divided into numbered pages and the operation
    # returns a single page of results. You can use the parameters of the
    # operation to control sorting and pagination.
    json_operation list_assignments_for_hit, "ListAssignmentsForHIT", ::AWS::MTurk::ListAssignmentsForHITRequest, ::AWS::MTurk::ListAssignmentsForHITResponse,
      errors: [RequestError, ServiceFault]

    # The `ListBonusPayments` operation retrieves the amounts of bonuses you
    # have paid to Workers for a given HIT or assignment.
    json_operation list_bonus_payments, "ListBonusPayments", ::AWS::MTurk::ListBonusPaymentsRequest, ::AWS::MTurk::ListBonusPaymentsResponse,
      errors: [RequestError, ServiceFault]

    # The `ListHITs` operation returns all of a Requester's HITs. The
    # operation returns HITs of any status, except for HITs that have been
    # deleted of with the DeleteHIT operation or that have been
    # auto-deleted.
    json_operation list_hi_ts, "ListHITs", ::AWS::MTurk::ListHITsRequest, ::AWS::MTurk::ListHITsResponse,
      errors: [RequestError, ServiceFault]

    # The `ListHITsForQualificationType` operation returns the HITs that use
    # the given Qualification type for a Qualification requirement. The
    # operation returns HITs of any status, except for HITs that have been
    # deleted with the `DeleteHIT` operation or that have been auto-deleted.
    json_operation list_hi_ts_for_qualification_type, "ListHITsForQualificationType", ::AWS::MTurk::ListHITsForQualificationTypeRequest, ::AWS::MTurk::ListHITsForQualificationTypeResponse,
      errors: [RequestError, ServiceFault]

    # The `ListQualificationRequests` operation retrieves requests for
    # Qualifications of a particular Qualification type. The owner of the
    # Qualification type calls this operation to poll for pending requests,
    # and accepts them using the AcceptQualification operation.
    json_operation list_qualification_requests, "ListQualificationRequests", ::AWS::MTurk::ListQualificationRequestsRequest, ::AWS::MTurk::ListQualificationRequestsResponse,
      errors: [RequestError, ServiceFault]

    # The `ListQualificationTypes` operation returns a list of Qualification
    # types, filtered by an optional search term.
    json_operation list_qualification_types, "ListQualificationTypes", ::AWS::MTurk::ListQualificationTypesRequest, ::AWS::MTurk::ListQualificationTypesResponse,
      errors: [RequestError, ServiceFault]

    # The `ListReviewableHITs` operation retrieves the HITs with Status
    # equal to Reviewable or Status equal to Reviewing that belong to the
    # Requester calling the operation.
    json_operation list_reviewable_hi_ts, "ListReviewableHITs", ::AWS::MTurk::ListReviewableHITsRequest, ::AWS::MTurk::ListReviewableHITsResponse,
      errors: [RequestError, ServiceFault]

    # The `ListReviewPolicyResultsForHIT` operation retrieves the computed
    # results and the actions taken in the course of executing your Review
    # Policies for a given HIT. For information about how to specify Review
    # Policies when you call CreateHIT, see Review Policies. The
    # ListReviewPolicyResultsForHIT operation can return results for both
    # Assignment-level and HIT-level review results.
    json_operation list_review_policy_results_for_hit, "ListReviewPolicyResultsForHIT", ::AWS::MTurk::ListReviewPolicyResultsForHITRequest, ::AWS::MTurk::ListReviewPolicyResultsForHITResponse,
      errors: [RequestError, ServiceFault]

    # The `ListWorkersBlocks` operation retrieves a list of Workers who are
    # blocked from working on your HITs.
    json_operation list_worker_blocks, "ListWorkerBlocks", ::AWS::MTurk::ListWorkerBlocksRequest, ::AWS::MTurk::ListWorkerBlocksResponse,
      errors: [RequestError, ServiceFault]

    # The `ListWorkersWithQualificationType` operation returns all of the
    # Workers that have been associated with a given Qualification type.
    json_operation list_workers_with_qualification_type, "ListWorkersWithQualificationType", ::AWS::MTurk::ListWorkersWithQualificationTypeRequest, ::AWS::MTurk::ListWorkersWithQualificationTypeResponse,
      errors: [RequestError, ServiceFault]

    # The `NotifyWorkers` operation sends an email to one or more Workers
    # that you specify with the Worker ID. You can specify up to 100 Worker
    # IDs to send the same message with a single call to the NotifyWorkers
    # operation. The NotifyWorkers operation will send a notification email
    # to a Worker only if you have previously approved or rejected work from
    # the Worker.
    json_operation notify_workers, "NotifyWorkers", ::AWS::MTurk::NotifyWorkersRequest, ::AWS::MTurk::NotifyWorkersResponse,
      errors: [RequestError, ServiceFault]

    # The `RejectAssignment` operation rejects the results of a completed
    # assignment.
    #
    # You can include an optional feedback message with the rejection, which
    # the Worker can see in the Status section of the web site. When you
    # include a feedback message with the rejection, it helps the Worker
    # understand why the assignment was rejected, and can improve the
    # quality of the results the Worker submits in the future.
    #
    # Only the Requester who created the HIT can reject an assignment for
    # the HIT.
    json_operation reject_assignment, "RejectAssignment", ::AWS::MTurk::RejectAssignmentRequest, ::AWS::MTurk::RejectAssignmentResponse,
      errors: [RequestError, ServiceFault]

    # The `RejectQualificationRequest` operation rejects a user's request
    # for a Qualification.
    #
    # You can provide a text message explaining why the request was
    # rejected. The Worker who made the request can see this message.
    json_operation reject_qualification_request, "RejectQualificationRequest", ::AWS::MTurk::RejectQualificationRequestRequest, ::AWS::MTurk::RejectQualificationRequestResponse,
      errors: [RequestError, ServiceFault]

    # The `SendBonus` operation issues a payment of money from your account
    # to a Worker. This payment happens separately from the reward you pay
    # to the Worker when you approve the Worker's assignment. The SendBonus
    # operation requires the Worker's ID and the assignment ID as parameters
    # to initiate payment of the bonus. You must include a message that
    # explains the reason for the bonus payment, as the Worker may not be
    # expecting the payment. Amazon Mechanical Turk collects a fee for bonus
    # payments, similar to the HIT listing fee. This operation fails if your
    # account does not have enough funds to pay for both the bonus and the
    # fees.
    json_operation send_bonus, "SendBonus", ::AWS::MTurk::SendBonusRequest, ::AWS::MTurk::SendBonusResponse,
      errors: [RequestError, ServiceFault]

    # The `SendTestEventNotification` operation causes Amazon Mechanical
    # Turk to send a notification message as if a HIT event occurred,
    # according to the provided notification specification. This allows you
    # to test notifications without setting up notifications for a real HIT
    # type and trying to trigger them using the website. When you call this
    # operation, the service attempts to send the test notification
    # immediately.
    json_operation send_test_event_notification, "SendTestEventNotification", ::AWS::MTurk::SendTestEventNotificationRequest, ::AWS::MTurk::SendTestEventNotificationResponse,
      errors: [RequestError, ServiceFault]

    # The `UpdateExpirationForHIT` operation allows you update the
    # expiration time of a HIT. If you update it to a time in the past, the
    # HIT will be immediately expired.
    json_operation update_expiration_for_hit, "UpdateExpirationForHIT", ::AWS::MTurk::UpdateExpirationForHITRequest, ::AWS::MTurk::UpdateExpirationForHITResponse,
      errors: [RequestError, ServiceFault]

    # The `UpdateHITReviewStatus` operation updates the status of a HIT. If
    # the status is Reviewable, this operation can update the status to
    # Reviewing, or it can revert a Reviewing HIT back to the Reviewable
    # status.
    json_operation update_hit_review_status, "UpdateHITReviewStatus", ::AWS::MTurk::UpdateHITReviewStatusRequest, ::AWS::MTurk::UpdateHITReviewStatusResponse,
      errors: [RequestError, ServiceFault]

    # The `UpdateHITTypeOfHIT` operation allows you to change the HITType
    # properties of a HIT. This operation disassociates the HIT from its old
    # HITType properties and associates it with the new HITType properties.
    # The HIT takes on the properties of the new HITType in place of the old
    # ones.
    json_operation update_hit_type_of_hit, "UpdateHITTypeOfHIT", ::AWS::MTurk::UpdateHITTypeOfHITRequest, ::AWS::MTurk::UpdateHITTypeOfHITResponse,
      errors: [RequestError, ServiceFault]

    # The `UpdateNotificationSettings` operation creates, updates, disables
    # or re-enables notifications for a HIT type. If you call the
    # UpdateNotificationSettings operation for a HIT type that already has a
    # notification specification, the operation replaces the old
    # specification with a new one. You can call the
    # UpdateNotificationSettings operation to enable or disable
    # notifications for the HIT type, without having to modify the
    # notification specification itself by providing updates to the Active
    # status without specifying a new notification specification. To change
    # the Active status of a HIT type's notifications, the HIT type must
    # already have a notification specification, or one must be provided in
    # the same call to `UpdateNotificationSettings`.
    json_operation update_notification_settings, "UpdateNotificationSettings", ::AWS::MTurk::UpdateNotificationSettingsRequest, ::AWS::MTurk::UpdateNotificationSettingsResponse,
      errors: [RequestError, ServiceFault]

    # The `UpdateQualificationType` operation modifies the attributes of an
    # existing Qualification type, which is represented by a
    # QualificationType data structure. Only the owner of a Qualification
    # type can modify its attributes.
    #
    # Most attributes of a Qualification type can be changed after the type
    # has been created. However, the Name and Keywords fields cannot be
    # modified. The RetryDelayInSeconds parameter can be modified or added
    # to change the delay or to enable retries, but RetryDelayInSeconds
    # cannot be used to disable retries.
    #
    # You can use this operation to update the test for a Qualification
    # type. The test is updated based on the values specified for the Test,
    # TestDurationInSeconds and AnswerKey parameters. All three parameters
    # specify the updated test. If you are updating the test for a type, you
    # must specify the Test and TestDurationInSeconds parameters. The
    # AnswerKey parameter is optional; omitting it specifies that the
    # updated test does not have an answer key.
    #
    # If you omit the Test parameter, the test for the Qualification type is
    # unchanged. There is no way to remove a test from a Qualification type
    # that has one. If the type already has a test, you cannot update it to
    # be AutoGranted. If the Qualification type does not have a test and one
    # is provided by an update, the type will henceforth have a test.
    #
    # If you want to update the test duration or answer key for an existing
    # test without changing the questions, you must specify a Test parameter
    # with the original questions, along with the updated values.
    #
    # If you provide an updated Test but no AnswerKey, the new test will not
    # have an answer key. Requests for such Qualifications must be granted
    # manually.
    #
    # You can also update the AutoGranted and AutoGrantedValue attributes of
    # the Qualification type.
    json_operation update_qualification_type, "UpdateQualificationType", ::AWS::MTurk::UpdateQualificationTypeRequest, ::AWS::MTurk::UpdateQualificationTypeResponse,
      errors: [RequestError, ServiceFault]

    def list_assignments_for_hit_pages(input : ListAssignmentsForHITRequest) : ::Iterator(ListAssignmentsForHITResponse)
      Paginators::ListAssignmentsForHIT.new(self, input)
    end

    define_kwargs_overload(:list_assignments_for_hit_pages, ListAssignmentsForHITRequest, ::Iterator(ListAssignmentsForHITResponse))

    def list_assignments_for_hit_each_item(input : ListAssignmentsForHITRequest) : ::Iterator(Assignment)
      list_assignments_for_hit_pages(input).flat_map do |page|
        page.assignments || ::Array(Assignment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assignments_for_hit_each_item, ListAssignmentsForHITRequest, ::Iterator(Assignment))

    def list_bonus_payments_pages(input : ListBonusPaymentsRequest) : ::Iterator(ListBonusPaymentsResponse)
      Paginators::ListBonusPayments.new(self, input)
    end

    define_kwargs_overload(:list_bonus_payments_pages, ListBonusPaymentsRequest, ::Iterator(ListBonusPaymentsResponse))

    def list_bonus_payments_each_item(input : ListBonusPaymentsRequest) : ::Iterator(BonusPayment)
      list_bonus_payments_pages(input).flat_map do |page|
        page.bonus_payments || ::Array(BonusPayment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bonus_payments_each_item, ListBonusPaymentsRequest, ::Iterator(BonusPayment))

    def list_hi_ts_pages(input : ListHITsRequest) : ::Iterator(ListHITsResponse)
      Paginators::ListHITs.new(self, input)
    end

    define_kwargs_overload(:list_hi_ts_pages, ListHITsRequest, ::Iterator(ListHITsResponse))

    def list_hi_ts_each_item(input : ListHITsRequest) : ::Iterator(HIT)
      list_hi_ts_pages(input).flat_map do |page|
        page.hi_ts || ::Array(HIT?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hi_ts_each_item, ListHITsRequest, ::Iterator(HIT))

    def list_hi_ts_for_qualification_type_pages(input : ListHITsForQualificationTypeRequest) : ::Iterator(ListHITsForQualificationTypeResponse)
      Paginators::ListHITsForQualificationType.new(self, input)
    end

    define_kwargs_overload(:list_hi_ts_for_qualification_type_pages, ListHITsForQualificationTypeRequest, ::Iterator(ListHITsForQualificationTypeResponse))

    def list_hi_ts_for_qualification_type_each_item(input : ListHITsForQualificationTypeRequest) : ::Iterator(HIT)
      list_hi_ts_for_qualification_type_pages(input).flat_map do |page|
        page.hi_ts || ::Array(HIT?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hi_ts_for_qualification_type_each_item, ListHITsForQualificationTypeRequest, ::Iterator(HIT))

    def list_qualification_requests_pages(input : ListQualificationRequestsRequest) : ::Iterator(ListQualificationRequestsResponse)
      Paginators::ListQualificationRequests.new(self, input)
    end

    define_kwargs_overload(:list_qualification_requests_pages, ListQualificationRequestsRequest, ::Iterator(ListQualificationRequestsResponse))

    def list_qualification_requests_each_item(input : ListQualificationRequestsRequest) : ::Iterator(QualificationRequest)
      list_qualification_requests_pages(input).flat_map do |page|
        page.qualification_requests || ::Array(QualificationRequest?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_qualification_requests_each_item, ListQualificationRequestsRequest, ::Iterator(QualificationRequest))

    def list_qualification_types_pages(input : ListQualificationTypesRequest) : ::Iterator(ListQualificationTypesResponse)
      Paginators::ListQualificationTypes.new(self, input)
    end

    define_kwargs_overload(:list_qualification_types_pages, ListQualificationTypesRequest, ::Iterator(ListQualificationTypesResponse))

    def list_qualification_types_each_item(input : ListQualificationTypesRequest) : ::Iterator(QualificationType)
      list_qualification_types_pages(input).flat_map do |page|
        page.qualification_types || ::Array(QualificationType?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_qualification_types_each_item, ListQualificationTypesRequest, ::Iterator(QualificationType))

    def list_reviewable_hi_ts_pages(input : ListReviewableHITsRequest) : ::Iterator(ListReviewableHITsResponse)
      Paginators::ListReviewableHITs.new(self, input)
    end

    define_kwargs_overload(:list_reviewable_hi_ts_pages, ListReviewableHITsRequest, ::Iterator(ListReviewableHITsResponse))

    def list_reviewable_hi_ts_each_item(input : ListReviewableHITsRequest) : ::Iterator(HIT)
      list_reviewable_hi_ts_pages(input).flat_map do |page|
        page.hi_ts || ::Array(HIT?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_reviewable_hi_ts_each_item, ListReviewableHITsRequest, ::Iterator(HIT))

    def list_review_policy_results_for_hit_pages(input : ListReviewPolicyResultsForHITRequest) : ::Iterator(ListReviewPolicyResultsForHITResponse)
      Paginators::ListReviewPolicyResultsForHIT.new(self, input)
    end

    define_kwargs_overload(:list_review_policy_results_for_hit_pages, ListReviewPolicyResultsForHITRequest, ::Iterator(ListReviewPolicyResultsForHITResponse))

    def list_worker_blocks_pages(input : ListWorkerBlocksRequest) : ::Iterator(ListWorkerBlocksResponse)
      Paginators::ListWorkerBlocks.new(self, input)
    end

    define_kwargs_overload(:list_worker_blocks_pages, ListWorkerBlocksRequest, ::Iterator(ListWorkerBlocksResponse))

    def list_worker_blocks_each_item(input : ListWorkerBlocksRequest) : ::Iterator(WorkerBlock)
      list_worker_blocks_pages(input).flat_map do |page|
        page.worker_blocks || ::Array(WorkerBlock?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_worker_blocks_each_item, ListWorkerBlocksRequest, ::Iterator(WorkerBlock))

    def list_workers_with_qualification_type_pages(input : ListWorkersWithQualificationTypeRequest) : ::Iterator(ListWorkersWithQualificationTypeResponse)
      Paginators::ListWorkersWithQualificationType.new(self, input)
    end

    define_kwargs_overload(:list_workers_with_qualification_type_pages, ListWorkersWithQualificationTypeRequest, ::Iterator(ListWorkersWithQualificationTypeResponse))

    def list_workers_with_qualification_type_each_item(input : ListWorkersWithQualificationTypeRequest) : ::Iterator(Qualification)
      list_workers_with_qualification_type_pages(input).flat_map do |page|
        page.qualifications || ::Array(Qualification?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workers_with_qualification_type_each_item, ListWorkersWithQualificationTypeRequest, ::Iterator(Qualification))
    OPERATIONS = {
      {name: :accept_qualification_request, input: AcceptQualificationRequestRequest, output: AcceptQualificationRequestResponse, kind: :request},
      {name: :approve_assignment, input: ApproveAssignmentRequest, output: ApproveAssignmentResponse, kind: :request},
      {name: :associate_qualification_with_worker, input: AssociateQualificationWithWorkerRequest, output: AssociateQualificationWithWorkerResponse, kind: :request},
      {name: :create_additional_assignments_for_hit, input: CreateAdditionalAssignmentsForHITRequest, output: CreateAdditionalAssignmentsForHITResponse, kind: :request},
      {name: :create_hit, input: CreateHITRequest, output: CreateHITResponse, kind: :request},
      {name: :create_hit_type, input: CreateHITTypeRequest, output: CreateHITTypeResponse, kind: :request},
      {name: :create_hit_with_hit_type, input: CreateHITWithHITTypeRequest, output: CreateHITWithHITTypeResponse, kind: :request},
      {name: :create_qualification_type, input: CreateQualificationTypeRequest, output: CreateQualificationTypeResponse, kind: :request},
      {name: :create_worker_block, input: CreateWorkerBlockRequest, output: CreateWorkerBlockResponse, kind: :request},
      {name: :delete_hit, input: DeleteHITRequest, output: DeleteHITResponse, kind: :request},
      {name: :delete_qualification_type, input: DeleteQualificationTypeRequest, output: DeleteQualificationTypeResponse, kind: :request},
      {name: :delete_worker_block, input: DeleteWorkerBlockRequest, output: DeleteWorkerBlockResponse, kind: :request},
      {name: :disassociate_qualification_from_worker, input: DisassociateQualificationFromWorkerRequest, output: DisassociateQualificationFromWorkerResponse, kind: :request},
      {name: :get_account_balance, input: GetAccountBalanceRequest, output: GetAccountBalanceResponse, kind: :request},
      {name: :get_assignment, input: GetAssignmentRequest, output: GetAssignmentResponse, kind: :request},
      {name: :get_file_upload_url, input: GetFileUploadURLRequest, output: GetFileUploadURLResponse, kind: :request},
      {name: :get_hit, input: GetHITRequest, output: GetHITResponse, kind: :request},
      {name: :get_qualification_score, input: GetQualificationScoreRequest, output: GetQualificationScoreResponse, kind: :request},
      {name: :get_qualification_type, input: GetQualificationTypeRequest, output: GetQualificationTypeResponse, kind: :request},
      {name: :list_assignments_for_hit, input: ListAssignmentsForHITRequest, output: ListAssignmentsForHITResponse, kind: :request},
      {name: :list_bonus_payments, input: ListBonusPaymentsRequest, output: ListBonusPaymentsResponse, kind: :request},
      {name: :list_hi_ts, input: ListHITsRequest, output: ListHITsResponse, kind: :request},
      {name: :list_hi_ts_for_qualification_type, input: ListHITsForQualificationTypeRequest, output: ListHITsForQualificationTypeResponse, kind: :request},
      {name: :list_qualification_requests, input: ListQualificationRequestsRequest, output: ListQualificationRequestsResponse, kind: :request},
      {name: :list_qualification_types, input: ListQualificationTypesRequest, output: ListQualificationTypesResponse, kind: :request},
      {name: :list_reviewable_hi_ts, input: ListReviewableHITsRequest, output: ListReviewableHITsResponse, kind: :request},
      {name: :list_review_policy_results_for_hit, input: ListReviewPolicyResultsForHITRequest, output: ListReviewPolicyResultsForHITResponse, kind: :request},
      {name: :list_worker_blocks, input: ListWorkerBlocksRequest, output: ListWorkerBlocksResponse, kind: :request},
      {name: :list_workers_with_qualification_type, input: ListWorkersWithQualificationTypeRequest, output: ListWorkersWithQualificationTypeResponse, kind: :request},
      {name: :notify_workers, input: NotifyWorkersRequest, output: NotifyWorkersResponse, kind: :request},
      {name: :reject_assignment, input: RejectAssignmentRequest, output: RejectAssignmentResponse, kind: :request},
      {name: :reject_qualification_request, input: RejectQualificationRequestRequest, output: RejectQualificationRequestResponse, kind: :request},
      {name: :send_bonus, input: SendBonusRequest, output: SendBonusResponse, kind: :request},
      {name: :send_test_event_notification, input: SendTestEventNotificationRequest, output: SendTestEventNotificationResponse, kind: :request},
      {name: :update_expiration_for_hit, input: UpdateExpirationForHITRequest, output: UpdateExpirationForHITResponse, kind: :request},
      {name: :update_hit_review_status, input: UpdateHITReviewStatusRequest, output: UpdateHITReviewStatusResponse, kind: :request},
      {name: :update_hit_type_of_hit, input: UpdateHITTypeOfHITRequest, output: UpdateHITTypeOfHITResponse, kind: :request},
      {name: :update_notification_settings, input: UpdateNotificationSettingsRequest, output: UpdateNotificationSettingsResponse, kind: :request},
      {name: :update_qualification_type, input: UpdateQualificationTypeRequest, output: UpdateQualificationTypeResponse, kind: :request},
    }
  end
end
