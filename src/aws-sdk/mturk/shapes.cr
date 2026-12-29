require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MTurk
  class AcceptQualificationRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Qualification request, as returned by the
    # `GetQualificationRequests` operation.
    member qualification_request_id : ::String, "QualificationRequestId", required: true

    # The value of the Qualification. You can omit this value if you are
    # using the presence or absence of the Qualification as the basis for a
    # HIT requirement.
    member integer_value : ::Int32, "IntegerValue"

    define_shape_methods
  end

  class AcceptQualificationRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class ApproveAssignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the assignment. The assignment must correspond to a HIT
    # created by the Requester.
    member assignment_id : ::String, "AssignmentId", required: true

    # A message for the Worker, which the Worker can see in the Status
    # section of the web site.
    member requester_feedback : ::String, "RequesterFeedback"

    # A flag indicating that an assignment should be approved even if it was
    # previously rejected. Defaults to `False`.
    member override_rejection : ::Bool, "OverrideRejection"

    define_shape_methods
  end

  class ApproveAssignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The Assignment data structure represents a single assignment of a HIT to
  # a Worker. The assignment tracks the Worker's efforts to complete the
  # HIT, and contains the results for later retrieval.
  class Assignment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the assignment.
    member assignment_id : ::String, "AssignmentId"

    # The ID of the Worker who accepted the HIT.
    member worker_id : ::String, "WorkerId"

    # The ID of the HIT.
    member hit_id : ::String, "HITId"

    # The status of the assignment.
    member assignment_status : (AWS::MTurk::AssignmentStatus | ::String), "AssignmentStatus", converter: AWS::MTurk::Converters::AssignmentStatus

    # If results have been submitted, AutoApprovalTime is the date and time
    # the results of the assignment results are considered Approved
    # automatically if they have not already been explicitly approved or
    # rejected by the Requester. This value is derived from the
    # auto-approval delay specified by the Requester in the HIT. This value
    # is omitted from the assignment if the Worker has not yet submitted
    # results.
    member auto_approval_time : ::Time, "AutoApprovalTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the Worker accepted the assignment.
    member accept_time : ::Time, "AcceptTime", converter: AWS::JSON::EpochSecondsConverter

    # If the Worker has submitted results, SubmitTime is the date and time
    # the assignment was submitted. This value is omitted from the
    # assignment if the Worker has not yet submitted results.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    # If the Worker has submitted results and the Requester has approved the
    # results, ApprovalTime is the date and time the Requester approved the
    # results. This value is omitted from the assignment if the Requester
    # has not yet approved the results.
    member approval_time : ::Time, "ApprovalTime", converter: AWS::JSON::EpochSecondsConverter

    # If the Worker has submitted results and the Requester has rejected the
    # results, RejectionTime is the date and time the Requester rejected the
    # results.
    member rejection_time : ::Time, "RejectionTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of the deadline for the assignment. This value is
    # derived from the deadline specification for the HIT and the date and
    # time the Worker accepted the HIT.
    member deadline : ::Time, "Deadline", converter: AWS::JSON::EpochSecondsConverter

    # The Worker's answers submitted for the HIT contained in a
    # QuestionFormAnswers document, if the Worker provides an answer. If the
    # Worker does not provide any answers, Answer may contain a
    # QuestionFormAnswers document, or Answer may be empty.
    member answer : ::String, "Answer"

    # The feedback string included with the call to the ApproveAssignment
    # operation or the RejectAssignment operation, if the Requester approved
    # or rejected the assignment and specified feedback.
    member requester_feedback : ::String, "RequesterFeedback"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::AssignmentStatus, AssignmentStatus,
    {Submitted, "Submitted", ""},
    {Approved, "Approved", ""},
    {Rejected, "Rejected", ""},
  )

  class AssociateQualificationWithWorkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Qualification type to use for the assigned
    # Qualification.
    member qualification_type_id : ::String, "QualificationTypeId", required: true

    # **Required.**
    # The ID of the Worker to whom the Qualification is being assigned.
    # Worker IDs are included with submitted HIT assignments and
    # Qualification requests.
    member worker_id : ::String, "WorkerId", required: true

    # The value of the Qualification to assign.
    member integer_value : ::Int32, "IntegerValue"

    # Specifies whether to send a notification email message to the Worker
    # saying that the qualification was assigned to the Worker. Note: this
    # is true by default.
    member send_notification : ::Bool, "SendNotification"

    define_shape_methods
  end

  class AssociateQualificationWithWorkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An object representing a Bonus payment paid to a Worker.
  class BonusPayment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Worker to whom the bonus was paid.
    member worker_id : ::String, "WorkerId"

    member bonus_amount : ::String, "BonusAmount"

    # The ID of the assignment associated with this bonus payment.
    member assignment_id : ::String, "AssignmentId"

    # The Reason text given when the bonus was granted, if any.
    member reason : ::String, "Reason"

    # The date and time of when the bonus was granted.
    member grant_time : ::Time, "GrantTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::Comparator, Comparator,
    {LessThan, "LessThan", ""},
    {LessThanOrEqualTo, "LessThanOrEqualTo", ""},
    {GreaterThan, "GreaterThan", ""},
    {GreaterThanOrEqualTo, "GreaterThanOrEqualTo", ""},
    {EqualTo, "EqualTo", ""},
    {NotEqualTo, "NotEqualTo", ""},
    {Exists, "Exists", ""},
    {DoesNotExist, "DoesNotExist", ""},
    {In, "In", ""},
    {NotIn, "NotIn", ""},
  )

  class CreateAdditionalAssignmentsForHITRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the HIT to extend.
    member hit_id : ::String, "HITId", required: true

    # **Required.**
    # The number of additional assignments to request for this HIT.
    member number_of_additional_assignments : ::Int32, "NumberOfAdditionalAssignments", required: true

    # A unique identifier for this request, which allows you to retry the
    # call on error without extending the HIT multiple times. This is useful
    # in cases such as network timeouts where it is unclear whether or not
    # the call succeeded on the server. If the extend HIT already exists in
    # the system from a previous call using the same `UniqueRequestToken`,
    # subsequent calls will return an error with a message containing the
    # request ID.
    member unique_request_token : ::String, "UniqueRequestToken"

    define_shape_methods
  end

  class CreateAdditionalAssignmentsForHITResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateHITRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of times the HIT can be accepted and completed before the
    # HIT becomes unavailable.
    member max_assignments : ::Int32, "MaxAssignments"

    # The number of seconds after an assignment for the HIT has been
    # submitted, after which the assignment is considered Approved
    # automatically unless the Requester explicitly rejects it.
    member auto_approval_delay_in_seconds : ::Int64, "AutoApprovalDelayInSeconds"

    # **Required.**
    # An amount of time, in seconds, after which the HIT is no longer
    # available for users to accept. After the lifetime of the HIT elapses,
    # the HIT no longer appears in HIT searches, even if not all of the
    # assignments for the HIT have been accepted.
    member lifetime_in_seconds : ::Int64, "LifetimeInSeconds", required: true

    # **Required.**
    # The amount of time, in seconds, that a Worker has to complete the HIT
    # after accepting it. If a Worker does not complete the assignment
    # within the specified duration, the assignment is considered abandoned.
    # If the HIT is still active (that is, its lifetime has not elapsed),
    # the assignment becomes available for other users to find and accept.
    member assignment_duration_in_seconds : ::Int64, "AssignmentDurationInSeconds", required: true

    # **Required.**
    # The amount of money the Requester will pay a Worker for successfully
    # completing the HIT.
    member reward : ::String, "Reward", required: true

    # **Required.**
    # The title of the HIT. A title should be short and descriptive about
    # the kind of task the HIT contains. On the Amazon Mechanical Turk web
    # site, the HIT title appears in search results, and everywhere the HIT
    # is mentioned.
    member title : ::String, "Title", required: true

    # One or more words or phrases that describe the HIT, separated by
    # commas. These words are used in searches to find HITs.
    member keywords : ::String, "Keywords"

    # **Required.**
    # A general description of the HIT. A description includes detailed
    # information about the kind of task the HIT contains. On the Amazon
    # Mechanical Turk web site, the HIT description appears in the expanded
    # view of search results, and in the HIT and assignment screens. A good
    # description gives the user enough information to evaluate the HIT
    # before accepting it.
    member description : ::String, "Description", required: true

    # The data the person completing the HIT uses to produce the results.
    #
    # Constraints: Must be a QuestionForm data structure, an
    # ExternalQuestion data structure, or an HTMLQuestion data structure.
    # The XML question data must not be larger than 64 kilobytes (65,535
    # bytes) in size, including whitespace.
    #
    # Either a Question parameter or a HITLayoutId parameter must be
    # provided.
    member question : ::String, "Question"

    # An arbitrary data field. The RequesterAnnotation parameter lets your
    # application attach arbitrary data to the HIT for tracking purposes.
    # For example, this parameter could be an identifier internal to the
    # Requester's application that corresponds with the HIT.
    #
    # The RequesterAnnotation parameter for a HIT is only visible to the
    # Requester who created the HIT. It is not shown to the Worker, or any
    # other Requester.
    #
    # The RequesterAnnotation parameter may be different for each HIT you
    # submit. It does not affect how your HITs are grouped.
    member requester_annotation : ::String, "RequesterAnnotation"

    # Conditions that a Worker's Qualifications must meet in order to accept
    # the HIT. A HIT can have between zero and ten Qualification
    # requirements. All requirements must be met in order for a Worker to
    # accept the HIT. Additionally, other actions can be restricted using
    # the `ActionsGuarded` field on each `QualificationRequirement`
    # structure.
    member qualification_requirements : ::Array(AWS::MTurk::QualificationRequirement), "QualificationRequirements"

    # A unique identifier for this request which allows you to retry the
    # call on error without creating duplicate HITs. This is useful in cases
    # such as network timeouts where it is unclear whether or not the call
    # succeeded on the server. If the HIT already exists in the system from
    # a previous call using the same UniqueRequestToken, subsequent calls
    # will return a AWS.MechanicalTurk.HitAlreadyExists error with a message
    # containing the HITId.
    #
    # **Note:**
    #
    # Note: It is your responsibility to ensure uniqueness of the token. The
    # unique token expires after 24 hours. Subsequent calls using the same
    # UniqueRequestToken made after the 24 hour limit could create duplicate
    # HITs.
    member unique_request_token : ::String, "UniqueRequestToken"

    # The Assignment-level Review Policy applies to the assignments under
    # the HIT. You can specify for Mechanical Turk to take various actions
    # based on the policy.
    member assignment_review_policy : AWS::MTurk::ReviewPolicy, "AssignmentReviewPolicy"

    # The HIT-level Review Policy applies to the HIT. You can specify for
    # Mechanical Turk to take various actions based on the policy.
    member hit_review_policy : AWS::MTurk::ReviewPolicy, "HITReviewPolicy"

    # The HITLayoutId allows you to use a pre-existing HIT design with
    # placeholder values and create an additional HIT by providing those
    # values as HITLayoutParameters.
    #
    # Constraints: Either a Question parameter or a HITLayoutId parameter
    # must be provided.
    member hit_layout_id : ::String, "HITLayoutId"

    # If the HITLayoutId is provided, any placeholder values must be filled
    # in with values using the HITLayoutParameter structure. For more
    # information, see HITLayout.
    member hit_layout_parameters : ::Array(AWS::MTurk::HITLayoutParameter), "HITLayoutParameters"

    define_shape_methods
  end

  class CreateHITResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the newly created HIT data. For a description of the HIT data
    # structure as it appears in responses, see the HIT Data Structure
    # documentation.
    member hit : AWS::MTurk::HIT, "HIT"

    define_shape_methods
  end

  class CreateHITTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of seconds after an assignment for the HIT has been
    # submitted, after which the assignment is considered Approved
    # automatically unless the Requester explicitly rejects it.
    member auto_approval_delay_in_seconds : ::Int64, "AutoApprovalDelayInSeconds"

    # **Required.**
    # The amount of time, in seconds, that a Worker has to complete the HIT
    # after accepting it. If a Worker does not complete the assignment
    # within the specified duration, the assignment is considered abandoned.
    # If the HIT is still active (that is, its lifetime has not elapsed),
    # the assignment becomes available for other users to find and accept.
    member assignment_duration_in_seconds : ::Int64, "AssignmentDurationInSeconds", required: true

    # **Required.**
    # The amount of money the Requester will pay a Worker for successfully
    # completing the HIT.
    member reward : ::String, "Reward", required: true

    # **Required.**
    # The title of the HIT. A title should be short and descriptive about
    # the kind of task the HIT contains. On the Amazon Mechanical Turk web
    # site, the HIT title appears in search results, and everywhere the HIT
    # is mentioned.
    member title : ::String, "Title", required: true

    # One or more words or phrases that describe the HIT, separated by
    # commas. These words are used in searches to find HITs.
    member keywords : ::String, "Keywords"

    # **Required.**
    # A general description of the HIT. A description includes detailed
    # information about the kind of task the HIT contains. On the Amazon
    # Mechanical Turk web site, the HIT description appears in the expanded
    # view of search results, and in the HIT and assignment screens. A good
    # description gives the user enough information to evaluate the HIT
    # before accepting it.
    member description : ::String, "Description", required: true

    # Conditions that a Worker's Qualifications must meet in order to accept
    # the HIT. A HIT can have between zero and ten Qualification
    # requirements. All requirements must be met in order for a Worker to
    # accept the HIT. Additionally, other actions can be restricted using
    # the `ActionsGuarded` field on each `QualificationRequirement`
    # structure.
    member qualification_requirements : ::Array(AWS::MTurk::QualificationRequirement), "QualificationRequirements"

    define_shape_methods
  end

  class CreateHITTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the newly registered HIT type.
    member hit_type_id : ::String, "HITTypeId"

    define_shape_methods
  end

  class CreateHITWithHITTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HIT type ID you want to create this HIT with.
    member hit_type_id : ::String, "HITTypeId", required: true

    # The number of times the HIT can be accepted and completed before the
    # HIT becomes unavailable.
    member max_assignments : ::Int32, "MaxAssignments"

    # **Required.**
    # An amount of time, in seconds, after which the HIT is no longer
    # available for users to accept. After the lifetime of the HIT elapses,
    # the HIT no longer appears in HIT searches, even if not all of the
    # assignments for the HIT have been accepted.
    member lifetime_in_seconds : ::Int64, "LifetimeInSeconds", required: true

    # The data the person completing the HIT uses to produce the results.
    #
    # Constraints: Must be a QuestionForm data structure, an
    # ExternalQuestion data structure, or an HTMLQuestion data structure.
    # The XML question data must not be larger than 64 kilobytes (65,535
    # bytes) in size, including whitespace.
    #
    # Either a Question parameter or a HITLayoutId parameter must be
    # provided.
    member question : ::String, "Question"

    # An arbitrary data field. The RequesterAnnotation parameter lets your
    # application attach arbitrary data to the HIT for tracking purposes.
    # For example, this parameter could be an identifier internal to the
    # Requester's application that corresponds with the HIT.
    #
    # The RequesterAnnotation parameter for a HIT is only visible to the
    # Requester who created the HIT. It is not shown to the Worker, or any
    # other Requester.
    #
    # The RequesterAnnotation parameter may be different for each HIT you
    # submit. It does not affect how your HITs are grouped.
    member requester_annotation : ::String, "RequesterAnnotation"

    # A unique identifier for this request which allows you to retry the
    # call on error without creating duplicate HITs. This is useful in cases
    # such as network timeouts where it is unclear whether or not the call
    # succeeded on the server. If the HIT already exists in the system from
    # a previous call using the same UniqueRequestToken, subsequent calls
    # will return a AWS.MechanicalTurk.HitAlreadyExists error with a message
    # containing the HITId.
    #
    # **Note:**
    #
    # Note: It is your responsibility to ensure uniqueness of the token. The
    # unique token expires after 24 hours. Subsequent calls using the same
    # UniqueRequestToken made after the 24 hour limit could create duplicate
    # HITs.
    member unique_request_token : ::String, "UniqueRequestToken"

    # The Assignment-level Review Policy applies to the assignments under
    # the HIT. You can specify for Mechanical Turk to take various actions
    # based on the policy.
    member assignment_review_policy : AWS::MTurk::ReviewPolicy, "AssignmentReviewPolicy"

    # The HIT-level Review Policy applies to the HIT. You can specify for
    # Mechanical Turk to take various actions based on the policy.
    member hit_review_policy : AWS::MTurk::ReviewPolicy, "HITReviewPolicy"

    # The HITLayoutId allows you to use a pre-existing HIT design with
    # placeholder values and create an additional HIT by providing those
    # values as HITLayoutParameters.
    #
    # Constraints: Either a Question parameter or a HITLayoutId parameter
    # must be provided.
    member hit_layout_id : ::String, "HITLayoutId"

    # If the HITLayoutId is provided, any placeholder values must be filled
    # in with values using the HITLayoutParameter structure. For more
    # information, see HITLayout.
    member hit_layout_parameters : ::Array(AWS::MTurk::HITLayoutParameter), "HITLayoutParameters"

    define_shape_methods
  end

  class CreateHITWithHITTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the newly created HIT data. For a description of the HIT data
    # structure as it appears in responses, see the HIT Data Structure
    # documentation.
    member hit : AWS::MTurk::HIT, "HIT"

    define_shape_methods
  end

  class CreateQualificationTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name you give to the Qualification type. The type name is used to
    # represent the Qualification to Workers, and to find the type using a
    # Qualification type search. It must be unique across all of your
    # Qualification types.
    member name : ::String, "Name", required: true

    # One or more words or phrases that describe the Qualification type,
    # separated by commas. The keywords of a type make the type easier to
    # find during a search.
    member keywords : ::String, "Keywords"

    # **Required.**
    # A long description for the Qualification type. On the Amazon
    # Mechanical Turk website, the long description is displayed when a
    # Worker examines a Qualification type.
    member description : ::String, "Description", required: true

    # **Required.**
    # The initial status of the Qualification type.
    #
    # Constraints: Valid values are: Active | Inactive
    member qualification_type_status : (AWS::MTurk::QualificationTypeStatus | ::String), "QualificationTypeStatus", converter: AWS::MTurk::Converters::QualificationTypeStatus, required: true

    # The number of seconds that a Worker must wait after requesting a
    # Qualification of the Qualification type before the worker can retry
    # the Qualification request.
    #
    # Constraints: None. If not specified, retries are disabled and Workers
    # can request a Qualification of this type only once, even if the Worker
    # has not been granted the Qualification. It is not possible to disable
    # retries for a Qualification type after it has been created with
    # retries enabled. If you want to disable retries, you must delete
    # existing retry-enabled Qualification type and then create a new
    # Qualification type with retries disabled.
    member retry_delay_in_seconds : ::Int64, "RetryDelayInSeconds"

    # The questions for the Qualification test a Worker must answer
    # correctly to obtain a Qualification of this type. If this parameter is
    # specified, `TestDurationInSeconds` must also be specified.
    #
    # Constraints: Must not be longer than 65535 bytes. Must be a
    # QuestionForm data structure. This parameter cannot be specified if
    # AutoGranted is true.
    #
    # Constraints: None. If not specified, the Worker may request the
    # Qualification without answering any questions.
    member test : ::String, "Test"

    # The answers to the Qualification test specified in the Test parameter,
    # in the form of an AnswerKey data structure.
    #
    # Constraints: Must not be longer than 65535 bytes.
    #
    # Constraints: None. If not specified, you must process Qualification
    # requests manually.
    member answer_key : ::String, "AnswerKey"

    # The number of seconds the Worker has to complete the Qualification
    # test, starting from the time the Worker requests the Qualification.
    member test_duration_in_seconds : ::Int64, "TestDurationInSeconds"

    # Specifies whether requests for the Qualification type are granted
    # immediately, without prompting the Worker with a Qualification test.
    #
    # Constraints: If the Test parameter is specified, this parameter cannot
    # be true.
    member auto_granted : ::Bool, "AutoGranted"

    # The Qualification value to use for automatically granted
    # Qualifications. This parameter is used only if the AutoGranted
    # parameter is true.
    member auto_granted_value : ::Int32, "AutoGrantedValue"

    define_shape_methods
  end

  class CreateQualificationTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The created Qualification type, returned as a QualificationType data
    # structure.
    member qualification_type : AWS::MTurk::QualificationType, "QualificationType"

    define_shape_methods
  end

  class CreateWorkerBlockRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Worker to block.
    member worker_id : ::String, "WorkerId", required: true

    # **Required.**
    # A message explaining the reason for blocking the Worker. This
    # parameter enables you to keep track of your Workers. The Worker does
    # not see this message.
    member reason : ::String, "Reason", required: true

    define_shape_methods
  end

  class CreateWorkerBlockResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteHITRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the HIT to be deleted.
    member hit_id : ::String, "HITId", required: true

    define_shape_methods
  end

  class DeleteHITResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteQualificationTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the QualificationType to dispose.
    member qualification_type_id : ::String, "QualificationTypeId", required: true

    define_shape_methods
  end

  class DeleteQualificationTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWorkerBlockRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Worker to unblock.
    member worker_id : ::String, "WorkerId", required: true

    # A message that explains the reason for unblocking the Worker. The
    # Worker does not see this message.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  class DeleteWorkerBlockResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateQualificationFromWorkerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Worker who possesses the Qualification to be revoked.
    member worker_id : ::String, "WorkerId", required: true

    # **Required.**
    # The ID of the Qualification type of the Qualification to be revoked.
    member qualification_type_id : ::String, "QualificationTypeId", required: true

    # A text message that explains why the Qualification was revoked. The
    # user who had the Qualification sees this message.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  class DisassociateQualificationFromWorkerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::EventType, EventType,
    {AssignmentAccepted, "AssignmentAccepted", ""},
    {AssignmentAbandoned, "AssignmentAbandoned", ""},
    {AssignmentReturned, "AssignmentReturned", ""},
    {AssignmentSubmitted, "AssignmentSubmitted", ""},
    {AssignmentRejected, "AssignmentRejected", ""},
    {AssignmentApproved, "AssignmentApproved", ""},
    {HitCreated, "HITCreated", ""},
    {HitExpired, "HITExpired", ""},
    {HitReviewable, "HITReviewable", ""},
    {HitExtended, "HITExtended", ""},
    {HitDisposed, "HITDisposed", ""},
    {Ping, "Ping", ""},
  )

  class GetAccountBalanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetAccountBalanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member available_balance : ::String, "AvailableBalance"

    member on_hold_balance : ::String, "OnHoldBalance"

    define_shape_methods
  end

  class GetAssignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Assignment to be retrieved.
    member assignment_id : ::String, "AssignmentId", required: true

    define_shape_methods
  end

  class GetAssignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assignment. The response includes one Assignment element.
    member assignment : AWS::MTurk::Assignment, "Assignment"

    # The HIT associated with this assignment. The response includes one HIT
    # element.
    member hit : AWS::MTurk::HIT, "HIT"

    define_shape_methods
  end

  class GetFileUploadURLRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the assignment that contains the question with a
    # FileUploadAnswer.
    member assignment_id : ::String, "AssignmentId", required: true

    # **Required.**
    # The identifier of the question with a FileUploadAnswer, as specified
    # in the QuestionForm of the HIT.
    member question_identifier : ::String, "QuestionIdentifier", required: true

    define_shape_methods
  end

  class GetFileUploadURLResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A temporary URL for the file that the Worker uploaded for the answer.
    member file_upload_url : ::String, "FileUploadURL"

    define_shape_methods
  end

  class GetHITRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the HIT to be retrieved.
    member hit_id : ::String, "HITId", required: true

    define_shape_methods
  end

  class GetHITResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the requested HIT data.
    member hit : AWS::MTurk::HIT, "HIT"

    define_shape_methods
  end

  class GetQualificationScoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the QualificationType.
    member qualification_type_id : ::String, "QualificationTypeId", required: true

    # **Required.**
    # The ID of the Worker whose Qualification is being updated.
    member worker_id : ::String, "WorkerId", required: true

    define_shape_methods
  end

  class GetQualificationScoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Qualification data structure of the Qualification assigned to a
    # user, including the Qualification type and the value (score).
    member qualification : AWS::MTurk::Qualification, "Qualification"

    define_shape_methods
  end

  class GetQualificationTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the QualificationType.
    member qualification_type_id : ::String, "QualificationTypeId", required: true

    define_shape_methods
  end

  class GetQualificationTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The returned Qualification Type
    member qualification_type : AWS::MTurk::QualificationType, "QualificationType"

    define_shape_methods
  end

  # The HIT data structure represents a single HIT, including all the
  # information necessary for a Worker to accept and complete the HIT.
  class HIT
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the HIT.
    member hit_id : ::String, "HITId"

    # The ID of the HIT type of this HIT
    member hit_type_id : ::String, "HITTypeId"

    # The ID of the HIT Group of this HIT.
    member hit_group_id : ::String, "HITGroupId"

    # The ID of the HIT Layout of this HIT.
    member hit_layout_id : ::String, "HITLayoutId"

    # The date and time the HIT was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The title of the HIT.
    member title : ::String, "Title"

    # A general description of the HIT.
    member description : ::String, "Description"

    # The data the Worker completing the HIT uses produce the results. This
    # is either either a QuestionForm, HTMLQuestion or an ExternalQuestion
    # data structure.
    member question : ::String, "Question"

    # One or more words or phrases that describe the HIT, separated by
    # commas. Search terms similar to the keywords of a HIT are more likely
    # to have the HIT in the search results.
    member keywords : ::String, "Keywords"

    # The status of the HIT and its assignments. Valid Values are Assignable
    # | Unassignable | Reviewable | Reviewing | Disposed.
    member hit_status : (AWS::MTurk::HITStatus | ::String), "HITStatus", converter: AWS::MTurk::Converters::HITStatus

    # The number of times the HIT can be accepted and completed before the
    # HIT becomes unavailable.
    member max_assignments : ::Int32, "MaxAssignments"

    member reward : ::String, "Reward"

    # The amount of time, in seconds, after the Worker submits an assignment
    # for the HIT that the results are automatically approved by Amazon
    # Mechanical Turk. This is the amount of time the Requester has to
    # reject an assignment submitted by a Worker before the assignment is
    # auto-approved and the Worker is paid.
    member auto_approval_delay_in_seconds : ::Int64, "AutoApprovalDelayInSeconds"

    # The date and time the HIT expires.
    member expiration : ::Time, "Expiration", converter: AWS::JSON::EpochSecondsConverter

    # The length of time, in seconds, that a Worker has to complete the HIT
    # after accepting it.
    member assignment_duration_in_seconds : ::Int64, "AssignmentDurationInSeconds"

    # An arbitrary data field the Requester who created the HIT can use.
    # This field is visible only to the creator of the HIT.
    member requester_annotation : ::String, "RequesterAnnotation"

    # Conditions that a Worker's Qualifications must meet in order to accept
    # the HIT. A HIT can have between zero and ten Qualification
    # requirements. All requirements must be met in order for a Worker to
    # accept the HIT. Additionally, other actions can be restricted using
    # the `ActionsGuarded` field on each `QualificationRequirement`
    # structure.
    member qualification_requirements : ::Array(AWS::MTurk::QualificationRequirement), "QualificationRequirements"

    # Indicates the review status of the HIT. Valid Values are NotReviewed |
    # MarkedForReview | ReviewedAppropriate | ReviewedInappropriate.
    member hit_review_status : (AWS::MTurk::HITReviewStatus | ::String), "HITReviewStatus", converter: AWS::MTurk::Converters::HITReviewStatus

    # The number of assignments for this HIT that are being previewed or
    # have been accepted by Workers, but have not yet been submitted,
    # returned, or abandoned.
    member number_of_assignments_pending : ::Int32, "NumberOfAssignmentsPending"

    # The number of assignments for this HIT that are available for Workers
    # to accept.
    member number_of_assignments_available : ::Int32, "NumberOfAssignmentsAvailable"

    # The number of assignments for this HIT that have been approved or
    # rejected.
    member number_of_assignments_completed : ::Int32, "NumberOfAssignmentsCompleted"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::HITAccessActions, HITAccessActions,
    {Accept, "Accept", ""},
    {PreviewAndAccept, "PreviewAndAccept", ""},
    {DiscoverPreviewAndAccept, "DiscoverPreviewAndAccept", ""},
  )

  # The HITLayoutParameter data structure defines parameter values used with
  # a HITLayout. A HITLayout is a reusable Amazon Mechanical Turk project
  # template used to provide Human Intelligence Task (HIT) question data for
  # CreateHIT.
  class HITLayoutParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the parameter in the HITLayout.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value substituted for the parameter referenced in the HITLayout.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::HITReviewStatus, HITReviewStatus,
    {NotReviewed, "NotReviewed", ""},
    {MarkedForReview, "MarkedForReview", ""},
    {ReviewedAppropriate, "ReviewedAppropriate", ""},
    {ReviewedInappropriate, "ReviewedInappropriate", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MTurk::HITStatus, HITStatus,
    {Assignable, "Assignable", ""},
    {Unassignable, "Unassignable", ""},
    {Reviewable, "Reviewable", ""},
    {Reviewing, "Reviewing", ""},
    {Disposed, "Disposed", ""},
  )

  class ListAssignmentsForHITRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the HIT.
    member hit_id : ::String, "HITId", required: true

    # Pagination token
    member next_token : ::String, "NextToken"

    member max_results : ::Int32, "MaxResults"

    # The status of the assignments to return: Submitted | Approved |
    # Rejected
    member assignment_statuses : ::Array((AWS::MTurk::AssignmentStatus | ::String)), "AssignmentStatuses", converter: ::JSON::ArrayConverter(AWS::MTurk::Converters::AssignmentStatus)

    define_shape_methods
  end

  class ListAssignmentsForHITResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "NextToken"

    # The number of assignments on the page in the filtered results list,
    # equivalent to the number of assignments returned by this call.
    member num_results : ::Int32, "NumResults"

    # The collection of Assignment data structures returned by this call.
    member assignments : ::Array(AWS::MTurk::Assignment), "Assignments"

    define_shape_methods
  end

  class ListBonusPaymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the HIT associated with the bonus payments to retrieve. If
    # not specified, all bonus payments for all assignments for the given
    # HIT are returned. Either the HITId parameter or the AssignmentId
    # parameter must be specified
    member hit_id : ::String, "HITId"

    # The ID of the assignment associated with the bonus payments to
    # retrieve. If specified, only bonus payments for the given assignment
    # are returned. Either the HITId parameter or the AssignmentId parameter
    # must be specified
    member assignment_id : ::String, "AssignmentId"

    # Pagination token
    member next_token : ::String, "NextToken"

    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListBonusPaymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of bonus payments on this page in the filtered results
    # list, equivalent to the number of bonus payments being returned by
    # this call.
    member num_results : ::Int32, "NumResults"

    member next_token : ::String, "NextToken"

    # A successful request to the ListBonusPayments operation returns a list
    # of BonusPayment objects.
    member bonus_payments : ::Array(AWS::MTurk::BonusPayment), "BonusPayments"

    define_shape_methods
  end

  class ListHITsForQualificationTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Qualification type to use when querying HITs.
    member qualification_type_id : ::String, "QualificationTypeId", required: true

    # Pagination Token
    member next_token : ::String, "NextToken"

    # Limit the number of results returned.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListHITsForQualificationTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "NextToken"

    # The number of HITs on this page in the filtered results list,
    # equivalent to the number of HITs being returned by this call.
    member num_results : ::Int32, "NumResults"

    # The list of HIT elements returned by the query.
    member hi_ts : ::Array(AWS::MTurk::HIT), "HITs"

    define_shape_methods
  end

  class ListHITsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pagination token
    member next_token : ::String, "NextToken"

    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListHITsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "NextToken"

    # The number of HITs on this page in the filtered results list,
    # equivalent to the number of HITs being returned by this call.
    member num_results : ::Int32, "NumResults"

    # The list of HIT elements returned by the query.
    member hi_ts : ::Array(AWS::MTurk::HIT), "HITs"

    define_shape_methods
  end

  class ListQualificationRequestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the QualificationType.
    member qualification_type_id : ::String, "QualificationTypeId"

    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListQualificationRequestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of Qualification requests on this page in the filtered
    # results list, equivalent to the number of Qualification requests being
    # returned by this call.
    member num_results : ::Int32, "NumResults"

    member next_token : ::String, "NextToken"

    # The Qualification request. The response includes one
    # QualificationRequest element for each Qualification request returned
    # by the query.
    member qualification_requests : ::Array(AWS::MTurk::QualificationRequest), "QualificationRequests"

    define_shape_methods
  end

  class ListQualificationTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A text query against all of the searchable attributes of Qualification
    # types.
    member query : ::String, "Query"

    # **Required.**
    # Specifies that only Qualification types that a user can request
    # through the Amazon Mechanical Turk web site, such as by taking a
    # Qualification test, are returned as results of the search. Some
    # Qualification types, such as those assigned automatically by the
    # system, cannot be requested directly by users. If false, all
    # Qualification types, including those managed by the system, are
    # considered. Valid values are True | False.
    member must_be_requestable : ::Bool, "MustBeRequestable", required: true

    # Specifies that only Qualification types that the Requester created are
    # returned. If false, the operation returns all Qualification types.
    member must_be_owned_by_caller : ::Bool, "MustBeOwnedByCaller"

    member next_token : ::String, "NextToken"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListQualificationTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of Qualification types on this page in the filtered results
    # list, equivalent to the number of types this operation returns.
    member num_results : ::Int32, "NumResults"

    member next_token : ::String, "NextToken"

    # The list of QualificationType elements returned by the query.
    member qualification_types : ::Array(AWS::MTurk::QualificationType), "QualificationTypes"

    define_shape_methods
  end

  class ListReviewPolicyResultsForHITRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the HIT to retrieve review results for.
    member hit_id : ::String, "HITId", required: true

    # The Policy Level(s) to retrieve review results for - HIT or
    # Assignment. If omitted, the default behavior is to retrieve all data
    # for both policy levels. For a list of all the described policies, see
    # Review Policies.
    member policy_levels : ::Array((AWS::MTurk::ReviewPolicyLevel | ::String)), "PolicyLevels", converter: ::JSON::ArrayConverter(AWS::MTurk::Converters::ReviewPolicyLevel)

    # Specify if the operation should retrieve a list of the actions taken
    # executing the Review Policies and their outcomes.
    member retrieve_actions : ::Bool, "RetrieveActions"

    # Specify if the operation should retrieve a list of the results
    # computed by the Review Policies.
    member retrieve_results : ::Bool, "RetrieveResults"

    # Pagination token
    member next_token : ::String, "NextToken"

    # Limit the number of results returned.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListReviewPolicyResultsForHITResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The HITId of the HIT for which results have been returned.
    member hit_id : ::String, "HITId"

    # The name of the Assignment-level Review Policy. This contains only the
    # PolicyName element.
    member assignment_review_policy : AWS::MTurk::ReviewPolicy, "AssignmentReviewPolicy"

    # The name of the HIT-level Review Policy. This contains only the
    # PolicyName element.
    member hit_review_policy : AWS::MTurk::ReviewPolicy, "HITReviewPolicy"

    # Contains both ReviewResult and ReviewAction elements for an
    # Assignment.
    member assignment_review_report : AWS::MTurk::ReviewReport, "AssignmentReviewReport"

    # Contains both ReviewResult and ReviewAction elements for a particular
    # HIT.
    member hit_review_report : AWS::MTurk::ReviewReport, "HITReviewReport"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListReviewableHITsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the HIT type of the HITs to consider for the query. If not
    # specified, all HITs for the Reviewer are considered
    member hit_type_id : ::String, "HITTypeId"

    # Can be either `Reviewable` or `Reviewing`. Reviewable is the default
    # value.
    member status : (AWS::MTurk::ReviewableHITStatus | ::String), "Status", converter: AWS::MTurk::Converters::ReviewableHITStatus

    # Pagination Token
    member next_token : ::String, "NextToken"

    # Limit the number of results returned.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListReviewableHITsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "NextToken"

    # The number of HITs on this page in the filtered results list,
    # equivalent to the number of HITs being returned by this call.
    member num_results : ::Int32, "NumResults"

    # The list of HIT elements returned by the query.
    member hi_ts : ::Array(AWS::MTurk::HIT), "HITs"

    define_shape_methods
  end

  class ListWorkerBlocksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pagination token
    member next_token : ::String, "NextToken"

    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListWorkerBlocksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "NextToken"

    # The number of assignments on the page in the filtered results list,
    # equivalent to the number of assignments returned by this call.
    member num_results : ::Int32, "NumResults"

    # The list of WorkerBlocks, containing the collection of Worker IDs and
    # reasons for blocking.
    member worker_blocks : ::Array(AWS::MTurk::WorkerBlock), "WorkerBlocks"

    define_shape_methods
  end

  class ListWorkersWithQualificationTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Qualification type of the Qualifications to return.
    member qualification_type_id : ::String, "QualificationTypeId", required: true

    # The status of the Qualifications to return. Can be `Granted |
    # Revoked`.
    member status : (AWS::MTurk::QualificationStatus | ::String), "Status", converter: AWS::MTurk::Converters::QualificationStatus

    # Pagination Token
    member next_token : ::String, "NextToken"

    # Limit the number of results returned.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListWorkersWithQualificationTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "NextToken"

    # The number of Qualifications on this page in the filtered results
    # list, equivalent to the number of Qualifications being returned by
    # this call.
    member num_results : ::Int32, "NumResults"

    # The list of Qualification elements returned by this call.
    member qualifications : ::Array(AWS::MTurk::Qualification), "Qualifications"

    define_shape_methods
  end

  # The Locale data structure represents a geographical region or location.
  class Locale
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The country of the locale. Must be a valid ISO 3166 country code. For
    # example, the code US refers to the United States of America.
    member country : ::String, "Country", required: true

    # The state or subdivision of the locale. A valid ISO 3166-2 subdivision
    # code. For example, the code WA refers to the state of Washington.
    member subdivision : ::String, "Subdivision"

    define_shape_methods
  end

  # The NotificationSpecification data structure describes a HIT event
  # notification for a HIT type.
  class NotificationSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The target for notification messages. The Destination’s format is
    # determined by the specified Transport:
    #
    # - When Transport is Email, the Destination is your email address.
    # - When Transport is SQS, the Destination is your queue URL.
    # - When Transport is SNS, the Destination is the ARN of your topic.
    member destination : ::String, "Destination", required: true

    # **Required.**
    # The method Amazon Mechanical Turk uses to send the notification. Valid
    # Values: Email | SQS | SNS.
    member transport : (AWS::MTurk::NotificationTransport | ::String), "Transport", converter: AWS::MTurk::Converters::NotificationTransport, required: true

    # **Required.**
    # The version of the Notification API to use. Valid value is 2006-05-05.
    member version : ::String, "Version", required: true

    # **Required.**
    # The list of events that should cause notifications to be sent. Valid
    # Values: AssignmentAccepted | AssignmentAbandoned | AssignmentReturned
    # | AssignmentSubmitted | AssignmentRejected | AssignmentApproved |
    # HITCreated | HITExtended | HITDisposed | HITReviewable | HITExpired |
    # Ping. The Ping event is only valid for the SendTestEventNotification
    # operation.
    member event_types : ::Array((AWS::MTurk::EventType | ::String)), "EventTypes", converter: ::JSON::ArrayConverter(AWS::MTurk::Converters::EventType), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::NotificationTransport, NotificationTransport,
    {Email, "Email", ""},
    {Sqs, "SQS", ""},
    {Sns, "SNS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MTurk::NotifyWorkersFailureCode, NotifyWorkersFailureCode,
    {SoftFailure, "SoftFailure", ""},
    {HardFailure, "HardFailure", ""},
  )

  # When MTurk encounters an issue with notifying the Workers you specified,
  # it returns back this object with failure details.
  class NotifyWorkersFailureStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Encoded value for the failure type.
    member notify_workers_failure_code : (AWS::MTurk::NotifyWorkersFailureCode | ::String), "NotifyWorkersFailureCode", converter: AWS::MTurk::Converters::NotifyWorkersFailureCode

    # A message detailing the reason the Worker could not be notified.
    member notify_workers_failure_message : ::String, "NotifyWorkersFailureMessage"

    # The ID of the Worker.
    member worker_id : ::String, "WorkerId"

    define_shape_methods
  end

  class NotifyWorkersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subject line of the email message to send. Can include up to 200
    # characters.
    member subject : ::String, "Subject", required: true

    # **Required.**
    # The text of the email message to send. Can include up to 4,096
    # characters
    member message_text : ::String, "MessageText", required: true

    # **Required.**
    # A list of Worker IDs you wish to notify. You can notify upto 100
    # Workers at a time.
    member worker_ids : ::Array(::String), "WorkerIds", required: true

    define_shape_methods
  end

  class NotifyWorkersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When MTurk sends notifications to the list of Workers, it returns back
    # any failures it encounters in this list of NotifyWorkersFailureStatus
    # objects.
    member notify_workers_failure_statuses : ::Array(AWS::MTurk::NotifyWorkersFailureStatus), "NotifyWorkersFailureStatuses"

    define_shape_methods
  end

  # This data structure is the data type for the AnswerKey parameter of the
  # ScoreMyKnownAnswers/2011-09-01 Review Policy.
  class ParameterMapEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The QuestionID from the HIT that is used to identify which question
    # requires Mechanical Turk to score as part of the
    # ScoreMyKnownAnswers/2011-09-01 Review Policy.
    member key : ::String, "Key"

    # The list of answers to the question specified in the MapEntry Key
    # element. The Worker must match all values in order for the answer to
    # be scored correctly.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  # Name of the parameter from the Review policy.
  class PolicyParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the parameter from the list of Review Polices.
    member key : ::String, "Key"

    # The list of values of the Parameter
    member values : ::Array(::String), "Values"

    # List of ParameterMapEntry objects.
    member map_entries : ::Array(AWS::MTurk::ParameterMapEntry), "MapEntries"

    define_shape_methods
  end

  # The Qualification data structure represents a Qualification assigned to
  # a user, including the Qualification type and the value (score).
  class Qualification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Qualification type for the Qualification.
    member qualification_type_id : ::String, "QualificationTypeId"

    # The ID of the Worker who possesses the Qualification.
    member worker_id : ::String, "WorkerId"

    # The date and time the Qualification was granted to the Worker. If the
    # Worker's Qualification was revoked, and then re-granted based on a new
    # Qualification request, GrantTime is the date and time of the last call
    # to the AcceptQualificationRequest operation.
    member grant_time : ::Time, "GrantTime", converter: AWS::JSON::EpochSecondsConverter

    # The value (score) of the Qualification, if the Qualification has an
    # integer value.
    member integer_value : ::Int32, "IntegerValue"

    member locale_value : AWS::MTurk::Locale, "LocaleValue"

    # The status of the Qualification. Valid values are Granted | Revoked.
    member status : (AWS::MTurk::QualificationStatus | ::String), "Status", converter: AWS::MTurk::Converters::QualificationStatus

    define_shape_methods
  end

  # The QualificationRequest data structure represents a request a Worker
  # has made for a Qualification.
  class QualificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Qualification request, a unique identifier generated
    # when the request was submitted.
    member qualification_request_id : ::String, "QualificationRequestId"

    # The ID of the Qualification type the Worker is requesting, as returned
    # by the CreateQualificationType operation.
    member qualification_type_id : ::String, "QualificationTypeId"

    # The ID of the Worker requesting the Qualification.
    member worker_id : ::String, "WorkerId"

    # The contents of the Qualification test that was presented to the
    # Worker, if the type has a test and the Worker has submitted answers.
    # This value is identical to the QuestionForm associated with the
    # Qualification type at the time the Worker requests the Qualification.
    member test : ::String, "Test"

    # The Worker's answers for the Qualification type's test contained in a
    # QuestionFormAnswers document, if the type has a test and the Worker
    # has submitted answers. If the Worker does not provide any answers,
    # Answer may be empty.
    member answer : ::String, "Answer"

    # The date and time the Qualification request had a status of Submitted.
    # This is either the time the Worker submitted answers for a
    # Qualification test, or the time the Worker requested the Qualification
    # if the Qualification type does not have a test.
    member submit_time : ::Time, "SubmitTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The QualificationRequirement data structure describes a Qualification
  # that a Worker must have before the Worker is allowed to accept a HIT. A
  # requirement may optionally state that a Worker must have the
  # Qualification in order to preview the HIT, or see the HIT in search
  # results.
  class QualificationRequirement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Qualification type for the requirement.
    member qualification_type_id : ::String, "QualificationTypeId", required: true

    # **Required.**
    # The kind of comparison to make against a Qualification's value. You
    # can compare a Qualification's value to an IntegerValue to see if it is
    # LessThan, LessThanOrEqualTo, GreaterThan, GreaterThanOrEqualTo,
    # EqualTo, or NotEqualTo the IntegerValue. You can compare it to a
    # LocaleValue to see if it is EqualTo, or NotEqualTo the LocaleValue.
    # You can check to see if the value is In or NotIn a set of IntegerValue
    # or LocaleValue values. Lastly, a Qualification requirement can also
    # test if a Qualification Exists or DoesNotExist in the user's profile,
    # regardless of its value.
    member comparator : (AWS::MTurk::Comparator | ::String), "Comparator", converter: AWS::MTurk::Converters::Comparator, required: true

    # The integer value to compare against the Qualification's value.
    # IntegerValue must not be present if Comparator is Exists or
    # DoesNotExist. IntegerValue can only be used if the Qualification type
    # has an integer value; it cannot be used with the Worker_Locale
    # QualificationType ID. When performing a set comparison by using the In
    # or the NotIn comparator, you can use up to 15 IntegerValue elements in
    # a QualificationRequirement data structure.
    member integer_values : ::Array(::Int32), "IntegerValues"

    # The locale value to compare against the Qualification's value. The
    # local value must be a valid ISO 3166 country code or supports ISO
    # 3166-2 subdivisions. LocaleValue can only be used with a Worker_Locale
    # QualificationType ID. LocaleValue can only be used with the EqualTo,
    # NotEqualTo, In, and NotIn comparators. You must only use a single
    # LocaleValue element when using the EqualTo or NotEqualTo comparators.
    # When performing a set comparison by using the In or the NotIn
    # comparator, you can use up to 30 LocaleValue elements in a
    # QualificationRequirement data structure.
    member locale_values : ::Array(AWS::MTurk::Locale), "LocaleValues"

    # **Deprecated.**
    #
    # DEPRECATED: Use the `ActionsGuarded` field instead. If
    # RequiredToPreview is true, the question data for the HIT will not be
    # shown when a Worker whose Qualifications do not meet this requirement
    # tries to preview the HIT. That is, a Worker's Qualifications must meet
    # all of the requirements for which RequiredToPreview is true in order
    # to preview the HIT. If a Worker meets all of the requirements where
    # RequiredToPreview is true (or if there are no such requirements), but
    # does not meet all of the requirements for the HIT, the Worker will be
    # allowed to preview the HIT's question data, but will not be allowed to
    # accept and complete the HIT. The default is false. This should not be
    # used in combination with the `ActionsGuarded` field.
    member required_to_preview : ::Bool, "RequiredToPreview"

    # Setting this attribute prevents Workers whose Qualifications do not
    # meet this QualificationRequirement from taking the specified action.
    # Valid arguments include "Accept" (Worker cannot accept the HIT, but
    # can preview the HIT and see it in their search results),
    # "PreviewAndAccept" (Worker cannot accept or preview the HIT, but can
    # see the HIT in their search results), and "DiscoverPreviewAndAccept"
    # (Worker cannot accept, preview, or see the HIT in their search
    # results). It's possible for you to create a HIT with multiple
    # QualificationRequirements (which can have different values for the
    # ActionGuarded attribute). In this case, the Worker is only permitted
    # to perform an action when they have met all QualificationRequirements
    # guarding the action. The actions in the order of least restrictive to
    # most restrictive are Discover, Preview and Accept. For example, if a
    # Worker meets all QualificationRequirements that are set to
    # DiscoverPreviewAndAccept, but do not meet all requirements that are
    # set with PreviewAndAccept, then the Worker will be able to Discover,
    # i.e. see the HIT in their search result, but will not be able to
    # Preview or Accept the HIT. ActionsGuarded should not be used in
    # combination with the `RequiredToPreview` field.
    member actions_guarded : (AWS::MTurk::HITAccessActions | ::String), "ActionsGuarded", converter: AWS::MTurk::Converters::HITAccessActions

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::QualificationStatus, QualificationStatus,
    {Granted, "Granted", ""},
    {Revoked, "Revoked", ""},
  )

  # The QualificationType data structure represents a Qualification type, a
  # description of a property of a Worker that must match the requirements
  # of a HIT for the Worker to be able to accept the HIT. The type also
  # describes how a Worker can obtain a Qualification of that type, such as
  # through a Qualification test.
  class QualificationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the Qualification type. A Qualification type
    # is given a Qualification type ID when you call the
    # CreateQualificationType operation.
    member qualification_type_id : ::String, "QualificationTypeId"

    # The date and time the Qualification type was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the Qualification type. The type name is used to identify
    # the type, and to find the type using a Qualification type search.
    member name : ::String, "Name"

    # A long description for the Qualification type.
    member description : ::String, "Description"

    # One or more words or phrases that describe theQualification type,
    # separated by commas. The Keywords make the type easier to find using a
    # search.
    member keywords : ::String, "Keywords"

    # The status of the Qualification type. A Qualification type's status
    # determines if users can apply to receive a Qualification of this type,
    # and if HITs can be created with requirements based on this type. Valid
    # values are Active | Inactive.
    member qualification_type_status : (AWS::MTurk::QualificationTypeStatus | ::String), "QualificationTypeStatus", converter: AWS::MTurk::Converters::QualificationTypeStatus

    # The questions for a Qualification test associated with this
    # Qualification type that a user can take to obtain a Qualification of
    # this type. This parameter must be specified if AnswerKey is present. A
    # Qualification type cannot have both a specified Test parameter and an
    # AutoGranted value of true.
    member test : ::String, "Test"

    # The amount of time, in seconds, given to a Worker to complete the
    # Qualification test, beginning from the time the Worker requests the
    # Qualification.
    member test_duration_in_seconds : ::Int64, "TestDurationInSeconds"

    # The answers to the Qualification test specified in the Test parameter.
    member answer_key : ::String, "AnswerKey"

    # The amount of time, in seconds, Workers must wait after taking the
    # Qualification test before they can take it again. Workers can take a
    # Qualification test multiple times if they were not granted the
    # Qualification from a previous attempt, or if the test offers a
    # gradient score and they want a better score. If not specified, retries
    # are disabled and Workers can request a Qualification only once.
    member retry_delay_in_seconds : ::Int64, "RetryDelayInSeconds"

    # Specifies whether the Qualification type is one that a user can
    # request through the Amazon Mechanical Turk web site, such as by taking
    # a Qualification test. This value is False for Qualifications assigned
    # automatically by the system. Valid values are True | False.
    member is_requestable : ::Bool, "IsRequestable"

    # Specifies that requests for the Qualification type are granted
    # immediately, without prompting the Worker with a Qualification test.
    # Valid values are True | False.
    member auto_granted : ::Bool, "AutoGranted"

    # The Qualification integer value to use for automatically granted
    # Qualifications, if AutoGranted is true. This is 1 by default.
    member auto_granted_value : ::Int32, "AutoGrantedValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::QualificationTypeStatus, QualificationTypeStatus,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
  )

  class RejectAssignmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the assignment. The assignment must correspond to a HIT
    # created by the Requester.
    member assignment_id : ::String, "AssignmentId", required: true

    # **Required.**
    # A message for the Worker, which the Worker can see in the Status
    # section of the web site.
    member requester_feedback : ::String, "RequesterFeedback", required: true

    define_shape_methods
  end

  class RejectAssignmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RejectQualificationRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Qualification request, as returned by the
    # `ListQualificationRequests` operation.
    member qualification_request_id : ::String, "QualificationRequestId", required: true

    # A text message explaining why the request was rejected, to be shown to
    # the Worker who made the request.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  class RejectQualificationRequestResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct RequestErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member turk_error_code : ::String, "TurkErrorCode"

    define_shape_methods
  end

  # Your request is invalid.
  class RequestError < ServiceError
    json_error RequestErrorPayload, message: message, message_key: "Message"
  end

  # Both the AssignmentReviewReport and the HITReviewReport elements
  # contains the ReviewActionDetail data structure. This structure is
  # returned multiple times for each action specified in the Review Policy.
  class ReviewActionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the action.
    member action_id : ::String, "ActionId"

    # The nature of the action itself. The Review Policy is responsible for
    # examining the HIT and Assignments, emitting results, and deciding
    # which other actions will be necessary.
    member action_name : ::String, "ActionName"

    # The specific HITId or AssignmentID targeted by the action.
    member target_id : ::String, "TargetId"

    # The type of object in TargetId.
    member target_type : ::String, "TargetType"

    # The current disposition of the action: INTENDED, SUCCEEDED, FAILED, or
    # CANCELLED.
    member status : (AWS::MTurk::ReviewActionStatus | ::String), "Status", converter: AWS::MTurk::Converters::ReviewActionStatus

    # The date when the action was completed.
    member complete_time : ::Time, "CompleteTime", converter: AWS::JSON::EpochSecondsConverter

    # A description of the outcome of the review.
    member result : ::String, "Result"

    # Present only when the Results have a FAILED Status.
    member error_code : ::String, "ErrorCode"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::ReviewActionStatus, ReviewActionStatus,
    {Intended, "Intended", ""},
    {Succeeded, "Succeeded", ""},
    {Failed, "Failed", ""},
    {Cancelled, "Cancelled", ""},
  )

  # HIT Review Policy data structures represent HIT review policies, which
  # you specify when you create a HIT.
  class ReviewPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of a Review Policy: SimplePlurality/2011-09-01 or
    # ScoreMyKnownAnswers/2011-09-01
    member policy_name : ::String, "PolicyName", required: true

    # Name of the parameter from the Review policy.
    member parameters : ::Array(AWS::MTurk::PolicyParameter), "Parameters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::ReviewPolicyLevel, ReviewPolicyLevel,
    {Assignment, "Assignment", ""},
    {Hit, "HIT", ""},
  )

  # Contains both ReviewResult and ReviewAction elements for a particular
  # HIT.
  class ReviewReport
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of ReviewResults objects for each action specified in the
    # Review Policy.
    member review_results : ::Array(AWS::MTurk::ReviewResultDetail), "ReviewResults"

    # A list of ReviewAction objects for each action specified in the Review
    # Policy.
    member review_actions : ::Array(AWS::MTurk::ReviewActionDetail), "ReviewActions"

    define_shape_methods
  end

  # This data structure is returned multiple times for each result specified
  # in the Review Policy.
  class ReviewResultDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier of the Review action result.
    member action_id : ::String, "ActionId"

    # The HITID or AssignmentId about which this result was taken. Note that
    # HIT-level Review Policies will often emit results about both the HIT
    # itself and its Assignments, while Assignment-level review policies
    # generally only emit results about the Assignment itself.
    member subject_id : ::String, "SubjectId"

    # The type of the object from the SubjectId field.
    member subject_type : ::String, "SubjectType"

    # Specifies the QuestionId the result is describing. Depending on
    # whether the TargetType is a HIT or Assignment this results could
    # specify multiple values. If TargetType is HIT and QuestionId is
    # absent, then the result describes results of the HIT, including the
    # HIT agreement score. If ObjectType is Assignment and QuestionId is
    # absent, then the result describes the Worker's performance on the HIT.
    member question_id : ::String, "QuestionId"

    # Key identifies the particular piece of reviewed information.
    member key : ::String, "Key"

    # The values of Key provided by the review policies you have selected.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MTurk::ReviewableHITStatus, ReviewableHITStatus,
    {Reviewable, "Reviewable", ""},
    {Reviewing, "Reviewing", ""},
  )

  class SendBonusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Worker being paid the bonus.
    member worker_id : ::String, "WorkerId", required: true

    # **Required.**
    # The Bonus amount is a US Dollar amount specified using a string (for
    # example, "5" represents $5.00 USD and "101.42" represents $101.42
    # USD). Do not include currency symbols or currency codes.
    member bonus_amount : ::String, "BonusAmount", required: true

    # **Required.**
    # The ID of the assignment for which this bonus is paid.
    member assignment_id : ::String, "AssignmentId", required: true

    # **Required.**
    # A message that explains the reason for the bonus payment. The Worker
    # receiving the bonus can see this message.
    member reason : ::String, "Reason", required: true

    # A unique identifier for this request, which allows you to retry the
    # call on error without granting multiple bonuses. This is useful in
    # cases such as network timeouts where it is unclear whether or not the
    # call succeeded on the server. If the bonus already exists in the
    # system from a previous call using the same UniqueRequestToken,
    # subsequent calls will return an error with a message containing the
    # request ID.
    member unique_request_token : ::String, "UniqueRequestToken"

    define_shape_methods
  end

  class SendBonusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class SendTestEventNotificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The notification specification to test. This value is identical to the
    # value you would provide to the UpdateNotificationSettings operation
    # when you establish the notification specification for a HIT type.
    member notification : AWS::MTurk::NotificationSpecification, "Notification", required: true

    # **Required.**
    # The event to simulate to test the notification specification. This
    # event is included in the test message even if the notification
    # specification does not include the event type. The notification
    # specification does not filter out the test event.
    member test_event_type : (AWS::MTurk::EventType | ::String), "TestEventType", converter: AWS::MTurk::Converters::EventType, required: true

    define_shape_methods
  end

  class SendTestEventNotificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ServiceFaultPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member turk_error_code : ::String, "TurkErrorCode"

    define_shape_methods
  end

  # Amazon Mechanical Turk is temporarily unable to process your request.
  # Try your call again.
  class ServiceFault < ServiceError
    json_error ServiceFaultPayload, message: message, message_key: "Message"
  end

  class UpdateExpirationForHITRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HIT to update.
    member hit_id : ::String, "HITId", required: true

    # **Required.**
    # The date and time at which you want the HIT to expire
    member expire_at : ::Time, "ExpireAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class UpdateExpirationForHITResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateHITReviewStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the HIT to update.
    member hit_id : ::String, "HITId", required: true

    # Specifies how to update the HIT status. Default is `False`.
    #
    # - Setting this to false will only transition a HIT from `Reviewable`
    #   to `Reviewing`
    # - Setting this to true will only transition a HIT from `Reviewing` to
    #   `Reviewable`
    member revert : ::Bool, "Revert"

    define_shape_methods
  end

  class UpdateHITReviewStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateHITTypeOfHITRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The HIT to update.
    member hit_id : ::String, "HITId", required: true

    # **Required.**
    # The ID of the new HIT type.
    member hit_type_id : ::String, "HITTypeId", required: true

    define_shape_methods
  end

  class UpdateHITTypeOfHITResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateNotificationSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the HIT type whose notification specification is being
    # updated.
    member hit_type_id : ::String, "HITTypeId", required: true

    # The notification specification for the HIT type.
    member notification : AWS::MTurk::NotificationSpecification, "Notification"

    # Specifies whether notifications are sent for HITs of this HIT type,
    # according to the notification specification. You must specify either
    # the Notification parameter or the Active parameter for the call to
    # UpdateNotificationSettings to succeed.
    member active : ::Bool, "Active"

    define_shape_methods
  end

  class UpdateNotificationSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateQualificationTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the Qualification type to update.
    member qualification_type_id : ::String, "QualificationTypeId", required: true

    # The new description of the Qualification type.
    member description : ::String, "Description"

    # The new status of the Qualification type - Active | Inactive
    member qualification_type_status : (AWS::MTurk::QualificationTypeStatus | ::String), "QualificationTypeStatus", converter: AWS::MTurk::Converters::QualificationTypeStatus

    # The questions for the Qualification test a Worker must answer
    # correctly to obtain a Qualification of this type. If this parameter is
    # specified, `TestDurationInSeconds` must also be specified.
    #
    # Constraints: Must not be longer than 65535 bytes. Must be a
    # QuestionForm data structure. This parameter cannot be specified if
    # AutoGranted is true.
    #
    # Constraints: None. If not specified, the Worker may request the
    # Qualification without answering any questions.
    member test : ::String, "Test"

    # The answers to the Qualification test specified in the Test parameter,
    # in the form of an AnswerKey data structure.
    member answer_key : ::String, "AnswerKey"

    # The number of seconds the Worker has to complete the Qualification
    # test, starting from the time the Worker requests the Qualification.
    member test_duration_in_seconds : ::Int64, "TestDurationInSeconds"

    # The amount of time, in seconds, that Workers must wait after
    # requesting a Qualification of the specified Qualification type before
    # they can retry the Qualification request. It is not possible to
    # disable retries for a Qualification type after it has been created
    # with retries enabled. If you want to disable retries, you must dispose
    # of the existing retry-enabled Qualification type using
    # DisposeQualificationType and then create a new Qualification type with
    # retries disabled using CreateQualificationType.
    member retry_delay_in_seconds : ::Int64, "RetryDelayInSeconds"

    # Specifies whether requests for the Qualification type are granted
    # immediately, without prompting the Worker with a Qualification test.
    #
    # Constraints: If the Test parameter is specified, this parameter cannot
    # be true.
    member auto_granted : ::Bool, "AutoGranted"

    # The Qualification value to use for automatically granted
    # Qualifications. This parameter is used only if the AutoGranted
    # parameter is true.
    member auto_granted_value : ::Int32, "AutoGrantedValue"

    define_shape_methods
  end

  class UpdateQualificationTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains a QualificationType data structure.
    member qualification_type : AWS::MTurk::QualificationType, "QualificationType"

    define_shape_methods
  end

  # The WorkerBlock data structure represents a Worker who has been blocked.
  # It has two elements: the WorkerId and the Reason for the block.
  class WorkerBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Worker who accepted the HIT.
    member worker_id : ::String, "WorkerId"

    # A message explaining the reason the Worker was blocked.
    member reason : ::String, "Reason"

    define_shape_methods
  end
end
