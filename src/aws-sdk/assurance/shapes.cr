require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Assurance
  class AcceptInvitationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the environment that sent the invitation. At most one
    # active or pending invitation exists for a given account and
    # environment at a time.
    member environment_arn : ::String, "environmentArn", required: true

    define_shape_methods
  end

  class AcceptInvitationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The lifecycle state of the invitation. ACTIVE when the connection is
    # live.
    member status : (AWS::Assurance::InvitationStatus | ::String), "status", converter: AWS::Assurance::Converters::InvitationStatus, required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action. This error
  # occurs when the request is unauthenticated, or is authenticated but
  # lacks permission to invoke the operation.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # The scored outcome of one member account in an organization assessment.
  # Use it to find the accounts that need remediation.
  class AccountOutcome
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The AWS account the outcome belongs to.
    member account_id : ::String, "accountId"

    # The per-account compliance score.
    member outcome_percentage : ::Float32, "outcomePercentage", converter: AWS::JSON::Float32Converter

    # A summary of the findings.
    member findings_summary : ::String, "findingsSummary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", outcome_percentage="
      @outcome_percentage.inspect(io)
      io << ", findings_summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Shows how many calls the agent made to one API action of one AWS
  # service, and how many of those calls succeeded and failed.
  class ActionCallDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The endpoint name of the AWS service, such as
    # `dynamodb.amazonaws.com`.
    member service : ::String, "service", required: true

    # **Required.**
    # The name of the API action, such as `PutItem`.
    member api : ::String, "api", required: true

    # **Required.**
    # The number of calls to the API action that succeeded.
    member success_count : ::Int32, "successCount", required: true

    # **Required.**
    # The number of calls to the API action that failed.
    member failure_count : ::Int32, "failureCount", required: true

    define_shape_methods
  end

  # The ways to group the results of a resource activities query.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ActivityAggregationLevel, ActivityAggregationLevel,
    {Action, "ACTION", "Per-(service, API) call counts."},
    {Resource, "RESOURCE", "Per-resource breakdown."},
    {Session, "SESSION", "Per-session listing."},
  )

  # Whether a single resource's series reports the framework roll-up or one
  # score per control.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::AggregationLevel, AggregationLevel,
    {Framework, "FRAMEWORK", "One score for the framework."},
    {Control, "CONTROL", "One score per control."},
  )

  # Summary view of an annotation returned in list results.
  class AnnotationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the governance environment the annotation belongs to.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The identifier of the evidence the annotation applies to.
    member evidence_id : ::String, "evidenceId", required: true

    # **Required.**
    # The version number of the evidence the annotation applies to.
    member evidence_version : ::Int32, "evidenceVersion", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The identifier of the assessment.
    member assessment_id : ::String, "assessmentId", required: true

    define_shape_methods
  end

  # One `ListAssessments` filter criterion.
  #
  # A result matches if it equals any of the values you give for one
  # attribute, and must match every attribute you name. Repeating an
  # attribute name combines its value lists.
  class AssessmentFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The assessment attribute to match on.
    member name : (AWS::Assurance::AssessmentFilterName | ::String), "name", converter: AWS::Assurance::Converters::AssessmentFilterName, required: true

    # **Required.**
    # The values to match the attribute against, compared for exact
    # equality.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # An attribute of an assessment that `ListAssessments` can filter on.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::AssessmentFilterName, AssessmentFilterName,
    {Framework, "framework", ""},
    {FrameworkVersion, "framework-version", ""},
    {ControlId, "control-id", ""},
    {AssessmentId, "assessment-id", ""},
    {Status, "status", ""},
  )

  # A single journal or audit record produced during an assessment run.
  class AssessmentJournalRecord
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the journal record.
    member record_id : ::String, "recordId", required: true

    # The kind of journal record.
    member record_type : (AWS::Assurance::JournalRecordType | ::String), "recordType", converter: AWS::Assurance::Converters::JournalRecordType

    # The assessment phase the record belongs to.
    member phase : (AWS::Assurance::AssessmentPhase | ::String), "phase", converter: AWS::Assurance::Converters::AssessmentPhase

    # The timestamp when the record was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The payload of the journal record.
    member content : ::String, "content"

    # The identifier of the agent invocation that produced the record.
    member invocation_id : ::String, "invocationId"

    define_shape_methods
  end

  # How assessments run for an enabled framework: `SCHEDULED` runs them on a
  # recurring schedule, and `CONTINUOUS` runs them whenever a relevant
  # change is detected.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::AssessmentMode, AssessmentMode,
    {Scheduled, "SCHEDULED", ""},
    {Continuous, "CONTINUOUS", ""},
  )

  # The compliance scores for one time bucket.
  class AssessmentOutcomeDataPoint
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The start of the bucket that the point covers. When the response is
    # the most recent score, this is the time of the assessment that
    # produced the score.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The scores in the bucket. At `FRAMEWORK` aggregation, this list
    # contains one entry with no `controlId`. At `CONTROL` aggregation, it
    # contains one entry for each control that has a score in the bucket, in
    # ascending order of control ID. The list is never empty.
    member outcomes : ::Array(AWS::Assurance::AssessmentOutcomeEntry), "outcomes", required: true

    define_shape_methods
  end

  # A compliance score in a time bucket.
  class AssessmentOutcomeEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The control this score is for. Absent at FRAMEWORK level, where the
    # score spans the framework rather than any one control.
    member control_id : ::String, "controlId"

    # The compliance score, from 0 to 100.
    member outcome_percentage : ::Float32, "outcomePercentage", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Width of one bucket in the returned series.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::AssessmentOutcomePeriod, AssessmentOutcomePeriod,
    {OneHour, "ONE_HOUR", "One-hour buckets."},
    {OneDay, "ONE_DAY", "One-day buckets."},
  )

  # How AWS Assurance combines the scores of the assessments in one bucket:
  #
  # - `AVG` – The mean of the scores. An assessment that ran more often
  #   counts more.
  # - `LAST` – The score of the newest assessment.
  # - `MAX` – The highest score.
  # - `MIN` – The lowest score.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::AssessmentOutcomeStat, AssessmentOutcomeStat,
    {Last, "LAST", ""},
    {Max, "MAX", ""},
    {Min, "MIN", ""},
    {Avg, "AVG", ""},
  )

  # The phase of the assessment run that a journal record belongs to. Your
  # code should handle values that aren't listed.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::AssessmentPhase, AssessmentPhase,
    {GatheringContext, "gathering_context", "Resolving the control, its intents, and the evidence available to it."},
    {Evaluating, "evaluating", "Scanning environment resources and analysing evidence."},
    {Auditor, "auditor", "Auditing the evaluation's findings."},
    {Finalising, "finalising", "Composing and persisting the assessment outcome."},
    {NeedsInput, "needs_input", "The run is blocked awaiting customer input."},
    {Failed, "failed", "The run failed."},
  )

  # The media type of a prepared assessment report.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::AssessmentReportContentType, AssessmentReportContentType,
    {Pdf, "application/pdf", "A PDF document."},
  )

  # The state of an assessment. The `outcomePercentage` field holds the
  # compliance score. Valid values:
  #
  # - `ERROR` – The assessment failed for a reason that you can't fix on
  #   your own.
  # - `FINISHED` – The assessment finished with a score of 100 and no open
  #   tasks.
  # - `IN_PROGRESS` – The assessment is running.
  # - `NEEDS_ATTENTION` – The assessment finished with a score below 100
  #   and has open tasks.
  # - `NOT_APPLICABLE` – The control doesn't apply, because your scope has
  #   no resources of its target type. This status isn't a score of 0.
  # - `SCHEDULED` – The assessment is queued and hasn't started.
  # - `USER_ERROR` – The assessment couldn't finish for a reason that you
  #   can fix, such as missing permissions or configuration. This status
  #   isn't a score of 0.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::AssessmentStatus, AssessmentStatus,
    {Scheduled, "SCHEDULED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {NeedsAttention, "NEEDS_ATTENTION", ""},
    {Finished, "FINISHED", ""},
    {NotApplicable, "NOT_APPLICABLE", "The control does not apply to this environment — there are no in-scope\nresources of the control's target type. Terminal and deliberately\nunscored: `outcomePercentage` is absent. This is NOT a compliance grade of\n0.\n\nThis is a completed run with nothing to grade and nothing for you to act\non: the run finished establishing what is in scope and the target type is\ngenuinely absent. A run that could not establish what you have in the\nfirst place — because the resources it needed had not been discovered\nyet — is USER_ERROR instead, and that one is actionable."},
    {Error, "ERROR", "Fatal failure of the assessment run itself, from a cause that is not\nsolely yours to fix: a service-side or operational failure, an\nundetermined cause, a run recorded before this distinction existed, or a\nmulti-account run whose sub-runs failed for mixed causes. Terminal, and\nnot a compliance result. A failure attributable entirely to a cause you\nown and can act on is USER_ERROR instead."},
    {UserError, "USER_ERROR", "The assessment could not be completed because of a cause that is entirely\nyours to act on — most often a permissions or configuration problem in\nyour own account (for example, the role the run was given lacked a\npermission the evaluation required), or resources the run needed not\nhaving been discovered yet — discovery had not run, or was not ready, so\nthe run could not establish what you have. It can also be something like\ntemporary throttling of API calls made with your own credentials. Fatal\nand terminal: the run reached no compliance verdict. Deliberately\nunscored: `outcomePercentage` is absent. This is NOT a compliance grade of\n0.\n\nRemediation depends on the reported reason, so read it rather than\nassuming permissions: grant the permission or fix the configuration, or\nsimply wait if the run was throttled. Then start a new assessment.\n\nReserved for failures that are entirely yours to act on and that left the\nrun with no usable evidence. A run that hit a similar problem but still\ngathered enough evidence to evaluate is scored and reported as\nNEEDS_ATTENTION instead. A run that established what is in scope and found\nno resources of the control's target type is NOT_APPLICABLE — a\ncompleted run with nothing to grade, and nothing for you to act on."},
  )

  # Summary view of an assessment in list results.
  class AssessmentSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the assessment.
    member assessment_id : ::String, "assessmentId", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The timestamp when the assessment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The canonical state of the assessment.
    member status : (AWS::Assurance::AssessmentStatus | ::String), "status", converter: AWS::Assurance::Converters::AssessmentStatus

    # The numeric percentage score of the assessment outcome.
    member outcome_percentage : ::Float32, "outcomePercentage", converter: AWS::JSON::Float32Converter

    # The timestamp when the assessment was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The event that started the assessment: `SCHEDULE`, `DETECTED_CHANGE`,
    # or `USER_ACTION`. This field is empty for assessments that ran before
    # this value was available, or if the value isn't available for your
    # account.
    member trigger : (AWS::Assurance::AssessmentTrigger | ::String), "trigger", converter: AWS::Assurance::Converters::AssessmentTrigger

    define_shape_methods
  end

  # The event that started an assessment. The `trigger` field of the
  # `StartAssessment` event in your AWS CloudTrail logs has the same value.
  # Valid values:
  #
  # - `DETECTED_CHANGE` – A relevant change to your resources.
  # - `SCHEDULE` – The framework's assessment schedule.
  # - `USER_ACTION` – A `StartAssessment` call.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::AssessmentTrigger, AssessmentTrigger,
    {Schedule, "SCHEDULE", ""},
    {DetectedChange, "DETECTED_CHANGE", ""},
    {UserAction, "USER_ACTION", ""},
  )

  class AssignPermissionSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The type of principal the permission set is assigned to.
    member principal_type : (AWS::Assurance::PrincipalType | ::String), "principalType", converter: AWS::Assurance::Converters::PrincipalType, required: true

    # **Required.**
    # The unique identifier of the principal the permission set is assigned
    # to.
    member principal_id : ::String, "principalId", required: true

    # **Required.**
    # The identifier of the permission set.
    member permission_set_id : ::String, "permissionSetId", required: true

    # The scopes the assignment applies to.
    member scopes : ::Array(AWS::Assurance::AssignmentScope), "scopes"

    define_shape_methods
  end

  class AssignPermissionSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifiers of the permission set assignments.
    member assignment_ids : ::Array(::String), "assignmentIds", required: true

    define_shape_methods
  end

  # A scope entry for permission set assignment.
  class AssignmentScope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the scope entry. Only PROJECT is accepted; to assign
    # across the whole environment, omit scopes rather than sending
    # ENVIRONMENT.
    member type_ : (AWS::Assurance::ScopeType | ::String), "type", converter: AWS::Assurance::Converters::ScopeType, required: true

    # **Required.**
    # The identifier of the scoped resource.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # A requested comment that the operation could not return, along with the
  # reason.
  class BatchGetCommentError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the comment that the operation could not retrieve.
    member key : AWS::Assurance::CommentKey, "key", required: true

    # **Required.**
    # The error code. Known values: NOT_FOUND, ACCESS_DENIED, THROTTLED,
    # INTERNAL_ERROR.
    member code : ::String, "code", required: true

    # **Required.**
    # A human-readable explanation of why the operation could not return
    # this comment. Intended for display and logging; match on `code` for
    # programmatic handling.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetCommentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The comments to retrieve, 1 to 100 per request. Keys must be unique
    # within a request.
    member keys : ::Array(AWS::Assurance::CommentKey), "keys", required: true

    define_shape_methods
  end

  class BatchGetCommentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of comments.
    member comments : ::Array(AWS::Assurance::Comment), "comments", required: true

    # **Required.**
    # The entries for requested comments that the operation could not
    # return. Empty when the operation returned all of them; a request in
    # which every comment failed still succeeds.
    member errors : ::Array(AWS::Assurance::BatchGetCommentError), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comments="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # A requested control that the operation could not return, along with the
  # reason.
  class BatchGetControlError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the control that the operation could not retrieve.
    member key : AWS::Assurance::ControlKey, "key", required: true

    # **Required.**
    # The error code. Known values: NOT_FOUND, ACCESS_DENIED, THROTTLED,
    # INTERNAL_ERROR.
    member code : ::String, "code", required: true

    # **Required.**
    # A human-readable explanation of why the operation could not return
    # this control. Intended for display and logging; match on `code` for
    # programmatic handling.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetControlRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The controls to retrieve, 1 to 100 per request. Keys must be unique
    # within a request.
    member keys : ::Array(AWS::Assurance::ControlKey), "keys", required: true

    define_shape_methods
  end

  class BatchGetControlResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The controls that were successfully retrieved.
    member controls : ::Array(AWS::Assurance::Control), "controls", required: true

    # **Required.**
    # The entries for requested controls that the operation could not
    # return. Empty when the operation returned all of them; a request in
    # which every control failed still succeeds.
    member errors : ::Array(AWS::Assurance::BatchGetControlError), "errors", required: true

    define_shape_methods
  end

  # A requested task that the operation could not return, along with the
  # reason.
  class BatchGetTaskError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the task that the operation could not retrieve.
    member key : AWS::Assurance::TaskKey, "key", required: true

    # **Required.**
    # The error code. Known values: NOT_FOUND, ACCESS_DENIED, THROTTLED,
    # INTERNAL_ERROR.
    member code : ::String, "code", required: true

    # **Required.**
    # A human-readable explanation of why the operation could not return
    # this task. Intended for display and logging; match on `code` for
    # programmatic handling.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The tasks to retrieve, 1 to 100 per request. Keys must be unique
    # within a request.
    member keys : ::Array(AWS::Assurance::TaskKey), "keys", required: true

    define_shape_methods
  end

  class BatchGetTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of tasks.
    member tasks : ::Array(AWS::Assurance::Task), "tasks", required: true

    # **Required.**
    # The entries for requested tasks that the operation could not return.
    # Empty when the operation returned all of them; a request in which
    # every task failed still succeeds.
    member errors : ::Array(AWS::Assurance::BatchGetTaskError), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tasks="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # The author of a chat message.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ChatAuthor, ChatAuthor,
    {User, "user", "The end user who sent the message"},
    {Agent, "agent", "The AWS Assurance agent that produced the message"},
  )

  # A partial streamed chunk of assistant output.
  class ChatChunkEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The chunk text content.
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Event carrying an error that occurred mid-stream.
  class ChatErrorEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The error message text.
    member message : ::String, "message"

    define_shape_methods
  end

  # Streaming union of chat events emitted during a session.
  module ChatEventStream
    module Readers
      define_variant_readers(
        {as_chunk, Variants::Chunk, AWS::Assurance::ChatChunkEvent},
        {as_tool_call, Variants::ToolCall, AWS::Assurance::ChatToolCallEvent},
        {as_response, Variants::Response, AWS::Assurance::ChatResponseEvent},
        {as_error, Variants::Error, AWS::Assurance::ChatErrorEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A partial streamed text chunk of the assistant response.
      class Chunk
        getter value : AWS::Assurance::ChatChunkEvent

        def initialize(@value : AWS::Assurance::ChatChunkEvent)
        end

        include Readers
        override_variant_reader(as_chunk, AWS::Assurance::ChatChunkEvent)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("chunk")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An event indicating the agent invoked a tool.
      class ToolCall
        getter value : AWS::Assurance::ChatToolCallEvent

        def initialize(@value : AWS::Assurance::ChatToolCallEvent)
        end

        include Readers
        override_variant_reader(as_tool_call, AWS::Assurance::ChatToolCallEvent)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("toolCall")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An event marking the end of the assistant response. Receiving this
      # event confirms that the stream completed successfully rather than
      # being dropped.
      class Response
        getter value : AWS::Assurance::ChatResponseEvent

        def initialize(@value : AWS::Assurance::ChatResponseEvent)
        end

        include Readers
        override_variant_reader(as_response, AWS::Assurance::ChatResponseEvent)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("response")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An error event in the stream. The stream carries this event when an
      # error occurs after the response has started; otherwise the operation
      # returns a standard exception.
      class Error
        getter value : AWS::Assurance::ChatErrorEvent

        def initialize(@value : AWS::Assurance::ChatErrorEvent)
        end

        include Readers
        override_variant_reader(as_error, AWS::Assurance::ChatErrorEvent)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("error")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Chunk | Variants::ToolCall | Variants::Response | Variants::Error | Unknown

    define_variant_factories(
      {chunk, Chunk, AWS::Assurance::ChatChunkEvent},
      {tool_call, ToolCall, AWS::Assurance::ChatToolCallEvent},
      {response, Response, AWS::Assurance::ChatResponseEvent},
      {error, Error, AWS::Assurance::ChatErrorEvent},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "chunk"    then Variants::Chunk.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::ChatChunkEvent))
                 when "toolCall" then Variants::ToolCall.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::ChatToolCallEvent))
                 when "response" then Variants::Response.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::ChatResponseEvent))
                 when "error"    then Variants::Error.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::ChatErrorEvent))
                 else                 (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ChatEventStream", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ChatEventStream", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  class ChatRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The chat message to send to the AWS Assurance agent.
    member message : ::String, "message", required: true

    # The session to continue. Pass the `sessionId` returned by a previous
    # `Chat` call to continue that session. If you omit it, AWS Assurance
    # starts a new session. If the session doesn't exist or has expired, the
    # operation returns `ResourceNotFoundException`. If the format isn't
    # valid, the operation returns `ValidationException`.
    member session_id : ::String, "sessionId"

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The sequence number of the last message you received. If the service
    # detects a more recent sequence number, the request fails with
    # `ConflictException`, indicating a concurrent update.
    member expected_sequence_number : ::Int64, "expectedSequenceNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ", environment_arn="
      @environment_arn.inspect(io)
      io << ", expected_sequence_number="
      @expected_sequence_number.inspect(io)
      io << ">"
    end
  end

  # A single message in a chat session.
  class ChatMessage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The principal that authored the message.
    member author : (AWS::Assurance::ChatAuthor | ::String), "author", converter: AWS::Assurance::Converters::ChatAuthor, required: true

    # **Required.**
    # The message text content.
    member content : ::String, "content", required: true

    # **Required.**
    # The timestamp when the message was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The position of this message in the session's sequence.
    member sequence_number : ::Int64, "sequenceNumber", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " author="
      @author.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", sequence_number="
      @sequence_number.inspect(io)
      io << ">"
    end
  end

  # ChatResponse left out: event streams over RPC v2 CBOR aren't supported yet.

  # Event marking completion of the assistant response.
  class ChatResponseEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Summary of a chat session in list results.
  class ChatSessionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the chat session.
    member session_id : ::String, "sessionId", required: true

    # **Required.**
    # The timestamp of the most recent message in the session.
    member last_message_at : ::Time, "lastMessageAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current sequence number for the session.
    member sequence_number : ::Int64, "sequenceNumber", required: true

    define_shape_methods
  end

  # Event emitted when the agent calls a tool.
  class ChatToolCallEvent
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tool call message content.
    member message : ::String, "message"

    # A human-readable description of the tool invocation.
    member event_description : ::String, "eventDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ", event_description="
      @event_description.inspect(io)
      io << ">"
    end
  end

  # Full comment structure returned in responses.
  class Comment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the governance environment the comment belongs to.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The unique identifier of the comment.
    member comment_id : ::String, "commentId", required: true

    # **Required.**
    # The free-text content of the comment.
    member content : ::String, "content", required: true

    # The identifier of the task.
    member task_id : ::String, "taskId"

    # The identity of the principal who added the comment.
    member added_by : ::String, "addedBy"

    # The timestamp when the comment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the comment was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      @environment.inspect(io)
      io << ", project="
      @project.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", framework_version="
      @framework_version.inspect(io)
      io << ", control_id="
      @control_id.inspect(io)
      io << ", comment_id="
      @comment_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", task_id="
      @task_id.inspect(io)
      io << ", added_by="
      @added_by.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # One `ListComments` filter criterion.
  #
  # A result matches if it equals any of the values you give for one
  # attribute, and must match every attribute you name. Repeating an
  # attribute name combines its value lists.
  class CommentFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The comment attribute to match on.
    member name : (AWS::Assurance::CommentFilterName | ::String), "name", converter: AWS::Assurance::Converters::CommentFilterName, required: true

    # **Required.**
    # The values to match the attribute against, compared for exact
    # equality.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # An attribute of a comment that `ListComments` can filter on. The only
  # supported value is `task-id`.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::CommentFilterName, CommentFilterName,
    {TaskId, "task-id", ""},
  )

  # Identifying key for a single comment in a batch request (within the
  # environment and project named in the request).
  class CommentKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The unique identifier of the comment.
    member comment_id : ::String, "commentId", required: true

    define_shape_methods
  end

  # Contains a summary of a comment, without its content or author.
  class CommentSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the governance environment the comment belongs to.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The unique identifier of the comment.
    member comment_id : ::String, "commentId", required: true

    # The identifier of the task.
    member task_id : ::String, "taskId"

    define_shape_methods
  end

  # The effective compliance outcome of a control in a project, independent
  # of the state of any assessment run. Valid values:
  #
  # - `COMPLIANT` – The most recent assessment found that every applicable
  #   requirement is met.
  # - `NEEDS_ATTENTION` – The most recent assessment found at least one
  #   applicable requirement that isn't met. If you then mark that
  #   requirement not applicable, the status doesn't change until the next
  #   assessment.
  # - `NOT_APPLICABLE` – The control, or every one of its requirements,
  #   doesn't apply to the project.
  # - `NOT_ASSESSED` – No finished assessment has produced an outcome for
  #   the control.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ComplianceStatus, ComplianceStatus,
    {Compliant, "COMPLIANT", "Every applicable requirement is met."},
    {NeedsAttention, "NEEDS_ATTENTION", "At least one applicable requirement is not met."},
    {NotApplicable, "NOT_APPLICABLE", "The control is declared not applicable to the project."},
    {NotAssessed, "NOT_ASSESSED", "No assessment has produced an outcome for the control."},
  )

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # A conflict occurred (for example, resource already exists).
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # A filter criterion for `ListEnvironmentConnections`.
  class ConnectionFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The connection attribute to match. The only valid value is
    # `connection-type`, which matches the provider type of the connection,
    # such as `s3`.
    member name : (AWS::Assurance::ConnectionFilterName | ::String), "name", converter: AWS::Assurance::Converters::ConnectionFilterName, required: true

    # **Required.**
    # The values to match the attribute against. A connection matches if its
    # attribute equals any of the values.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # An attribute of a connection that `ListEnvironmentConnections` can
  # filter on.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ConnectionFilterName, ConnectionFilterName,
    {ConnectionType, "connection-type", "The provider the connection is to; see `ConnectionType`."},
  )

  # An item that a connection can access, such as a folder or a file.
  class ConnectionItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the item. To list the contents of the item, pass
    # this value as `parentId`. This doesn't apply to a `FILE`.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of item. Valid values:
    #
    # - `FILE` – A document that you can link as evidence.
    # - `FOLDER` – A folder that contains other items.
    # - `LIBRARY` – A SharePoint document library.
    # - `REPOSITORY` – A GitHub repository.
    # - `SITE` – A SharePoint site.
    member kind : (AWS::Assurance::ConnectionItemKind | ::String), "kind", converter: AWS::Assurance::Converters::ConnectionItemKind, required: true

    # **Required.**
    # The display name of the item.
    member name : ::String, "name", required: true

    # The URL of the item. This field is present for a `FILE`. To add the
    # file as evidence, pass this value as `reference` to `PutEvidence`.
    member url : ::String, "url"

    # The size of the item in bytes. This field is present for a `FILE`.
    member size_bytes : ::Int64, "sizeBytes"

    # The time when the provider last recorded a change to the item. This
    # field is present for a `FILE`.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      io << "[REDACTED]"
      io << ", kind="
      @kind.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", url="
      io << "[REDACTED]"
      io << ", size_bytes="
      @size_bytes.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # The kind of a browsed item, which determines whether you can list the
  # items inside it or link it as evidence. Your code should handle values
  # that aren't listed.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ConnectionItemKind, ConnectionItemKind,
    {Repository, "REPOSITORY", "A source-code repository. Descend to list its default branch contents."},
    {Site, "SITE", "A container of libraries. Descend to list them."},
    {Library, "LIBRARY", "A document library or drive. Descend to list its contents."},
    {Folder, "FOLDER", "A folder. Descend to list its contents."},
    {File, "FILE", "A document, which can be linked as evidence."},
  )

  # Specifies the evidence source of a connection. Set exactly one member.
  module ConnectionProviderConfig
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::Assurance::S3ConnectionConfig},
        {as_github, Variants::Github, AWS::Assurance::GitHubConnectionConfig},
        {as_sharepoint, Variants::Sharepoint, AWS::Assurance::SharePointConnectionConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An Amazon S3 bucket, or a prefix within a bucket.
      class S3
        getter value : AWS::Assurance::S3ConnectionConfig

        def initialize(@value : AWS::Assurance::S3ConnectionConfig)
        end

        include Readers
        override_variant_reader(as_s3, AWS::Assurance::S3ConnectionConfig)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("s3")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A GitHub organization or user account.
      class Github
        getter value : AWS::Assurance::GitHubConnectionConfig

        def initialize(@value : AWS::Assurance::GitHubConnectionConfig)
        end

        include Readers
        override_variant_reader(as_github, AWS::Assurance::GitHubConnectionConfig)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("github")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A SharePoint Online tenant and the sites to read.
      class Sharepoint
        getter value : AWS::Assurance::SharePointConnectionConfig

        def initialize(@value : AWS::Assurance::SharePointConnectionConfig)
        end

        include Readers
        override_variant_reader(as_sharepoint, AWS::Assurance::SharePointConnectionConfig)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("sharepoint")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::S3 | Variants::Github | Variants::Sharepoint | Unknown

    define_variant_factories(
      {s3, S3, AWS::Assurance::S3ConnectionConfig},
      {github, Github, AWS::Assurance::GitHubConnectionConfig},
      {sharepoint, Sharepoint, AWS::Assurance::SharePointConnectionConfig},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "s3"         then Variants::S3.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::S3ConnectionConfig))
                 when "github"     then Variants::Github.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::GitHubConnectionConfig))
                 when "sharepoint" then Variants::Sharepoint.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::SharePointConnectionConfig))
                 else                   (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ConnectionProviderConfig", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ConnectionProviderConfig", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Identifies a connection by the source that it connects to. Exactly one
  # member is set.
  module ConnectionProviderKey
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::Assurance::S3ConnectionKey},
        {as_github, Variants::Github, AWS::Assurance::GitHubConnectionKey},
        {as_sharepoint, Variants::Sharepoint, AWS::Assurance::SharePointConnectionKey},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An Amazon S3 connection, identified by its source URI.
      class S3
        getter value : AWS::Assurance::S3ConnectionKey

        def initialize(@value : AWS::Assurance::S3ConnectionKey)
        end

        include Readers
        override_variant_reader(as_s3, AWS::Assurance::S3ConnectionKey)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("s3")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The account of a GitHub connection.
      class Github
        getter value : AWS::Assurance::GitHubConnectionKey

        def initialize(@value : AWS::Assurance::GitHubConnectionKey)
        end

        include Readers
        override_variant_reader(as_github, AWS::Assurance::GitHubConnectionKey)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("github")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The tenant of a SharePoint connection.
      class Sharepoint
        getter value : AWS::Assurance::SharePointConnectionKey

        def initialize(@value : AWS::Assurance::SharePointConnectionKey)
        end

        include Readers
        override_variant_reader(as_sharepoint, AWS::Assurance::SharePointConnectionKey)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("sharepoint")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::S3 | Variants::Github | Variants::Sharepoint | Unknown

    define_variant_factories(
      {s3, S3, AWS::Assurance::S3ConnectionKey},
      {github, Github, AWS::Assurance::GitHubConnectionKey},
      {sharepoint, Sharepoint, AWS::Assurance::SharePointConnectionKey},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "s3"         then Variants::S3.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::S3ConnectionKey))
                 when "github"     then Variants::Github.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::GitHubConnectionKey))
                 when "sharepoint" then Variants::Sharepoint.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::SharePointConnectionKey))
                 else                   (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ConnectionProviderKey", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ConnectionProviderKey", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The current lifecycle state of the environment connection.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ConnectionStatus, ConnectionStatus,
    {Active, "ACTIVE", "Connection is active and usable."},
    {Pending, "PENDING", "OAuth flow is in progress; not yet usable."},
  )

  # The type of the environment connection.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ConnectionType, ConnectionType,
    {S3, "s3", "Amazon S3 bucket connection for evidence or artifact storage."},
    {Github, "github", "GitHub App installation on an organization or user account."},
    {Sharepoint, "sharepoint", "SharePoint Online, authorized by a Microsoft Entra tenant administrator."},
  )

  # A leaf control within a framework version, with its full attributes
  # including its requirements. To retrieve the attributes of the control
  # group it belongs to, use `GetControlGroup`. To retrieve the other
  # controls in that group, use `ListControls`.
  class Control
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the control.
    member type_ : (AWS::Assurance::ControlType | ::String), "type", converter: AWS::Assurance::Converters::ControlType, required: true

    # The name of the compliance framework.
    member framework : ::String, "framework"

    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId"

    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion"

    # The parent group ID (for example, "A.2" for control "A.2.2").
    member group_id : ::String, "groupId"

    # The human-readable title of the control.
    member title : ::String, "title"

    # A description of the control.
    member description : ::String, "description"

    # The individual checks an assessment scores for this control. Absent
    # when the control has none.
    member requirements : ::Array(AWS::Assurance::Requirement), "requirements"

    # The technical control intents classify how an assessment evaluates
    # this leaf control. Leaf controls only.
    member control_intents : ::Array(::String), "controlIntents"

    # How AWS Assurance evaluates the control. Applies only to leaf
    # controls. Valid values:
    #
    # - `automated-scan` – Evaluates the configuration of your AWS
    #   resources.
    # - `document` – Evaluates the evidence documents that you provide.
    # - `hybrid` – Evaluates both resource configuration and evidence
    #   documents.
    member workflow_type : (AWS::Assurance::WorkflowType | ::String), "workflowType", converter: AWS::Assurance::Converters::WorkflowType

    # The lifecycle status of the control.
    member status : (AWS::Assurance::ReleaseStatus | ::String), "status", converter: AWS::Assurance::Converters::ReleaseStatus

    # The time when you created the control. The response includes it only
    # for controls in custom frameworks.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the control was last modified. Returned for controls in
    # custom frameworks only.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A control group's own attributes, without its child leaf controls. To
  # retrieve the leaf controls within a group, use `ListControls` with the
  # group's `controlId`.
  class ControlGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the control group.
    member type_ : (AWS::Assurance::ControlType | ::String), "type", converter: AWS::Assurance::Converters::ControlType, required: true

    # The name of the compliance framework.
    member framework : ::String, "framework"

    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId"

    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion"

    # The human-readable title of the control group.
    member title : ::String, "title"

    # A description of the control group.
    member description : ::String, "description"

    # The lifecycle status of the control group.
    member status : (AWS::Assurance::ReleaseStatus | ::String), "status", converter: AWS::Assurance::Converters::ReleaseStatus

    define_shape_methods
  end

  # Summary view of a control group, without its child controls. Use
  # ListControls with the group's controlId to retrieve the controls within
  # a group.
  class ControlGroupSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the control group.
    member type_ : (AWS::Assurance::ControlType | ::String), "type", converter: AWS::Assurance::Converters::ControlType, required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The human-readable title of the control group.
    member title : ::String, "title", required: true

    # The name of the compliance framework.
    member framework : ::String, "framework"

    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion"

    # A description of the control group.
    member description : ::String, "description"

    # The lifecycle status of the control group.
    member status : (AWS::Assurance::ReleaseStatus | ::String), "status", converter: AWS::Assurance::Converters::ReleaseStatus

    define_shape_methods
  end

  # Identifying key for a single control in a batch request (within the
  # environment named in the request).
  class ControlKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    define_shape_methods
  end

  # Reference to a specific control within a framework version.
  class ControlReference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The framework identifier.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The framework version.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier within the framework.
    member control_id : ::String, "controlId", required: true

    define_shape_methods
  end

  # A control that an evidence item is linked to, and how the link was
  # created.
  class ControlReferenceDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The framework identifier.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The framework version.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier within the framework.
    member control_id : ::String, "controlId", required: true

    # The source of the link. The value is one of the following:
    #
    # - `AUTO` – AWS Assurance added the link based on the evidence
    #   content.
    # - `MANUAL` – You added the link.
    member link_source : (AWS::Assurance::LinkSource | ::String), "linkSource", converter: AWS::Assurance::Converters::LinkSource

    define_shape_methods
  end

  # A summary of a leaf control returned by `ListControls`, including
  # identity and display attributes. To retrieve requirements and control
  # intents, use `GetControl` or `BatchGetControl`.
  class ControlSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the control.
    member type_ : (AWS::Assurance::ControlType | ::String), "type", converter: AWS::Assurance::Converters::ControlType, required: true

    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId"

    # The human-readable title of the control.
    member title : ::String, "title"

    # A description of the control.
    member description : ::String, "description"

    # How AWS Assurance evaluates the control. Applies only to leaf
    # controls. Valid values:
    #
    # - `automated-scan` – Evaluates the configuration of your AWS
    #   resources.
    # - `document` – Evaluates the evidence documents that you provide.
    # - `hybrid` – Evaluates both resource configuration and evidence
    #   documents.
    member workflow_type : (AWS::Assurance::WorkflowType | ::String), "workflowType", converter: AWS::Assurance::Converters::WorkflowType

    # The lifecycle status of the control.
    member status : (AWS::Assurance::ReleaseStatus | ::String), "status", converter: AWS::Assurance::Converters::ReleaseStatus

    define_shape_methods
  end

  # The type of the control.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ControlType, ControlType,
    {Managed, "MANAGED", ""},
    {Custom, "CUSTOM", ""},
  )

  # Specifies whether the environment's resource inventory has finished
  # loading.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::CoverageStatus, CoverageStatus,
    {Complete, "COMPLETE", ""},
    {Partial, "PARTIAL", ""},
  )

  class CreateCommentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # The identifier of the task to scope the comment to. Optional.
    member task_id : ::String, "taskId"

    # The free-text content of the comment.
    member content : ::String, "content"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_arn="
      @environment_arn.inspect(io)
      io << ", project="
      @project.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", framework_version="
      @framework_version.inspect(io)
      io << ", control_id="
      @control_id.inspect(io)
      io << ", task_id="
      @task_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateCommentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the comment.
    member comment_id : ::String, "commentId", required: true

    define_shape_methods
  end

  class CreateControlGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control group ID (for example, "A.1").
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The display name for the control group.
    member title : ::String, "title", required: true

    # A description of the control group.
    member description : ::String, "description"

    # The ordering key that determines the display sequence within the
    # framework.
    member display_order : ::Int32, "displayOrder"

    define_shape_methods
  end

  class CreateControlGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CreateControlRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The identifier of the parent control group.
    member parent_control_id : ::String, "parentControlId", required: true

    # **Required.**
    # The display name for the control.
    member title : ::String, "title", required: true

    # A description of the control.
    member description : ::String, "description"

    # The individual checks an assessment scores for this control. Assign
    # each one an `id` that findings, assessment results, and remediation
    # tasks reference.
    member requirements : ::Array(AWS::Assurance::Requirement), "requirements"

    # The ordering key that determines the display sequence within the
    # framework.
    member display_order : ::Int32, "displayOrder"

    # The technical control intents that classify how an assessment
    # evaluates this leaf control. Supplying at least one intent makes the
    # control eligible for automated scanning. Leaf controls only.
    member control_intents : ::Array(::String), "controlIntents"

    # The optional evaluation workflow type. When omitted and controlIntents
    # are present, the service defaults this to automated-scan. Leaf
    # controls only.
    member workflow_type : (AWS::Assurance::WorkflowType | ::String), "workflowType", converter: AWS::Assurance::Converters::WorkflowType

    define_shape_methods
  end

  class CreateControlResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CreateEnvironmentConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The evidence source to connect. Set exactly one member.
    member provider_config : AWS::Assurance::ConnectionProviderConfig::Type, "providerConfig", converter: AWS::Assurance::ConnectionProviderConfig, required: true

    define_shape_methods
  end

  class CreateEnvironmentConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status of the connection. To get the other attributes of the
    # connection, call `ListEnvironmentConnections`.
    member status : (AWS::Assurance::ConnectionStatus | ::String), "status", converter: AWS::Assurance::Converters::ConnectionStatus, required: true

    # The URL to open in a browser to approve access at GitHub or Microsoft.
    # The response includes this URL only for a `github` or `sharepoint`
    # connection with a status of `PENDING`. The connection becomes `ACTIVE`
    # after you approve access.
    #
    # The response includes this URL only once. If you lose it, call
    # `CreateEnvironmentConnection` again.
    member authorization_url : ::String, "authorizationUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status="
      @status.inspect(io)
      io << ", authorization_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateEnvironmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "environmentName", required: true

    # A description of the environment.
    member description : ::String, "description"

    # The optional custom domain prefix for the environment portal URL. The
    # prefix must be unique within the AWS Region. If you don't specify a
    # prefix, AWS Assurance uses the environment ID. You can't change the
    # prefix after you create the environment.
    member domain_prefix : ::String, "domainPrefix"

    # The AWS Identity and Access Management (IAM) role that AWS Assurance
    # assumes to issue temporary credentials to operators who use your
    # application. You must specify this role to support operator sessions.
    # The role's trust policy must allow the AWS Assurance service principal
    # to call `sts:AssumeRole`.
    member operator_role : ::String, "operatorRole"

    # The identity store configuration.
    member identity_store : AWS::Assurance::IdentityStoreConfig, "identityStore"

    # The ARN of an optional AWS KMS key that encrypts evidence. The AWS
    # Assurance service role must have `kms:Decrypt` and
    # `kms:GenerateDataKey` permissions on this key.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The AWS Regions to evaluate across. When empty or omitted, the
    # environment evaluates all generally available Regions in the
    # partition. Applies to all accounts in scope.
    member regions : ::Array(::String), "regions"

    # The set of AWS accounts that the new environment evaluates. If you
    # omit the scope, AWS Assurance uses `SINGLE_ACCOUNT`. Valid values:
    #
    # - `ORGANIZATION` – Evaluates the member accounts in your
    #   organization in AWS Organizations. Call this operation from the
    #   management account or a delegated administrator account, with
    #   trusted access for AWS Assurance turned on.
    # - `SINGLE_ACCOUNT` – Evaluates only the account where you create the
    #   environment.
    member environment_scope : (AWS::Assurance::EnvironmentScope | ::String), "environmentScope", converter: AWS::Assurance::Converters::EnvironmentScope

    # The organizational units to scope the organization environment's
    # evaluation to. Only valid when the environment scope is ORGANIZATION.
    # When omitted, the entire organization is in scope. Must contain at
    # least one OU when provided. Accounts in nested OUs under a listed OU
    # are included.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # The tags attached to the resource, as key-value pairs.
    member tags : ::Array(AWS::Assurance::Tag), "tags"

    define_shape_methods
  end

  class CreateEnvironmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the newly created governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    define_shape_methods
  end

  class CreateFrameworkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the framework. The name must not start with `AWS:`.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version that you assign to the framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # The human-readable title of the framework.
    member title : ::String, "title"

    # A description of the framework.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateFrameworkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the compliance framework.
    member framework : AWS::Assurance::Framework, "framework", required: true

    define_shape_methods
  end

  class CreateInvitationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The ID of the invited AWS account.
    member invitee_account_id : ::String, "inviteeAccountId", required: true

    define_shape_methods
  end

  class CreateInvitationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The lifecycle state of the created invitation. PENDING for a freshly
    # created invitation. If an active invitation already exists for the
    # same environment and account, the operation returns the current state
    # (for example, ACTIVE) unchanged.
    member status : (AWS::Assurance::InvitationStatus | ::String), "status", converter: AWS::Assurance::Converters::InvitationStatus, required: true

    # The time when the invitation expires if not accepted.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreatePermissionSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the permission set.
    member name : ::String, "name", required: true

    # A description of the permission set.
    member description : ::String, "description"

    # **Required.**
    # The permissions granted by the permission set.
    member permissions : ::Array(::String), "permissions", required: true

    define_shape_methods
  end

  class CreatePermissionSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the newly created permission set.
    member permission_set_id : ::String, "permissionSetId", required: true

    define_shape_methods
  end

  class CreateProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # The filters that determine which resources are in scope.
    member resource_filters : ::Array(::String), "resourceFilters"

    define_shape_methods
  end

  class CreateProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the project.
    member project : ::String, "project"

    # The filters that determine which resources are in scope.
    member resource_filters : ::Array(::String), "resourceFilters"

    define_shape_methods
  end

  class DeleteCommentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The unique identifier of the comment.
    member comment_id : ::String, "commentId", required: true

    define_shape_methods
  end

  class DeleteCommentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteControlGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    define_shape_methods
  end

  class DeleteControlGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteControlRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    define_shape_methods
  end

  class DeleteControlResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteEnvironmentConnectionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The ID of the GitHub or SharePoint connection to delete, as returned
    # by `ListEnvironmentConnections`. An Amazon S3 connection has no ID. To
    # delete one, use `providerConfig`.
    #
    # Specify either `connectionId` or `providerConfig`, but not both.
    member connection_id : ::String, "connectionId"

    # The connection to delete, identified by the source that it connects
    # to.
    member provider_config : AWS::Assurance::ConnectionProviderKey::Type, "providerConfig", converter: AWS::Assurance::ConnectionProviderKey

    define_shape_methods
  end

  class DeleteEnvironmentConnectionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteEnvironmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    define_shape_methods
  end

  class DeleteEnvironmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteEvidenceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The unique identifier of the evidence item.
    member evidence_id : ::String, "evidenceId", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    define_shape_methods
  end

  class DeleteEvidenceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteFrameworkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    define_shape_methods
  end

  class DeleteFrameworkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteInvitationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The invited or connected account whose invitation or connection to
    # delete.
    member invitee_account_id : ::String, "inviteeAccountId", required: true

    define_shape_methods
  end

  class DeleteInvitationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeletePermissionSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The identifier of the permission set.
    member permission_set_id : ::String, "permissionSetId", required: true

    define_shape_methods
  end

  class DeletePermissionSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    define_shape_methods
  end

  class DeleteProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A human-readable confirmation message describing the deletion result.
    member message : ::String, "message"

    define_shape_methods
  end

  class DeregisterOrganizationDelegatedAdminRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The 12-digit AWS account ID of the delegated administrator to
    # deregister. Must currently be registered as a delegated administrator
    # for AWS Assurance in the caller's organization.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  class DeregisterOrganizationDelegatedAdminResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The account ID that was deregistered.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The ID of the organization that AWS Assurance removed the delegated
    # administrator from.
    member organization_id : ::String, "organizationId", required: true

    define_shape_methods
  end

  class DisableFrameworkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    define_shape_methods
  end

  class DisableFrameworkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the governance environment the framework belongs to.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The name of the project that the framework was disabled for.
    member project : ::String, "project", required: true

    define_shape_methods
  end

  # A resource that is in scope for an environment, project, or control, as
  # returned by `ListDiscoveredResources` and `ListControlResources`.
  class DiscoveredResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier (typically the ARN) of the resource.
    member resource_identifier : ::String, "resourceIdentifier", required: true

    # **Required.**
    # The resource type, in lowercase `service:type` form (for example,
    # `s3:bucket`). This is the form that `resourcetype:` filters use.
    member resource_type : ::String, "resourceType", required: true

    # The AWS account the resource belongs to.
    member account_id : ::String, "accountId"

    # The AWS Region that the resource is in. The value is `global` for
    # global resources such as IAM.
    member region : ::String, "region"

    define_shape_methods
  end

  class EnableFrameworkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion"

    # The way that assessments run for the framework. The default is
    # `SCHEDULED`.
    #
    # - `CONTINUOUS` – Runs assessments when a relevant change occurs.
    # - `SCHEDULED` – Runs assessments on a recurring schedule.
    member assessment_mode : (AWS::Assurance::AssessmentMode | ::String), "assessmentMode", converter: AWS::Assurance::Converters::AssessmentMode

    define_shape_methods
  end

  class EnableFrameworkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the governance environment the framework belongs to.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The type of the compliance framework.
    member type_ : (AWS::Assurance::FrameworkType | ::String), "type", converter: AWS::Assurance::Converters::FrameworkType, required: true

    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion"

    # The way that assessments run for the framework. This field is empty if
    # assessment modes aren't available for your account.
    member assessment_mode : (AWS::Assurance::AssessmentMode | ::String), "assessmentMode", converter: AWS::Assurance::Converters::AssessmentMode

    define_shape_methods
  end

  # One `ListEnabledFrameworks` filter criterion.
  #
  # A result matches if it equals any of the values you give for one
  # attribute, and must match every attribute you name. Repeating an
  # attribute name combines its value lists.
  class EnabledFrameworkFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The enabled-framework attribute to match on.
    member name : (AWS::Assurance::EnabledFrameworkFilterName | ::String), "name", converter: AWS::Assurance::Converters::EnabledFrameworkFilterName, required: true

    # **Required.**
    # The values to match the attribute against, compared for exact
    # equality.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # An attribute of an enabled framework that `ListEnabledFrameworks` can
  # filter on. To filter by project, use the `project` parameter instead.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::EnabledFrameworkFilterName, EnabledFrameworkFilterName,
    {Framework, "framework", ""},
    {FrameworkVersion, "framework-version", ""},
    {Project, "project", ""},
    {Type, "type", ""},
  )

  # Summary of an enabled framework record.
  class EnabledFrameworkSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the compliance framework.
    member framework : ::String, "framework"

    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion"

    # The way that assessments run for the framework. This field is empty if
    # assessment modes aren't available for your account.
    member assessment_mode : (AWS::Assurance::AssessmentMode | ::String), "assessmentMode", converter: AWS::Assurance::Converters::AssessmentMode

    # The name of the project.
    member project : ::String, "project"

    # The type of the compliance framework.
    member type_ : (AWS::Assurance::FrameworkType | ::String), "type", converter: AWS::Assurance::Converters::FrameworkType

    # The timestamp when the framework was enabled.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the enablement was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains details about a governance environment, including its
  # configuration, connected identity store, service role, evaluation scope,
  # and lifecycle status.
  class Environment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The current lifecycle state of the environment.
    member status : (AWS::Assurance::EnvironmentStatus | ::String), "status", converter: AWS::Assurance::Converters::EnvironmentStatus, required: true

    # The name of the environment.
    member environment_name : ::String, "environmentName"

    # A description of the environment.
    member description : ::String, "description"

    # The identity store configuration.
    member identity_store : AWS::Assurance::IdentityStoreInfo, "identityStore"

    # The optional custom domain prefix for the environment portal URL. The
    # prefix must be unique within the AWS Region. If you don't specify a
    # prefix, AWS Assurance uses the environment ID. You can't change the
    # prefix after you create the environment.
    member domain_prefix : ::String, "domainPrefix"

    # The IAM role AWS Assurance assumes to discover and evaluate the
    # account's resources. Not set for ORGANIZATION environments, which
    # always use the AWS Assurance service-linked role
    # (AWSServiceRoleForAssurance) in each member account.
    member service_role : ::String, "serviceRole"

    # The IAM role assumed to issue temporary credentials for operator
    # application users (both IAM and IAM Identity Center flows). Trust
    # policy must allow the AWS Assurance service principal to
    # sts:AssumeRole.
    member operator_role : ::String, "operatorRole"

    # The ARN of a customer managed AWS KMS key used to encrypt evidence at
    # rest. When set, the service encrypts new evidence uploads using this
    # key.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The AWS Regions in scope for evaluation. When empty or omitted, the
    # environment evaluates all generally available Regions in the
    # partition. Applies to all accounts.
    member regions : ::Array(::String), "regions"

    # The set of AWS accounts this environment evaluates (read-only).
    member environment_scope : (AWS::Assurance::EnvironmentScope | ::String), "environmentScope", converter: AWS::Assurance::Converters::EnvironmentScope

    # The organizational units this environment's evaluation is scoped to.
    # Only present on organization environments. When absent, the entire
    # organization is in scope. Accounts in nested OUs under a listed OU are
    # included.
    member organizational_unit_ids : ::Array(::String), "organizationalUnitIds"

    # The evidence bucket location. Read-only. To configure evidence
    # sources, use `CreateEnvironmentConnection`.
    member evidence_location : ::String, "evidenceLocation"

    # The tags attached to the resource, as key-value pairs.
    member tags : ::Array(AWS::Assurance::Tag), "tags"

    # The timestamp when the environment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the environment was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Summary view of a single environment connection.
  class EnvironmentConnectionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of provider for the connection.
    member connection_type : (AWS::Assurance::ConnectionType | ::String), "connectionType", converter: AWS::Assurance::Converters::ConnectionType, required: true

    # **Required.**
    # The current lifecycle state of the environment connection.
    member status : (AWS::Assurance::ConnectionStatus | ::String), "status", converter: AWS::Assurance::Converters::ConnectionStatus, required: true

    # The ID of the connection. Pass it as `connectionId` to
    # `ListConnectionItems`, `PutEvidence`, and
    # `DeleteEnvironmentConnection`. An environment can have more than one
    # connection to the same provider, and this ID identifies one of them.
    #
    # An Amazon S3 connection doesn't have this value. To identify an Amazon
    # S3 connection, use `s3.sourceUri`.
    member connection_id : ::String, "connectionId"

    # The configuration of an Amazon S3 connection. Present when
    # `connectionType` is `s3`.
    member s3 : AWS::Assurance::S3ConnectionDetails, "s3"

    # The configuration of a GitHub connection. The summary includes this
    # field when `connectionType` is `github`.
    member github : AWS::Assurance::GitHubConnectionDetails, "github"

    # The configuration of a SharePoint connection. The summary includes
    # this field when `connectionType` is `sharepoint`.
    member sharepoint : AWS::Assurance::SharePointConnectionDetails, "sharepoint"

    # The timestamp when the connection was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The criteria used to identify the environment. Provide exactly one of
  # `environmentArn` or `domain`.
  module EnvironmentLookup
    module Readers
      define_variant_readers(
        {as_environment_arn, Variants::EnvironmentArn, ::String},
        {as_domain, Variants::Domain, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Specifies lookup by environment ARN.
      class EnvironmentArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_environment_arn, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("environmentArn")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Specifies lookup by domain prefix or UUID.
      class Domain
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_domain, ::String)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("domain")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::EnvironmentArn | Variants::Domain | Unknown

    define_variant_factories(
      {environment_arn, EnvironmentArn, ::String},
      {domain, Domain, ::String},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "environmentArn" then Variants::EnvironmentArn.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 when "domain"         then Variants::Domain.new(::AWS::Core::CBOR.read_value(decoder, ::String))
                 else                       (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("EnvironmentLookup", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("EnvironmentLookup", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The set of AWS accounts that a governance environment evaluates. Your
  # code should handle values that aren't listed.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::EnvironmentScope, EnvironmentScope,
    {Organization, "ORGANIZATION", "Evaluates the member accounts of the AWS Organization that owns the\nenvironment. The environment lives in the organization's management\naccount, which must have AWS Assurance trusted access enabled. May be\nnarrowed to specific organizational units with organizationalUnitIds."},
    {SingleAccount, "SINGLE_ACCOUNT", "Evaluates only the single account that owns the environment."},
  )

  # The current lifecycle state of the environment.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::EnvironmentStatus, EnvironmentStatus,
    {Created, "CREATED", ""},
  )

  # Summary of a governance environment, containing only limited
  # information.
  class EnvironmentSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the environment.
    member environment_id : ::String, "environmentId", required: true

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The current lifecycle state of the environment.
    member status : (AWS::Assurance::EnvironmentStatus | ::String), "status", converter: AWS::Assurance::Converters::EnvironmentStatus, required: true

    define_shape_methods
  end

  # One `ListEvidence` filter criterion.
  #
  # A result matches if it equals any of the values you give for one
  # attribute, and must match every attribute you name. Repeating an
  # attribute name combines its value lists.
  class EvidenceFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The evidence attribute to match on.
    member name : (AWS::Assurance::EvidenceFilterName | ::String), "name", converter: AWS::Assurance::Converters::EvidenceFilterName, required: true

    # **Required.**
    # The values to match the attribute against, compared for exact
    # equality.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # An attribute of an evidence item that `ListEvidence` can filter on. The
  # `framework`, `framework-version`, and `control-id` filters match an
  # evidence item when one of its linked controls matches all of them.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::EvidenceFilterName, EvidenceFilterName,
    {EvidenceId, "evidence-id", ""},
    {Status, "status", ""},
    {Framework, "framework", ""},
    {FrameworkVersion, "framework-version", ""},
    {ControlId, "control-id", ""},
    {Purpose, "purpose", "What the evidence is for; see `EvidencePurpose`."},
    {ConnectionType, "connection-type", "The environment connection type used to read reference evidence."},
  )

  # What an evidence item is for, which determines whether it can support a
  # control. You set the purpose when you add the evidence, and every later
  # version keeps it. Your code should handle values that aren't listed.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::EvidencePurpose, EvidencePurpose,
    {ControlEvidence, "CONTROL_EVIDENCE", "Evidence that supports controls. It can be linked to controls, manually or\nautomatically, and assessments evaluate it against the controls it is\nlinked to."},
    {ScanEvidence, "SCAN_EVIDENCE", "A scan result that AWS Assurance produced during an assessment. It cannot\nbe linked to controls. Set by AWS Assurance; cannot be requested."},
    {FrameworkSource, "FRAMEWORK_SOURCE", "A document a custom framework was created from, such as an uploaded\nstandard or control catalog. It is stored so the framework can be read\nfrom it, but it cannot be linked to controls."},
  )

  # The lifecycle or scan state of an evidence item. Your code should handle
  # values that aren't listed.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::EvidenceStatus, EvidenceStatus,
    {Valid, "VALID", "Upload verified and (for scanned paths) clean — downloadable,\nassessable, classifiable. An auto-link analysis may be in progress."},
    {Scanning, "SCANNING", "Evidence stored but awaiting malware scan result — blocked from\ndownload/assess/classify."},
    {Quarantined, "QUARANTINED", "Malware detected (by the async scan or the lazy GuardDuty tag check) —\npermanently blocked from download/assess/classify."},
    {ScanFailed, "SCAN_FAILED", "Scan could not complete (e.g. password-protected/unsupported) —\ndownloadable with warning, manual link only."},
    {NotAutoAnalyzed, "NOT_AUTO_ANALYZED", "Content too large/complex to auto-analyze — stored, downloadable,\nassessable, manual link only."},
    {ValidAutoAnalyzed, "VALID_AUTO_ANALYZED", "Evidence passed malware scanning AND was auto-analyzed by the classifier\n(auto control links suggested). Behaves as a valid, downloadable,\nassessable state — same as VALID."},
  )

  # Summary view of an evidence item in list results.
  class EvidenceSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the evidence item.
    member evidence_id : ::String, "evidenceId", required: true

    # **Required.**
    # The version number of the evidence.
    member version : ::Int32, "version", required: true

    # **Required.**
    # The human-readable title of the evidence.
    member title : ::String, "title", required: true

    # The name of the project.
    member project : ::String, "project"

    # The timestamp when the evidence was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the evidence was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the evidence item.
    member status : (AWS::Assurance::EvidenceStatus | ::String), "status", converter: AWS::Assurance::Converters::EvidenceStatus

    # The controls this evidence is linked to.
    member linked_controls : ::Array(AWS::Assurance::ControlReferenceDetail), "linkedControls"

    # The principal that supplied this evidence.
    member uploaded_by : ::String, "uploadedBy"

    # The environment connection type used to read this reference evidence.
    # Absent for direct uploads.
    member connection_type : (AWS::Assurance::ConnectionType | ::String), "connectionType", converter: AWS::Assurance::Converters::ConnectionType

    # The auto-linking mode in effect for the evidence. AWS Assurance sets
    # it when you add the evidence, or sets it to `AUTO` when you start a
    # new analysis with `UpdateEvidence`.
    member link_mode : (AWS::Assurance::LinkMode | ::String), "linkMode", converter: AWS::Assurance::Converters::LinkMode

    # What the evidence is for. AWS Assurance sets the purpose when you add
    # the evidence.
    member purpose : (AWS::Assurance::EvidencePurpose | ::String), "purpose", converter: AWS::Assurance::Converters::EvidencePurpose

    # The time when the most recent automatic linking analysis of this
    # evidence version started. For the result, see `status`. This field is
    # absent if no analysis of this version has started.
    member last_auto_analysis_started_at : ::Time, "lastAutoAnalysisStartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " evidence_id="
      @evidence_id.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", project="
      @project.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", linked_controls="
      @linked_controls.inspect(io)
      io << ", uploaded_by="
      @uploaded_by.inspect(io)
      io << ", connection_type="
      @connection_type.inspect(io)
      io << ", link_mode="
      @link_mode.inspect(io)
      io << ", purpose="
      @purpose.inspect(io)
      io << ", last_auto_analysis_started_at="
      @last_auto_analysis_started_at.inspect(io)
      io << ">"
    end
  end

  # Why an assessment report export failed.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ExportFailureReason, ExportFailureReason,
    {SystemError, "SYSTEM_ERROR", "The service could not prepare the report. Start a new export to retry."},
    {EncryptedContentUnreadable, "ENCRYPTED_CONTENT_UNREADABLE", "The service could not decrypt the environment's content with its KMS key.\nRestore access to the key before starting a new export."},
  )

  # The lifecycle state of an assessment report export.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ExportStatus, ExportStatus,
    {Queued, "QUEUED", "The export is accepted and waiting to start."},
    {InProgress, "IN_PROGRESS", "The report is being prepared."},
    {Completed, "COMPLETED", "The report is ready to retrieve with `GetAssessmentReportContent`."},
    {Failed, "FAILED", "The report could not be prepared. `failureReason` says why."},
  )

  # Contains details about a compliance framework, including its name,
  # version, type (MANAGED or CUSTOM), status, and the environment it
  # belongs to.
  class Framework
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the compliance framework.
    member type_ : (AWS::Assurance::FrameworkType | ::String), "type", converter: AWS::Assurance::Converters::FrameworkType, required: true

    # The name of the framework. Names that begin with `AWS:` are reserved
    # for AWS managed frameworks.
    member framework_name : ::String, "frameworkName"

    # The governance environment the framework belongs to. Present for
    # CUSTOM frameworks.
    member environment : ::String, "environment"

    # The version that you assigned to the framework.
    member framework_version : ::String, "frameworkVersion"

    # The human-readable title of the framework.
    member title : ::String, "title"

    # The optional description of the framework.
    member description : ::String, "description"

    # The lifecycle status of the framework.
    member status : (AWS::Assurance::ReleaseStatus | ::String), "status", converter: AWS::Assurance::Converters::ReleaseStatus

    # The timestamp when the framework was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the framework was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Summary of a framework resource.
  class FrameworkSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the compliance framework.
    member type_ : (AWS::Assurance::FrameworkType | ::String), "type", converter: AWS::Assurance::Converters::FrameworkType, required: true

    # The name of the compliance framework.
    member framework : ::String, "framework"

    # The name of the governance environment the framework belongs to.
    member environment : ::String, "environment"

    # The framework version.
    member framework_version : ::String, "frameworkVersion"

    # The human-readable title of the framework.
    member title : ::String, "title"

    # The lifecycle status of the framework.
    member status : (AWS::Assurance::ReleaseStatus | ::String), "status", converter: AWS::Assurance::Converters::ReleaseStatus

    define_shape_methods
  end

  # The type of the compliance framework.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::FrameworkType, FrameworkType,
    {Managed, "MANAGED", ""},
    {Custom, "CUSTOM", ""},
  )

  class GetAnnotationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The identifier of the assessment.
    member assessment_id : ::String, "assessmentId", required: true

    # **Required.**
    # The identifier of the evidence the annotation applies to.
    member evidence_id : ::String, "evidenceId", required: true

    # **Required.**
    # The version number of the evidence the annotation applies to.
    member evidence_version : ::Int32, "evidenceVersion", required: true

    define_shape_methods
  end

  class GetAnnotationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The identifier of the assessment.
    member assessment_id : ::String, "assessmentId", required: true

    # **Required.**
    # The identifier of the evidence the annotation applies to.
    member evidence_id : ::String, "evidenceId", required: true

    # **Required.**
    # The version number of the evidence the annotation applies to.
    member evidence_version : ::Int32, "evidenceVersion", required: true

    # The free-text reviewer note attached to the evidence.
    member notes : ::String, "notes"

    # The timestamp when the annotation was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_arn="
      @environment_arn.inspect(io)
      io << ", project="
      @project.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", framework_version="
      @framework_version.inspect(io)
      io << ", control_id="
      @control_id.inspect(io)
      io << ", assessment_id="
      @assessment_id.inspect(io)
      io << ", evidence_id="
      @evidence_id.inspect(io)
      io << ", evidence_version="
      @evidence_version.inspect(io)
      io << ", notes="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  class GetAssessmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The identifier of the assessment.
    member assessment_id : ::String, "assessmentId", required: true

    define_shape_methods
  end

  class GetAssessmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the assessment.
    member assessment_id : ::String, "assessmentId", required: true

    # **Required.**
    # The name of the governance environment the assessment belongs to.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The canonical state of the assessment.
    member status : (AWS::Assurance::AssessmentStatus | ::String), "status", converter: AWS::Assurance::Converters::AssessmentStatus, required: true

    # **Required.**
    # The timestamp when the assessment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp when the assessment was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The detailed result of the assessment.
    member result : ::String, "result"

    # The numeric percentage score of the assessment outcome.
    member outcome_percentage : ::Float32, "outcomePercentage", converter: AWS::JSON::Float32Converter

    # The optional user-provided context or guidance for the assessment
    # evaluation.
    member context : ::String, "context"

    # A summary of the assessment across an organization. While the
    # assessment is IN_PROGRESS, `totalAccounts` and `evaluatedAccounts`
    # report progress; the full summary is available once the assessment
    # finalizes. Omitted for single-account assessments.
    member organization_summary : AWS::Assurance::OrganizationSummary, "organizationSummary"

    # The event that started the assessment. The `trigger` field of the
    # `StartAssessment` event in your AWS CloudTrail logs has the same
    # value.
    #
    # - `SCHEDULE` – The framework's assessment schedule.
    # - `DETECTED_CHANGE` – A relevant change to your resources.
    # - `USER_ACTION` – A `StartAssessment` call.
    #
    # This field is empty for assessments that ran before this value was
    # available, or if the value isn't available for your account.
    member trigger : (AWS::Assurance::AssessmentTrigger | ::String), "trigger", converter: AWS::Assurance::Converters::AssessmentTrigger

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " assessment_id="
      @assessment_id.inspect(io)
      io << ", environment="
      @environment.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", framework_version="
      @framework_version.inspect(io)
      io << ", control_id="
      @control_id.inspect(io)
      io << ", project="
      @project.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", result="
      io << "[REDACTED]"
      io << ", outcome_percentage="
      @outcome_percentage.inspect(io)
      io << ", context="
      @context.inspect(io)
      io << ", organization_summary="
      io << "[REDACTED]"
      io << ", trigger="
      @trigger.inspect(io)
      io << ">"
    end
  end

  # Input for `GetAssessmentReportContent`.
  class GetAssessmentReportContentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The project the export belongs to.
    member project : ::String, "project", required: true

    # **Required.**
    # The identifier of an export that has the status `COMPLETED`.
    member export_id : ::String, "exportId", required: true

    define_shape_methods
  end

  # Output of `GetAssessmentReportContent`: the prepared report.
  class GetAssessmentReportContentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The report file.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The media type of the report. The only value is `PDF`.
    member content_type : (AWS::Assurance::AssessmentReportContentType | ::String), "contentType", converter: AWS::Assurance::Converters::AssessmentReportContentType, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ">"
    end
  end

  # Input for `GetAssessmentReportExport`.
  class GetAssessmentReportExportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The project the export belongs to.
    member project : ::String, "project", required: true

    # **Required.**
    # The identifier of the export.
    member export_id : ::String, "exportId", required: true

    define_shape_methods
  end

  # Output of `GetAssessmentReportExport`: the state of one export.
  class GetAssessmentReportExportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the export.
    member export_id : ::String, "exportId", required: true

    # **Required.**
    # The status of the export. The status is one of the following values:
    #
    # - `QUEUED` – The export is waiting to start.
    # - `IN_PROGRESS` – AWS Assurance is preparing the report.
    # - `COMPLETED` – The report is ready. Call
    #   `GetAssessmentReportContent` to get it.
    # - `FAILED` – AWS Assurance couldn't prepare the report.
    #   `failureReason` and `failureMessage` describe the failure.
    member status : (AWS::Assurance::ExportStatus | ::String), "status", converter: AWS::Assurance::Converters::ExportStatus, required: true

    # **Required.**
    # The name of the framework the report covers.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The time when the export started.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the export status last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The control that the report covers. This field is absent when the
    # report covers the whole framework.
    member control_ids : ::Array(::String), "controlIds"

    # The reason that the export failed. This field is present only when
    # `status` is `FAILED`. The reason is one of the following values:
    #
    # - `ENCRYPTED_CONTENT_UNREADABLE` – AWS Assurance couldn't decrypt
    #   content that the report needs. Restore access to the environment's
    #   AWS KMS key, and then start a new export.
    # - `SYSTEM_ERROR` – AWS Assurance couldn't prepare the report. Start
    #   a new export to try again.
    member failure_reason : (AWS::Assurance::ExportFailureReason | ::String), "failureReason", converter: AWS::Assurance::Converters::ExportFailureReason

    # A description of the failure. This field is present only when `status`
    # is `FAILED`.
    member failure_message : ::String, "failureMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " export_id="
      @export_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", framework_version="
      @framework_version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", control_ids="
      @control_ids.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ", failure_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetChatMessagesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The identifier of the chat session.
    member session_id : ::String, "sessionId", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetChatMessagesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of chat messages in chronological order.
    member messages : ::Array(AWS::Assurance::ChatMessage), "messages", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " messages="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetCommentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The unique identifier of the comment.
    member comment_id : ::String, "commentId", required: true

    define_shape_methods
  end

  class GetCommentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The comment.
    member comment : AWS::Assurance::Comment, "comment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetControlGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    define_shape_methods
  end

  class GetControlGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The control group.
    member control_group : AWS::Assurance::ControlGroup, "controlGroup", required: true

    define_shape_methods
  end

  class GetControlRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    define_shape_methods
  end

  class GetControlResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The control.
    member control : AWS::Assurance::Control, "control", required: true

    define_shape_methods
  end

  # Input for `GetControlStatus`.
  class GetControlStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The identifier of the control. The control must exist in the framework
    # version.
    member control_id : ::String, "controlId", required: true

    define_shape_methods
  end

  # Output of `GetControlStatus`: the effective status of one control in a
  # project.
  class GetControlStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the control.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The effective compliance status of the control. Valid values:
    #
    # - `COMPLIANT` or `NEEDS_ATTENTION` – Based on the compliance
    #   percentage that the most recent assessment calculated.
    # - `NOT_APPLICABLE` – The control, or every one of its requirements,
    #   is not applicable to the project.
    # - `NOT_ASSESSED` – The most recent assessment hasn't finished, ended
    #   in an error, or found no outcome for any applicable requirement.
    member status : (AWS::Assurance::ComplianceStatus | ::String), "status", converter: AWS::Assurance::Converters::ComplianceStatus, required: true

    # **Required.**
    # The number of the control's requirements that apply to the project.
    member applicable_requirement_count : ::Int32, "applicableRequirementCount", required: true

    # **Required.**
    # The number of the control's requirements whose status is
    # `not_applicable`. The count includes requirements that you declare not
    # applicable, directly or through the control. It also includes
    # requirements that the assessment determines don't apply.
    member excluded_requirement_count : ::Int32, "excludedRequirementCount", required: true

    # **Required.**
    # The effective status of each of the control's requirements, including
    # requirements that are not applicable.
    member requirement_statuses : ::Array(AWS::Assurance::RequirementStatus), "requirementStatuses", required: true

    # The identifier of the control group that contains the control. Absent
    # when the control isn't in a control group.
    member control_group_id : ::String, "controlGroupId"

    # The compliance percentage that the most recent assessment of the
    # control calculated. A decision that you declare after that assessment
    # doesn't change this value. The next assessment calculates a new
    # percentage. Absent when `status` is `NOT_ASSESSED` or
    # `NOT_APPLICABLE`.
    member outcome_percentage : ::Float64, "outcomePercentage", converter: AWS::JSON::Float64Converter

    # The decision declared on the control itself. Absent when no decision
    # is declared on the control. Decisions on individual requirements are
    # returned in `requirementStatuses`.
    member status_override : AWS::Assurance::StatusOverride, "statusOverride"

    # The identifier of the most recent assessment of the control in the
    # project. Absent if no assessment has run for the control.
    member last_assessment_id : ::String, "lastAssessmentId"

    # The time when the most recent assessment of the control was last
    # updated.
    member last_assessed_at : ::Time, "lastAssessedAt", converter: AWS::JSON::EpochSecondsConverter

    # The state of the most recent assessment of the control.
    member last_assessment_status : (AWS::Assurance::AssessmentStatus | ::String), "lastAssessmentStatus", converter: AWS::Assurance::Converters::AssessmentStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " control_id="
      @control_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", applicable_requirement_count="
      @applicable_requirement_count.inspect(io)
      io << ", excluded_requirement_count="
      @excluded_requirement_count.inspect(io)
      io << ", requirement_statuses="
      io << "[REDACTED]"
      io << ", control_group_id="
      @control_group_id.inspect(io)
      io << ", outcome_percentage="
      @outcome_percentage.inspect(io)
      io << ", status_override="
      io << "[REDACTED]"
      io << ", last_assessment_id="
      @last_assessment_id.inspect(io)
      io << ", last_assessed_at="
      @last_assessed_at.inspect(io)
      io << ", last_assessment_status="
      @last_assessment_status.inspect(io)
      io << ">"
    end
  end

  class GetEnvironmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The lookup criteria used to resolve the item.
    member lookup : AWS::Assurance::EnvironmentLookup::Type, "lookup", converter: AWS::Assurance::EnvironmentLookup, required: true

    define_shape_methods
  end

  class GetEnvironmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The governance environment that was retrieved.
    member environment : AWS::Assurance::Environment, "environment", required: true

    define_shape_methods
  end

  # Input for `GetEvidenceContent`.
  class GetEvidenceContentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The unique identifier of the evidence item.
    member evidence_id : ::String, "evidenceId", required: true

    # The version of the evidence to get. To get the latest version, omit
    # this parameter.
    member evidence_version : ::Int32, "evidenceVersion"

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    define_shape_methods
  end

  # Output of `GetEvidenceContent`: the content of one evidence version.
  class GetEvidenceContentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The evidence file content.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The MIME type of the content.
    member content_type : ::String, "contentType", required: true

    # **Required.**
    # The title of the evidence.
    member title : ::String, "title", required: true

    # **Required.**
    # The version number of the evidence that the content belongs to.
    member version : ::Int32, "version", required: true

    # The checksum of the evidence content. Uploaded and Amazon S3 evidence
    # use SHA-256. GitHub evidence uses SHA-1, because GitHub reports
    # content hashes only in SHA-1.
    member checksum : ::String, "checksum"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " content="
      io << "[REDACTED]"
      io << ", content_type="
      @content_type.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", version="
      @version.inspect(io)
      io << ", checksum="
      @checksum.inspect(io)
      io << ">"
    end
  end

  class GetEvidenceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The unique identifier of the evidence item.
    member evidence_id : ::String, "evidenceId", required: true

    # Specifies the version. Omit to get the latest version.
    member evidence_version : ::Int32, "evidenceVersion"

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    define_shape_methods
  end

  class GetEvidenceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the evidence item.
    member evidence_id : ::String, "evidenceId", required: true

    # **Required.**
    # The version number of the evidence.
    member version : ::Int32, "version", required: true

    # **Required.**
    # The human-readable title of the evidence.
    member title : ::String, "title", required: true

    # The optional description of the evidence.
    member description : ::String, "description"

    # The timestamp when the evidence was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the evidence was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The lifecycle status of the evidence.
    member status : (AWS::Assurance::EvidenceStatus | ::String), "status", converter: AWS::Assurance::Converters::EvidenceStatus

    # The checksum of the evidence content. Uploaded and Amazon S3 evidence
    # use SHA-256. GitHub evidence uses SHA-1, because GitHub reports
    # content hashes only in SHA-1.
    member checksum : ::String, "checksum"

    # The external reference URI if this is reference-based evidence.
    member reference : ::String, "reference"

    # The controls this evidence is linked to.
    member linked_controls : ::Array(AWS::Assurance::ControlReferenceDetail), "linkedControls"

    # The principal that supplied this evidence.
    member uploaded_by : ::String, "uploadedBy"

    # The auto-linking mode in effect for the evidence. AWS Assurance sets
    # it when you add the evidence, or sets it to `AUTO` when you start a
    # new analysis with `UpdateEvidence`.
    member link_mode : (AWS::Assurance::LinkMode | ::String), "linkMode", converter: AWS::Assurance::Converters::LinkMode

    # What the evidence is for. AWS Assurance sets the purpose when you add
    # the evidence.
    member purpose : (AWS::Assurance::EvidencePurpose | ::String), "purpose", converter: AWS::Assurance::Converters::EvidencePurpose

    # The time when the most recent automatic linking analysis of this
    # evidence version started. For the result, see `status`. This field is
    # absent if no analysis of this version has started.
    member last_auto_analysis_started_at : ::Time, "lastAutoAnalysisStartedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " evidence_id="
      @evidence_id.inspect(io)
      io << ", version="
      @version.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", checksum="
      @checksum.inspect(io)
      io << ", reference="
      io << "[REDACTED]"
      io << ", linked_controls="
      @linked_controls.inspect(io)
      io << ", uploaded_by="
      @uploaded_by.inspect(io)
      io << ", link_mode="
      @link_mode.inspect(io)
      io << ", purpose="
      @purpose.inspect(io)
      io << ", last_auto_analysis_started_at="
      @last_auto_analysis_started_at.inspect(io)
      io << ">"
    end
  end

  class GetFrameworkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The framework name.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The framework version.
    member framework_version : ::String, "frameworkVersion", required: true

    define_shape_methods
  end

  class GetFrameworkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the compliance framework.
    member framework : AWS::Assurance::Framework, "framework", required: true

    define_shape_methods
  end

  class GetInvitationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the environment the invitation is for.
    member environment_arn : ::String, "environmentArn", required: true

    # The AWS account ID of the invited account. Supply this value when you
    # are the environment owner reading a specific invitee's invitation.
    # Omit it when you are the invited account reading your own invitation
    # for the environment.
    member invitee_account_id : ::String, "inviteeAccountId"

    define_shape_methods
  end

  class GetInvitationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the invited AWS account.
    member invitee_account_id : ::String, "inviteeAccountId", required: true

    # **Required.**
    # The current lifecycle state of the invitation.
    member status : (AWS::Assurance::InvitationStatus | ::String), "status", converter: AWS::Assurance::Converters::InvitationStatus, required: true

    # **Required.**
    # The time when you created the invitation. If you called
    # `CreateInvitation` again after the invitation was rejected, revoked,
    # or expired, this is the time of your most recent call.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ARN of the environment that extended the invitation to you. Use
    # this value to identify the environment or owner account inviting you.
    member environment_arn : ::String, "environmentArn"

    # The ARN of the role that AWS Assurance assumes in the invitee account.
    # Present only when status is ACTIVE.
    member role_arn : ::String, "roleArn"

    # The time when the invitation expires if not accepted.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the invitation last changed state (accept, reject, or
    # revoke).
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetPermissionSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The identifier of the permission set.
    member permission_set_id : ::String, "permissionSetId", required: true

    define_shape_methods
  end

  class GetPermissionSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The permission set.
    member permission_set : AWS::Assurance::PermissionSetDetail, "permissionSet", required: true

    define_shape_methods
  end

  class GetProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    define_shape_methods
  end

  class GetProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the project.
    member project : ::String, "project"

    # The filters that determine which resources are in scope.
    member resource_filters : ::Array(::String), "resourceFilters"

    define_shape_methods
  end

  class GetResourceActivitiesQueryResultsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the environment that the query ran in.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The project that the query ran in.
    member project : ::String, "project", required: true

    # **Required.**
    # The ID of the query, as returned by `StartResourceActivitiesQuery`.
    member query_id : ::String, "queryId", required: true

    # The pagination token returned by a previous request for the same
    # `queryId`. Use it to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return on one page. The default is
    # 50. If more results are available, use the `nextToken` value from the
    # response to get the next page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetResourceActivitiesQueryResultsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The status of the query. Valid values:
    #
    # - `COMPLETE` – The query finished, and the results are available.
    # - `EXPIRED` – The query and its results are no longer available.
    #   Start a new query.
    # - `FAILED` – The query failed, and no results are available.
    # - `RUNNING` – The query is still running. Call the operation again
    #   later.
    member status : (AWS::Assurance::ResourceActivitiesQueryStatus | ::String), "status", converter: AWS::Assurance::Converters::ResourceActivitiesQueryStatus, required: true

    # A page of query results. The response includes this field only when
    # `status` is `COMPLETE` and the query found activity.
    member entries : ::Array(AWS::Assurance::ResourceActivitiesEntry::Type), "entries", converter: AWS::Assurance::ResourceActivitiesEntry::JSONArrayConverter

    # The pagination token for the next page of results. The response
    # includes this field only when `status` is `COMPLETE` and more results
    # are available.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The identifier of the task.
    member task_id : ::String, "taskId", required: true

    define_shape_methods
  end

  class GetTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The task.
    member task : AWS::Assurance::Task, "task", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The GitHub account to connect.
  class GitHubConnectionConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the GitHub organization or user account to connect. You
    # can omit it for the first connection to an account. Specify it if
    # another environment already installed the AWS Assurance app on the
    # account.
    member account : ::String, "account"

    define_shape_methods
  end

  # The GitHub account that a connection reads.
  class GitHubConnectionDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the GitHub organization or user account that has the AWS
    # Assurance app installed.
    member account : ::String, "account", required: true

    define_shape_methods
  end

  # Identifies a GitHub connection by the account that it reads.
  class GitHubConnectionKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the GitHub organization or user account. This is the
    # `github.account` value in `ListEnvironmentConnections`.
    member account : ::String, "account", required: true

    define_shape_methods
  end

  # Identity store configuration you provide when creating or updating an
  # environment. AWS Assurance creates and manages the IAM Identity Center
  # application on your behalf.
  class IdentityStoreConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of your IAM Identity Center instance.
    member instance_arn : ::String, "instanceArn", required: true

    # **Required.**
    # The IAM role assumed through Trusted Identity Propagation to issue
    # temporary credentials for IAM Identity Center users. Trust policy must
    # allow the AWS Assurance service principal to sts:AssumeRole and
    # sts:SetContext.
    member identity_center_role : ::String, "identityCenterRole", required: true

    define_shape_methods
  end

  # Identity store information returned in responses, includes the
  # service-created application ARN.
  class IdentityStoreInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IAM Identity Center application ARN—created and managed by AWS
    # Assurance.
    member application_arn : ::String, "applicationArn"

    # The ARN of your IAM Identity Center instance, as provided at create or
    # update time.
    member instance_arn : ::String, "instanceArn"

    # The AWS Region of the IAM Identity Center instance.
    member region : ::String, "region"

    # The IAM role assumed through Trusted Identity Propagation to issue
    # temporary credentials for IAM Identity Center users.
    member identity_center_role : ::String, "identityCenterRole"

    define_shape_methods
  end

  # Updates the identity store configuration. Provide a new configuration or
  # set `disabled` to remove the current configuration.
  module IdentityStoreUpdate
    module Readers
      define_variant_readers(
        {as_config, Variants::Config, AWS::Assurance::IdentityStoreConfig},
        {as_disabled, Variants::Disabled, ::Bool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The new identity store configuration to apply.
      class Config
        getter value : AWS::Assurance::IdentityStoreConfig

        def initialize(@value : AWS::Assurance::IdentityStoreConfig)
        end

        include Readers
        override_variant_reader(as_config, AWS::Assurance::IdentityStoreConfig)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("config")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Specifies whether to disable or remove identity store configuration.
      class Disabled
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_disabled, ::Bool)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("disabled")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Config | Variants::Disabled | Unknown

    define_variant_factories(
      {config, Config, AWS::Assurance::IdentityStoreConfig},
      {disabled, Disabled, ::Bool},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "config"   then Variants::Config.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::IdentityStoreConfig))
                 when "disabled" then Variants::Disabled.new(::AWS::Core::CBOR.read_value(decoder, ::Bool))
                 else                 (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IdentityStoreUpdate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("IdentityStoreUpdate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A summary of an inbound invitation as returned by
  # `ListInboundInvitations`. Because the operation returns only your own
  # invitations, the invitee account ID is omitted.
  class InboundInvitationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The full ARN of the environment that extended the invitation to you.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The current lifecycle state of the invitation.
    member status : (AWS::Assurance::InvitationStatus | ::String), "status", converter: AWS::Assurance::Converters::InvitationStatus, required: true

    # The time when the invitation expires if not accepted. Present only
    # while the invitation is PENDING.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct IntegrityExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The evidence item failed integrity verification. The evidence content
  # might have been modified or the version might no longer be available.
  # Verify the evidence item and try your request again.
  class IntegrityException < ServiceError
    cbor_error IntegrityExceptionPayload, message: message
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  # The current lifecycle state of the invitation.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::InvitationStatus, InvitationStatus,
    {Pending, "PENDING", "Created by Account A; awaiting Account B acceptance."},
    {Active, "ACTIVE", "Accepted by Account B and the AWS Assurance service-linked role is\nassumable. The cross-account connection is live."},
    {Rejected, "REJECTED", "Declined by Account B."},
    {Revoked, "REVOKED", "Withdrawn by Account A before acceptance (or unlinked after)."},
    {Expired, "EXPIRED", "Expired before acceptance (past expiresAt)."},
  )

  # A summary view of an invitation returned in list responses. Additional
  # fields (such as `roleArn` and `updatedAt`) are available through
  # `GetInvitation`.
  class InvitationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the invited AWS account.
    member invitee_account_id : ::String, "inviteeAccountId", required: true

    # **Required.**
    # The current lifecycle state of the invitation.
    member status : (AWS::Assurance::InvitationStatus | ::String), "status", converter: AWS::Assurance::Converters::InvitationStatus, required: true

    # The time when the invitation expires if not accepted. Present only
    # while the invitation is PENDING.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The kind of journal record. Your code should handle values that aren't
  # listed.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::JournalRecordType, JournalRecordType,
    {PhaseStart, "phase_start", "An assessment phase began. Content carries the originating graph node."},
    {Narrative, "narrative", "Customer-facing prose for a phase — either its opening intro or its\nclosing conclusion, distinguished by `content.type`."},
    {Thinking, "thinking", "The model's reasoning for a phase, captured on phase completion."},
    {ToolStart, "tool_start", "A customer-visible tool call was invoked."},
    {ToolResult, "tool_result", "A customer-visible tool call returned, successfully or with an error."},
    {ExecutedScanPlan, "executed_scan_plan", "Resource scope covered by an executed scan plan. A single scan emits a\nmanifest record followed by chunk records, correlated by `content.part`."},
    {Error, "error", "The assessment run failed. Always paired with phase `failed`."},
  )

  # How an evidence item is linked to controls. Your code should handle
  # values that aren't listed.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::LinkMode, LinkMode,
    {Auto, "AUTO", "AWS Assurance analyzes the evidence content and links the controls it is\nrelevant to. A link does not mean the control is met; an assessment\ndecides that."},
    {Manual, "MANUAL", "The customer links controls themselves; no analysis runs."},
    {Disabled, "DISABLED", "No control links can be applied to this evidence: AWS Assurance produced\nit, or its `purpose` is not `CONTROL_EVIDENCE`."},
  )

  # The source of a link. Your code should handle values that aren't listed.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::LinkSource, LinkSource,
    {Auto, "AUTO", "AWS Assurance created the link by analyzing the evidence content: the\nevidence is relevant to the control. A link does not mean the control is\nmet; an assessment decides that."},
    {Manual, "MANUAL", "The customer declared the link."},
  )

  class ListAssessmentAnnotationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The project the assessment belongs to.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The assessment whose annotations are listed.
    member assessment_id : ::String, "assessmentId", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssessmentAnnotationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of annotation summaries returned by the request.
    member annotations : ::Array(AWS::Assurance::AnnotationSummary), "annotations", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssessmentJournalRecordsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The identifier of the assessment.
    member assessment_id : ::String, "assessmentId", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAssessmentJournalRecordsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of assessment journal records.
    member records : ::Array(AWS::Assurance::AssessmentJournalRecord), "records", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for `ListAssessmentOutcomes`.
  class ListAssessmentOutcomesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The project the request is scoped to.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # Narrows the series to one control's score over time. Omit for the
    # whole framework's score over time.
    member control_id : ::String, "controlId"

    # Use this parameter to narrow the series to one resource. Specify the
    # resource identifier that `ListDiscoveredResources` returns, which is
    # its ARN if one exists, or its AWS Config resource type and resource ID
    # (separated by a slash) otherwise. If you omit this parameter, the
    # series reports the score for the whole project.
    member resource_identifier : ::String, "resourceIdentifier"

    # The level of the scores in each point. Specify one of the following
    # values:
    #
    # - `FRAMEWORK` – One score for the framework. This is the default.
    # - `CONTROL` – One score for each control that has a score in the
    #   bucket. The controls can differ from one point to the next. Specify
    #   a window with `startTime` and `endTime`, or use the `MAX`, `MIN`, or
    #   `AVG` statistic.
    #
    # You can specify this parameter only together with
    # `resourceIdentifier`, and not together with `controlId`.
    member aggregation_level : (AWS::Assurance::AggregationLevel | ::String), "aggregationLevel", converter: AWS::Assurance::Converters::AggregationLevel

    # The start of the window, inclusive, in UTC. The default is 7 days
    # before `endTime`. To get the most recent score instead of a series,
    # omit both `startTime` and `endTime`.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the window, exclusive, in UTC. The default is the time of
    # the request. `endTime` must be later than `startTime`. To get the most
    # recent score instead of a series, omit both `startTime` and `endTime`.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The width of each time bucket. Valid values are `ONE_HOUR` and
    # `ONE_DAY`. The default is `ONE_DAY`. This parameter has no effect when
    # the response is the most recent score.
    member period : (AWS::Assurance::AssessmentOutcomePeriod | ::String), "period", converter: AWS::Assurance::Converters::AssessmentOutcomePeriod

    # How AWS Assurance combines the scores of the assessments in a bucket.
    # Specify one of the following values:
    #
    # - `LAST` – The score of the most recent assessment in the bucket. If
    #   that assessment has no score, the bucket is left out. This is the
    #   default.
    # - `MAX` – The highest score in the bucket.
    # - `MIN` – The lowest score in the bucket.
    # - `AVG` – The average score in the bucket. Each assessment counts
    #   once, so assessments that run more often carry more weight.
    #
    # At `CONTROL` aggregation, the statistic is applied to each control
    # separately.
    member statistic : (AWS::Assurance::AssessmentOutcomeStat | ::String), "statistic", converter: AWS::Assurance::Converters::AssessmentOutcomeStat

    # The maximum number of points to return on one page. If you omit it,
    # the operation uses its default page size.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results, from a previous response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Output of `ListAssessmentOutcomes`.
  class ListAssessmentOutcomesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The points in the window, newest first. Buckets that have no score
    # aren't included.
    member assessment_outcomes : ::Array(AWS::Assurance::AssessmentOutcomeDataPoint), "assessmentOutcomes", required: true

    # The token to pass to get the next page of results. Absent on the last
    # page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssessmentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The project to list assessments for. Each request is scoped to one
    # project.
    member project : ::String, "project", required: true

    # The response filter criteria. Optional. See `AssessmentFilterName` for
    # the filterable attributes. A result must match every attribute you
    # name, and matches if it equals any of the values you give for that
    # attribute. Omitting `filters` returns every assessment in the project.
    #
    # Each criterion is matched against response attributes for exact
    # equality. Criteria are independent, so `control-id` is valid without
    # `framework`.
    member filters : ::Array(AWS::Assurance::AssessmentFilter), "filters"

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAssessmentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of assessment summaries.
    member assessments : ::Array(AWS::Assurance::AssessmentSummary), "assessments", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListChatSessionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListChatSessionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of chat session summaries.
    member sessions : ::Array(AWS::Assurance::ChatSessionSummary), "sessions", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCommentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # The response filter criteria. Optional. See `CommentFilterName` for
    # the filterable attributes. A result must match every attribute you
    # name, and matches if it equals any of the values you give for that
    # attribute. Omitting `filters` returns every comment in the control.
    member filters : ::Array(AWS::Assurance::CommentFilter), "filters"

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCommentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of comments.
    member comments : ::Array(AWS::Assurance::CommentSummary), "comments", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListConnectionItemsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The ID of the GitHub or SharePoint connection to browse, as returned
    # by `ListEnvironmentConnections`. An Amazon S3 connection has no ID. To
    # browse one, use `providerConfig`.
    #
    # Specify either `connectionId` or `providerConfig`, but not both.
    member connection_id : ::String, "connectionId"

    # The connection to browse, identified by what it connects to.
    member provider_config : AWS::Assurance::ConnectionProviderKey::Type, "providerConfig", converter: AWS::Assurance::ConnectionProviderKey

    # The ID of the item whose contents you want to list. To list the top
    # level, omit this parameter.
    member parent_id : ::String, "parentId"

    # The maximum number of items to return on one page. If you omit it, the
    # operation uses its default page size.
    member max_results : ::Int32, "maxResults"

    # The token for the next page of results, from a previous response.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_arn="
      @environment_arn.inspect(io)
      io << ", connection_id="
      @connection_id.inspect(io)
      io << ", provider_config="
      @provider_config.inspect(io)
      io << ", parent_id="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListConnectionItemsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The items at the requested level.
    member items : ::Array(AWS::Assurance::ConnectionItem), "items", required: true

    # The token to pass to get the next page of results. Absent on the last
    # page.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListControlGroupsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListControlGroupsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The control groups in the framework version, for this page of results.
    member control_groups : ::Array(AWS::Assurance::ControlGroupSummary), "controlGroups", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListControlResourcesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The identifier of the control.
    member control_id : ::String, "controlId", required: true

    # Optional project scope. When provided, only resources that match the
    # project's resource filters are considered. When omitted, all of the
    # environment's resources are considered.
    member project : ::String, "project"

    # The maximum number of results to return on one page. The default is
    # 50. If more results are available, use the `nextToken` value from the
    # response to get the next page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListControlResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The discovered resources that are in scope for the control.
    member resources : ::Array(AWS::Assurance::DiscoveredResource), "resources", required: true

    # The pagination token for the next page of results. If the value is
    # null, there are no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListControlsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control group whose controls the operation returns.
    member control_group_id : ::String, "controlGroupId", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListControlsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The leaf controls in the requested control group, for this page of
    # results.
    member controls : ::Array(AWS::Assurance::ControlSummary), "controls", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDiscoveredResourcesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The name of the project.
    member project : ::String, "project"

    # The AWS account whose resources the operation returns. When set, the
    # operation returns only resources owned by this account.
    member account_id : ::String, "accountId"

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDiscoveredResourcesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resources for this page of results.
    member resource_identifiers : ::Array(AWS::Assurance::DiscoveredResource), "resourceIdentifiers", required: true

    # Specifies whether the environment's resource inventory has finished
    # loading. When the value is absent, treat it as `COMPLETE`. Valid
    # values:
    #
    # - `COMPLETE` – The inventory has finished loading.
    # - `PARTIAL` – The inventory is still loading after the environment
    #   was created, so the list can be missing resources that a later call
    #   returns.
    member coverage : (AWS::Assurance::CoverageStatus | ::String), "coverage", converter: AWS::Assurance::Converters::CoverageStatus

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnabledFrameworksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The project to list enabled frameworks for. Each request is scoped to
    # one project.
    member project : ::String, "project"

    # The response filter criteria. Optional. See
    # `EnabledFrameworkFilterName` for the filterable attributes. A result
    # must match every attribute you name, and matches if it equals any of
    # the values you give for that attribute. Omitting `filters` returns
    # every enabled framework in the environment.
    #
    # A criterion whose value matches nothing returns an empty page.
    #
    # When you supply a single-valued `project` criterion alongside the
    # `project` parameter, both values must match. If they differ, the
    # response is empty.
    member filters : ::Array(AWS::Assurance::EnabledFrameworkFilter), "filters"

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnabledFrameworksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The compliance frameworks that are enabled.
    member enabled_frameworks : ::Array(AWS::Assurance::EnabledFrameworkSummary), "enabledFrameworks", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnvironmentConnectionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The criteria to filter connections by. Criteria for different
    # attributes are combined with AND, and values within one criterion are
    # combined with OR. If you omit this parameter, the response includes
    # every connection in the environment.
    member filters : ::Array(AWS::Assurance::ConnectionFilter), "filters"

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnvironmentConnectionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The connections in the environment that match the filters, for this
    # page of results.
    member items : ::Array(AWS::Assurance::EnvironmentConnectionSummary), "items", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnvironmentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnvironmentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of environments.
    member environments : ::Array(AWS::Assurance::EnvironmentSummary), "environments", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEvidenceAnnotationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The project scope for the annotation list. Each request is scoped to
    # one project.
    member project : ::String, "project", required: true

    # **Required.**
    # The identifier of the evidence whose annotations are listed.
    member evidence_id : ::String, "evidenceId", required: true

    # **Required.**
    # The version number of the evidence whose annotations are listed.
    # Required. The operation returns annotations for exactly one version.
    # To retrieve annotations across all versions, call `ListEvidence` to
    # get the available versions, then call this operation once for each
    # version.
    member evidence_version : ::Int32, "evidenceVersion", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEvidenceAnnotationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of annotation summaries returned by the request.
    member annotations : ::Array(AWS::Assurance::AnnotationSummary), "annotations", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEvidenceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    # **Required.**
    # The project to list evidence for. Each request is scoped to one
    # project.
    member project : ::String, "project", required: true

    # The response filter criteria. Optional. See `EvidenceFilterName` for
    # the filterable attributes. A result must match every attribute you
    # name, and matches if it equals any of the values you give for that
    # attribute. Omitting `filters` returns every evidence item in scope.
    #
    # The `framework`, `framework-version`, and `control-id` filters match
    # an evidence item when one of its linked controls matches all of them.
    member filters : ::Array(AWS::Assurance::EvidenceFilter), "filters"

    define_shape_methods
  end

  class ListEvidenceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of evidence summaries returned.
    member evidence : ::Array(AWS::Assurance::EvidenceSummary), "evidence", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " evidence="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListFrameworksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The optional filter. Values are MANAGED, CUSTOM, or omit for both.
    member type_ : (AWS::Assurance::FrameworkType | ::String), "type", converter: AWS::Assurance::Converters::FrameworkType

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListFrameworksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of compliance frameworks.
    member frameworks : ::Array(AWS::Assurance::FrameworkSummary), "frameworks", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInboundInvitationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The lifecycle state to filter results by. When specified, the
    # operation returns only invitations in this state.
    member status : (AWS::Assurance::InvitationStatus | ::String), "status", converter: AWS::Assurance::Converters::InvitationStatus

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInboundInvitationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The invitations addressed to your account, for this page of results.
    member invitation_summaries : ::Array(AWS::Assurance::InboundInvitationSummary), "invitationSummaries", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOutboundInvitationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The lifecycle state to filter results by. When specified, the
    # operation returns only invitations in this state.
    member status : (AWS::Assurance::InvitationStatus | ::String), "status", converter: AWS::Assurance::Converters::InvitationStatus

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOutboundInvitationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The invitations extended from the environment, for this page of
    # results.
    member invitation_summaries : ::Array(AWS::Assurance::InvitationSummary), "invitationSummaries", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPermissionSetAssignmentsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPermissionSetAssignmentsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of permission set assignments.
    member assignments : ::Array(AWS::Assurance::PermissionSetAssignment), "assignments", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPermissionSetsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPermissionSetsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of permission sets.
    member permission_sets : ::Array(AWS::Assurance::PermissionSetSummary), "permissionSets", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProjectsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProjectsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of projects.
    member projects : ::Array(AWS::Assurance::ProjectSummary), "projects"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The tags attached to the resource, as key-value pairs.
    member tags : ::Array(AWS::Assurance::Tag), "tags"

    define_shape_methods
  end

  class ListTaskHistoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The identifier of the task.
    member task_id : ::String, "taskId", required: true

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTaskHistoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of task history entries returned.
    member history : ::Array(AWS::Assurance::TaskHistoryEntry), "history", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " history="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTasksRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The project to list tasks for. Each request is scoped to one project.
    member project : ::String, "project", required: true

    # The response filter criteria. Optional. See `TaskFilterName` for the
    # filterable attributes. A result must match every attribute you name,
    # and matches if it equals any of the values you give for that
    # attribute. Omitting `filters` returns every task in the project.
    #
    # A single-valued criterion for `framework`, `framework-version`, or
    # `control-id` narrows the results when every broader component is also
    # supplied. When a broader component is absent, the criterion is applied
    # to the returned results.
    #
    # An `assessment-id` criterion returns the task history for that
    # assessment. It accepts one value and requires single-valued
    # `framework`, `framework-version`, and `control-id` criteria alongside
    # it.
    member filters : ::Array(AWS::Assurance::TaskFilter), "filters"

    # The maximum number of records to return on one page. If you omit it,
    # the operation uses its default page size. If more records are
    # available, use the `nextToken` value from the response to get the next
    # page.
    member max_results : ::Int32, "maxResults"

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTasksResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The list of tasks.
    member tasks : ::Array(AWS::Assurance::TaskSummary), "tasks", required: true

    # The pagination token returned by a previous request. Use it to
    # retrieve the next page of results. If the value is null, there are no
    # more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A summary of a multi-account assessment across an organization.
  #
  # While the assessment is in progress, only `totalAccounts` and
  # `evaluatedAccounts` are populated. When the assessment finishes, the
  # remaining members are populated and `evaluatedAccounts` equals
  # `totalAccounts`.
  #
  # Not present for single-account assessments.
  class OrganizationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The total number of member accounts included in the assessment.
    member total_accounts : ::Int32, "totalAccounts"

    # The number of evaluated member accounts, whether they completed or
    # failed. Together with `totalAccounts`, this value shows assessment
    # progress. Equals `totalAccounts` when the assessment finalizes.
    member evaluated_accounts : ::Int32, "evaluatedAccounts"

    # The accounts whose score was exactly 100.
    member passed_count : ::Int32, "passedCount"

    # The accounts whose score was exactly 0.
    member failed_count : ::Int32, "failedCount"

    # The accounts scoring strictly between 0 and 100.
    member partially_passed_count : ::Int32, "partiallyPassedCount"

    # The accounts excluded from the score because the control did not apply
    # (no in-scope resources).
    member not_applicable_count : ::Int32, "notApplicableCount"

    # The accounts for which the assessment run failed before producing an
    # outcome. These accounts are excluded from the score.
    member failed_run_count : ::Int32, "failedRunCount"

    # The lowest-scoring accounts, ascending by score, at most 5.
    member lowest_scoring_accounts : ::Array(AWS::Assurance::AccountOutcome), "lowestScoringAccounts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " total_accounts="
      @total_accounts.inspect(io)
      io << ", evaluated_accounts="
      @evaluated_accounts.inspect(io)
      io << ", passed_count="
      @passed_count.inspect(io)
      io << ", failed_count="
      @failed_count.inspect(io)
      io << ", partially_passed_count="
      @partially_passed_count.inspect(io)
      io << ", not_applicable_count="
      @not_applicable_count.inspect(io)
      io << ", failed_run_count="
      @failed_run_count.inspect(io)
      io << ", lowest_scoring_accounts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Updates the organizational unit scope for the environment. Provide a
  # replacement OU list or set `cleared` to evaluate the entire organization.
  module OrganizationalUnitIdsUpdate
    module Readers
      define_variant_readers(
        {as_organizational_unit_ids, Variants::OrganizationalUnitIds, ::Array(::String)},
        {as_cleared, Variants::Cleared, ::Bool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The replacement list of organizational units. Accounts in nested
      # organizational units under a listed organizational unit are included.
      class OrganizationalUnitIds
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_organizational_unit_ids, ::Array(::String))

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("organizationalUnitIds")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Specifies whether to clear OU scoping and evaluate the entire
      # organization.
      class Cleared
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_cleared, ::Bool)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("cleared")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::OrganizationalUnitIds | Variants::Cleared | Unknown

    define_variant_factories(
      {organizational_unit_ids, OrganizationalUnitIds, ::Array(::String)},
      {cleared, Cleared, ::Bool},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "organizationalUnitIds" then Variants::OrganizationalUnitIds.new(::AWS::Core::CBOR.read_value(decoder, ::Array(::String)))
                 when "cleared"               then Variants::Cleared.new(::AWS::Core::CBOR.read_value(decoder, ::Bool))
                 else                              (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("OrganizationalUnitIdsUpdate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("OrganizationalUnitIdsUpdate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A permission set assignment record.
  class PermissionSetAssignment
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the permission set assignment.
    member assignment_id : ::String, "assignmentId", required: true

    # **Required.**
    # The type of principal the permission set is assigned to.
    member principal_type : (AWS::Assurance::PrincipalType | ::String), "principalType", converter: AWS::Assurance::Converters::PrincipalType, required: true

    # **Required.**
    # The unique identifier of the principal the permission set is assigned
    # to.
    member principal_id : ::String, "principalId", required: true

    # **Required.**
    # The identifier of the permission set.
    member permission_set_id : ::String, "permissionSetId", required: true

    # **Required.**
    # The timestamp when the assignment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The type of the assignment scope. ENVIRONMENT for an environment-wide
    # assignment, PROJECT when the assignment is scoped to the project named
    # by scopeId.
    member scope_type : (AWS::Assurance::ScopeType | ::String), "scopeType", converter: AWS::Assurance::Converters::ScopeType

    # The identifier of the scoped resource. Omitted for environment-wide
    # assignments.
    member scope_id : ::String, "scopeId"

    define_shape_methods
  end

  # Full detail of a permission set.
  class PermissionSetDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the permission set.
    member permission_set_id : ::String, "permissionSetId", required: true

    # **Required.**
    # The name of the permission set.
    member name : ::String, "name", required: true

    # **Required.**
    # The permissions granted by the permission set.
    member permissions : ::Array(::String), "permissions", required: true

    # **Required.**
    # The timestamp when the permission set was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the permission set.
    member description : ::String, "description"

    # The timestamp when the permission set was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Summary of a permission set for list operations.
  class PermissionSetSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the permission set.
    member permission_set_id : ::String, "permissionSetId", required: true

    # **Required.**
    # The name of the permission set.
    member name : ::String, "name", required: true

    # **Required.**
    # The number of permissions in the permission set.
    member permission_count : ::Int32, "permissionCount", required: true

    define_shape_methods
  end

  # The type of principal that the permission set is assigned to.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::PrincipalType, PrincipalType,
    {User, "USER", ""},
    {Group, "GROUP", ""},
  )

  # Summary of a project.
  class ProjectSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    define_shape_methods
  end

  class PublishFrameworkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    define_shape_methods
  end

  class PublishFrameworkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the compliance framework.
    member framework : AWS::Assurance::Framework, "framework", required: true

    define_shape_methods
  end

  # Input for `PutControlStatusOverride`.
  class PutControlStatusOverrideRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The identifier of the control. The control must exist in the framework
    # version.
    member control_id : ::String, "controlId", required: true

    # The identifier of a requirement of the control. Specify it to declare
    # or remove a decision on that requirement only. Omit it to apply the
    # decision to the whole control. If the requirement doesn't belong to
    # the control, AWS Assurance returns a `ValidationException`.
    member requirement_id : ::String, "requirementId"

    # **Required.**
    # The decision to declare. Specify one of the following values:
    #
    # - `NOT_APPLICABLE` – Excludes the control or requirement from the
    #   project's outcome. Requires a `justification`. If a decision already
    #   exists, the new justification replaces it, and AWS Assurance updates
    #   `declaredBy` and `declaredAt`.
    # - `NONE` – Removes the current decision on the specified control or
    #   requirement. If you remove the decision on a control, the decisions
    #   on its individual requirements stay in place. A requirement stays
    #   not applicable while its control is not applicable.
    member type_ : (AWS::Assurance::StatusOverrideType | ::String), "type", converter: AWS::Assurance::Converters::StatusOverrideType, required: true

    # The reason that the control or requirement doesn't apply to the
    # project. AWS Assurance keeps it as evidence for the decision. Required
    # when `type` is `NOT_APPLICABLE`, and must contain 1–1,024 characters
    # that aren't all whitespace. Omit it when `type` is `NONE`.
    member justification : ::String, "justification"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_arn="
      @environment_arn.inspect(io)
      io << ", project="
      @project.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", framework_version="
      @framework_version.inspect(io)
      io << ", control_id="
      @control_id.inspect(io)
      io << ", requirement_id="
      @requirement_id.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", justification="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Output of `PutControlStatusOverride`.
  class PutControlStatusOverrideResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The decision that now applies to the specified control or requirement.
    # Absent when `type` is `NONE`.
    member status_override : AWS::Assurance::StatusOverride, "statusOverride"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status_override="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for `PutEvidence`.
  class PutEvidenceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # The file content. Required for a direct upload. You can't specify both
    # `content` and `reference`.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter

    # The title of the evidence. When you create new evidence, AWS Assurance
    # derives the evidence ID from the title, in the form
    # `assurance://{sanitized-title}`.
    #
    # Required when you specify `content`. Optional when you specify
    # `reference`. If you omit it, AWS Assurance uses the name of the
    # referenced document.
    member title : ::String, "title"

    # The optional description of the evidence.
    member description : ::String, "description"

    # The ID of existing evidence. Specify it to add a new version of that
    # evidence. Omit it to create new evidence.
    member evidence_id : ::String, "evidenceId"

    # The declared Multipurpose Internet Mail Extensions (MIME) type of the
    # file, for example `application/pdf`. AWS Assurance checks the declared
    # type against the actual file content. For the list of registered
    # types, see [Media
    # Types](https://www.iana.org/assignments/media-types/media-types.xhtml)
    # on the IANA website.
    member content_mime_type : ::String, "contentMIMEType"

    # **Required.**
    # Project scope for the evidence.
    member project : ::String, "project", required: true

    # A link to the document. You can't specify both `reference` and
    # `content`. Supported formats:
    #
    # - For a file in GitHub, a link in the form
    #   https://github.com/{owner}/{repo}/blob/{ref}/{path}.
    # - For a document in SharePoint, any link to the document in the form
    #   https://{tenant}.sharepoint.com/{path}, including a sharing link.
    # - For an object in Amazon S3, a URI in the form s3://{bucket}/{key}.
    #   The bucket must be the evidence bucket configured for the
    #   environment.
    member reference : ::String, "reference"

    # The ID of the connection to read `reference` through, as returned by
    # `ListEnvironmentConnections`. Each new version of the document uses
    # this connection too.
    #
    # Use this parameter only with `reference`.
    #
    # If you omit this parameter, the operation uses the single connection
    # that can read the document. If the environment has more than one
    # connection to the same provider, specify this parameter.
    member connection_id : ::String, "connectionId"

    # The controls to link the evidence to when you add it. You can specify
    # control links only when `purpose` is `CONTROL_EVIDENCE`.
    member control_references : ::Array(AWS::Assurance::ControlReference), "controlReferences"

    # Specifies whether AWS Assurance analyzes the evidence and links it to
    # relevant controls. A link shows that the evidence is relevant to a
    # control, not that you meet the control. An assessment determines
    # whether you meet the control. Specify one of the following values:
    #
    # - `AUTO` – AWS Assurance analyzes the evidence and adds control
    #   links.
    # - `MANUAL` – AWS Assurance doesn't analyze the evidence. You add
    #   control links yourself.
    #
    # Automatic linking is available only to some accounts during the
    # preview. If you omit this parameter, the default is `AUTO` for those
    # accounts and `MANUAL` for all other accounts. Evidence whose `purpose`
    # isn't `CONTROL_EVIDENCE` always has the mode `DISABLED`, which means
    # that it can't be linked to controls. You can't specify `AUTO` for that
    # evidence.
    member link_mode : (AWS::Assurance::LinkMode | ::String), "linkMode", converter: AWS::Assurance::Converters::LinkMode

    # What the evidence is for. Specify one of the following values:
    #
    # - `CONTROL_EVIDENCE` – Evidence that supports controls.
    # - `FRAMEWORK_SOURCE` – The document that you create a custom
    #   framework from. AWS Assurance never links this evidence to controls.
    #
    # You can't specify `SCAN_EVIDENCE`. If you omit this parameter, a new
    # version keeps the purpose of the existing evidence, and new evidence
    # uses `CONTROL_EVIDENCE`. You can't change the purpose in a new
    # version.
    member purpose : (AWS::Assurance::EvidencePurpose | ::String), "purpose", converter: AWS::Assurance::Converters::EvidencePurpose

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_arn="
      @environment_arn.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", evidence_id="
      @evidence_id.inspect(io)
      io << ", content_mime_type="
      @content_mime_type.inspect(io)
      io << ", project="
      @project.inspect(io)
      io << ", reference="
      io << "[REDACTED]"
      io << ", connection_id="
      @connection_id.inspect(io)
      io << ", control_references="
      @control_references.inspect(io)
      io << ", link_mode="
      @link_mode.inspect(io)
      io << ", purpose="
      @purpose.inspect(io)
      io << ">"
    end
  end

  # Output of `PutEvidence`: the evidence item and its version.
  class PutEvidenceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the evidence item.
    member evidence_id : ::String, "evidenceId", required: true

    # **Required.**
    # The version number of the evidence.
    member version : ::Int32, "version", required: true

    define_shape_methods
  end

  class RegisterOrganizationDelegatedAdminRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The 12-digit AWS account ID of the member account to register as the
    # delegated administrator. The account must be an active member of the
    # caller's organization.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  class RegisterOrganizationDelegatedAdminResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The account ID that was registered as delegated administrator.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The ID of the organization in which AWS Assurance registered the
    # delegated administrator.
    member organization_id : ::String, "organizationId", required: true

    define_shape_methods
  end

  class RejectInvitationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the environment that sent the invitation.
    member environment_arn : ::String, "environmentArn", required: true

    define_shape_methods
  end

  class RejectInvitationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The lifecycle state of a managed resource.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ReleaseStatus, ReleaseStatus,
    {Active, "ACTIVE", ""},
    {Pending, "PENDING", ""},
    {PreProd, "PRE_PROD", ""},
  )

  # A single check within a leaf control, scored independently during an
  # assessment. For document-based controls, the description defines what
  # the evaluation looks for. Findings, assessment results, and remediation
  # tasks reference the requirement by `id`.
  class Requirement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the requirement.
    member id : ::String, "id", required: true

    # **Required.**
    # A description of the requirement.
    member description : ::String, "description", required: true

    define_shape_methods
  end

  # The effective outcome of a requirement. Valid values:
  #
  # - `met` – The requirement is met.
  # - `partial` – The requirement is partially met.
  # - `not_met` – The requirement isn't met.
  # - `not_applicable` – The requirement doesn't apply to the project.
  # - `unable_to_assess` – No outcome could be determined for the
  #   requirement.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::RequirementComplianceStatus, RequirementComplianceStatus,
    {Met, "met", "The requirement is met."},
    {Partial, "partial", "The requirement is partially met."},
    {NotMet, "not_met", "The requirement is not met."},
    {NotApplicable, "not_applicable", "The requirement does not apply to the project."},
    {UnableToAssess, "unable_to_assess", "The evaluator could not determine an outcome for the requirement."},
  )

  # The effective status of a single requirement of a control in a project.
  class RequirementStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the requirement.
    member requirement_id : ::String, "requirementId", required: true

    # **Required.**
    # A description of the requirement.
    member description : ::String, "description", required: true

    # **Required.**
    # The effective outcome of the requirement. The outcome is
    # `not_applicable` when the requirement or its control is declared not
    # applicable, or when the most recent assessment determined that the
    # requirement doesn't apply. It's `unable_to_assess` when no assessment
    # produced an outcome for the requirement.
    member status : (AWS::Assurance::RequirementComplianceStatus | ::String), "status", converter: AWS::Assurance::Converters::RequirementComplianceStatus, required: true

    # The decision declared directly on this requirement. Absent when no
    # decision is declared on the requirement, including when the
    # requirement is not applicable only because its control is declared not
    # applicable.
    member status_override : AWS::Assurance::StatusOverride, "statusOverride"

    # The evaluator's explanation of the outcome from the most recent
    # assessment.
    member rationale : ::String, "rationale"

    # The identifier of the remediation task for this requirement in the
    # project, when one exists. The task can be in any state, including
    # `CANCELLED`.
    member task_id : ::String, "taskId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " requirement_id="
      @requirement_id.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_override="
      io << "[REDACTED]"
      io << ", rationale="
      io << "[REDACTED]"
      io << ", task_id="
      @task_id.inspect(io)
      io << ">"
    end
  end

  # Specifies whether the agent read from or wrote to a resource.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ResourceAccessType, ResourceAccessType,
    {Write, "WRITE", "At least one write/mutating call was observed."},
    {Read, "READ", "Only read calls were observed."},
  )

  # One query result. The field that's set shows how the result is grouped.
  module ResourceActivitiesEntry
    module Readers
      define_variant_readers(
        {as_action_detail, Variants::ActionDetail, AWS::Assurance::ActionCallDetail},
        {as_resource_detail, Variants::ResourceDetail, AWS::Assurance::ResourceCallDetail},
        {as_session_detail, Variants::SessionDetail, AWS::Assurance::SessionDetail},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The calls that the agent made to one API action.
      class ActionDetail
        getter value : AWS::Assurance::ActionCallDetail

        def initialize(@value : AWS::Assurance::ActionCallDetail)
        end

        include Readers
        override_variant_reader(as_action_detail, AWS::Assurance::ActionCallDetail)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("actionDetail")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The calls that the agent made to one resource.
      class ResourceDetail
        getter value : AWS::Assurance::ResourceCallDetail

        def initialize(@value : AWS::Assurance::ResourceCallDetail)
        end

        include Readers
        override_variant_reader(as_resource_detail, AWS::Assurance::ResourceCallDetail)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("resourceDetail")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # An agent session in the time range of the query.
      class SessionDetail
        getter value : AWS::Assurance::SessionDetail

        def initialize(@value : AWS::Assurance::SessionDetail)
        end

        include Readers
        override_variant_reader(as_session_detail, AWS::Assurance::SessionDetail)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("sessionDetail")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::ActionDetail | Variants::ResourceDetail | Variants::SessionDetail | Unknown

    define_variant_factories(
      {action_detail, ActionDetail, AWS::Assurance::ActionCallDetail},
      {resource_detail, ResourceDetail, AWS::Assurance::ResourceCallDetail},
      {session_detail, SessionDetail, AWS::Assurance::SessionDetail},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "actionDetail"   then Variants::ActionDetail.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::ActionCallDetail))
                 when "resourceDetail" then Variants::ResourceDetail.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::ResourceCallDetail))
                 when "sessionDetail"  then Variants::SessionDetail.new(::AWS::Core::CBOR.read_value(decoder, AWS::Assurance::SessionDetail))
                 else                       (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ResourceActivitiesEntry", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ResourceActivitiesEntry", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A filter for the results of a resource activities query.
  class ResourceActivitiesFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The field to filter on. The only supported value is `sessionId`.
    member name : (AWS::Assurance::ResourceActivitiesFilterName | ::String), "name", converter: AWS::Assurance::Converters::ResourceActivitiesFilterName, required: true

    # **Required.**
    # The values to match exactly. A result matches the filter if it matches
    # any of these values.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # An attribute that `StartResourceActivitiesQuery` can filter on. The only
  # supported value is `sessionId`.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ResourceActivitiesFilterName, ResourceActivitiesFilterName,
    {SessionId, "sessionId", ""},
  )

  # The state of a resource activities query.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ResourceActivitiesQueryStatus, ResourceActivitiesQueryStatus,
    {Running, "RUNNING", "The query is executing. Poll again."},
    {Complete, "COMPLETE", "The query completed successfully. Results are available."},
    {Failed, "FAILED", "The query failed. No results are available."},
    {Expired, "EXPIRED", "The query and its results have expired. Treat the same as an unknown query\n— start a new one."},
  )

  # Shows how many calls the agent made to one AWS resource, the kind of
  # access, and how many of those calls succeeded and failed.
  class ResourceCallDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The kind of access that the agent had to the resource. Valid values:
    #
    # - `READ` – The agent only read the resource.
    # - `WRITE` – The agent made at least one call that changed the
    #   resource.
    member access_type : (AWS::Assurance::ResourceAccessType | ::String), "accessType", converter: AWS::Assurance::Converters::ResourceAccessType, required: true

    # **Required.**
    # The number of calls to the resource that succeeded.
    member success_count : ::Int32, "successCount", required: true

    # **Required.**
    # The number of calls to the resource that failed.
    member failure_count : ::Int32, "failureCount", required: true

    # The AWS CloudFormation resource type of the resource, such as
    # `AWS::DynamoDB::Table`. The response omits this field when the type
    # isn't known.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource was not found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  class RevokePermissionSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The unique identifier of the permission set assignment.
    member assignment_id : ::String, "assignmentId", required: true

    define_shape_methods
  end

  class RevokePermissionSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The Amazon S3 location that a connection reads evidence from.
  class S3ConnectionConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The S3 URI of the bucket or prefix, for example
    # `s3://amzn-s3-demo-bucket/compliance/`. The bucket must be in the same
    # AWS Region as the governance environment.
    member source_uri : ::String, "sourceUri", required: true

    # The ID of the AWS account that must own the bucket. Required for a
    # bucket in another account. AWS Assurance sends this value with each
    # request to the bucket, and the request fails if a different account
    # owns the bucket.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods
  end

  # Contains the source URI and, optionally, the expected bucket owner for
  # an Amazon S3 connection.
  class S3ConnectionDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 URI of the connection. To delete the connection, pass
    # this value to `DeleteEnvironmentConnection` in
    # `providerConfig.s3.sourceUri`.
    member source_uri : ::String, "sourceUri", required: true

    # The ID of the AWS account that must own the bucket. Absent if the
    # connection doesn't specify an expected bucket owner.
    member expected_bucket_owner : ::String, "expectedBucketOwner"

    define_shape_methods
  end

  # Identifies an Amazon S3 connection.
  class S3ConnectionKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon S3 URI of the connection. To find it, call
    # `ListEnvironmentConnections` and read `s3.sourceUri`.
    member source_uri : ::String, "sourceUri", required: true

    define_shape_methods
  end

  # The breadth of a permission set assignment. Your code should handle
  # values that aren't listed.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::ScopeType, ScopeType,
    {Environment, "ENVIRONMENT", "The assignment grants its permissions across the whole environment."},
    {Project, "PROJECT", "The assignment grants its permissions within one project, named by the\naccompanying scope identifier."},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request would exceed a service quota.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  # An agent session on Amazon Bedrock AgentCore Runtime.
  class SessionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the session, as reported by Amazon Bedrock AgentCore
    # Runtime.
    member session_id : ::String, "sessionId", required: true

    define_shape_methods
  end

  # The Microsoft Entra tenant and the SharePoint Online sites to connect.
  class SharePointConnectionConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The URLs of the SharePoint sites that the connection can read, from 1
    # to 50. Ask a SharePoint administrator to grant the AWS Assurance
    # application read access to each site. The connection can't discover
    # which sites your administrator granted, so list each one here.
    member sites : ::Array(::String), "sites", required: true

    # The ID of the Microsoft Entra tenant, in globally unique identifier
    # (GUID) format. If you specify it, your administrator approves access
    # in one visit to Microsoft. If you omit it, your administrator approves
    # access in two visits.
    member tenant_id : ::String, "tenantId"

    define_shape_methods
  end

  # The Microsoft Entra tenant and SharePoint Online sites that a connection
  # reads.
  class SharePointConnectionDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Microsoft Entra tenant that the administrator approved
    # access in.
    member tenant_id : ::String, "tenantId", required: true

    # A site URL that the connection resolved. This field is empty if the
    # connection didn't resolve a site URL.
    member site_url : ::String, "siteUrl"

    # The URLs of the SharePoint sites that the connection can read.
    member sites : ::Array(::String), "sites"

    define_shape_methods
  end

  # Identifies a SharePoint connection by its Microsoft Entra tenant.
  class SharePointConnectionKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the Microsoft Entra tenant. This is the
    # `sharepoint.tenantId` value in `ListEnvironmentConnections`.
    member tenant_id : ::String, "tenantId", required: true

    define_shape_methods
  end

  class StartAssessmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId"

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # The optional user-provided context or guidance for the assessment
    # evaluation.
    member context : ::String, "context"

    define_shape_methods
  end

  class StartAssessmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the newly started assessment.
    member assessment_id : ::String, "assessmentId"

    define_shape_methods
  end

  # Input for `StartAssessmentReportExport`.
  class StartAssessmentReportExportRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The project the request is scoped to.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the framework to report on.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # The control to include in the report. To report on the whole
    # framework, omit this parameter.
    member control_ids : ::Array(::String), "controlIds"

    define_shape_methods
  end

  # Output of `StartAssessmentReportExport`.
  class StartAssessmentReportExportResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the export. Use it to check the export status and to
    # get the report.
    member export_id : ::String, "exportId", required: true

    define_shape_methods
  end

  class StartResourceActivitiesQueryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the environment to query in.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The project to query in.
    member project : ::String, "project", required: true

    # **Required.**
    # The ARN of the agent runtime whose activity to query. The agent
    # runtime must be in your AWS account.
    member actor_arn : ::String, "actorArn", required: true

    # The start of the time range to query, inclusive. The default is 24
    # hours before the request.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time range to query, exclusive. The default is the time
    # of the request.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The ways to group the results. By default, the results include every
    # grouping. Valid values:
    #
    # - `ACTION` – Call counts for each AWS service and API action.
    # - `RESOURCE` – Call counts for each resource.
    # - `SESSION` – The agent sessions in the time range.
    member aggregation_levels : ::Array((AWS::Assurance::ActivityAggregationLevel | ::String)), "aggregationLevels", converter: ::JSON::ArrayConverter(AWS::Assurance::Converters::ActivityAggregationLevel)

    # The filters to apply to the results. A result must match every filter.
    # Within one filter, a result must match at least one of the values. If
    # you don't specify any filters, the query returns all activity in the
    # time range.
    member filters : ::Array(AWS::Assurance::ResourceActivitiesFilter), "filters"

    define_shape_methods
  end

  class StartResourceActivitiesQueryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the query. Pass it to `GetResourceActivitiesQueryResults` to
    # get the status and results of the query. The ID doesn't give access to
    # the results.
    member query_id : ::String, "queryId", required: true

    define_shape_methods
  end

  # A decision declared on a control or requirement in a project, with its
  # justification and attribution.
  class StatusOverride
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The decision.
    member type_ : (AWS::Assurance::StatusOverrideType | ::String), "type", converter: AWS::Assurance::Converters::StatusOverrideType, required: true

    # **Required.**
    # The justification supplied with the decision.
    member justification : ::String, "justification", required: true

    # **Required.**
    # The principal who declared the decision. If you sign in through AWS
    # IAM Identity Center, this is your user identifier. Otherwise, it's the
    # ARN of the AWS Identity and Access Management (IAM) principal that you
    # used to make the request.
    member declared_by : ::String, "declaredBy", required: true

    # **Required.**
    # The time when the decision was declared. AWS Assurance sets this value
    # and updates it each time you declare the decision again.
    member declared_at : ::Time, "declaredAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", justification="
      io << "[REDACTED]"
      io << ", declared_by="
      @declared_by.inspect(io)
      io << ", declared_at="
      @declared_at.inspect(io)
      io << ">"
    end
  end

  # A decision about whether a control or requirement applies to a project.
  # Valid values:
  #
  # - `NOT_APPLICABLE` – The control or requirement doesn't apply to the
  #   project and is excluded from its outcome.
  # - `NONE` – Used only in requests, to remove the current decision.
  #   Never stored or returned.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::StatusOverrideType, StatusOverrideType,
    {NotApplicable, "NOT_APPLICABLE", "The control or requirement does not apply to the project and is excluded\nfrom its outcome."},
    {None, "NONE", "Request-only value that removes the decision on the specified node. Never\nstored or returned."},
  )

  # A key-value tag.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag key.
    member key : ::String, "key", required: true

    # **Required.**
    # The tag value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags attached to the resource, as key-value pairs.
    member tags : ::Array(AWS::Assurance::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Full task structure returned in responses.
  class Task
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the governance environment the task belongs to.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The identifier of the task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The human-readable title of the task.
    member title : ::String, "title", required: true

    # **Required.**
    # The current lifecycle state of the task.
    member status : (AWS::Assurance::TaskStatus | ::String), "status", converter: AWS::Assurance::Converters::TaskStatus, required: true

    # A description of the task.
    member description : ::String, "description"

    # The identity of the principal who created the task.
    member created_by : ::String, "createdBy"

    # The deadline for the task.
    member due_at : ::Time, "dueAt", converter: AWS::JSON::EpochSecondsConverter

    # The relative priority of the item.
    member priority : (AWS::Assurance::TaskPriority | ::String), "priority", converter: AWS::Assurance::Converters::TaskPriority

    # The timestamp when the task was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the task was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      @environment.inspect(io)
      io << ", project="
      @project.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", framework_version="
      @framework_version.inspect(io)
      io << ", control_id="
      @control_id.inspect(io)
      io << ", task_id="
      @task_id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_by="
      @created_by.inspect(io)
      io << ", due_at="
      @due_at.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # A single `ListTasks` filter criterion. Values within one criterion are
  # combined with OR; criteria naming different attributes are combined with
  # AND. Repeating an attribute name unions its value lists. Every criterion
  # matches on exact equality.
  class TaskFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The task attribute to match on.
    member name : (AWS::Assurance::TaskFilterName | ::String), "name", converter: AWS::Assurance::Converters::TaskFilterName, required: true

    # **Required.**
    # The values to match the attribute against, compared for exact
    # equality.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # An attribute of a task that `ListTasks` can filter on.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::TaskFilterName, TaskFilterName,
    {Framework, "framework", ""},
    {FrameworkVersion, "framework-version", ""},
    {ControlId, "control-id", ""},
    {TaskId, "task-id", ""},
    {Status, "status", ""},
    {Priority, "priority", ""},
    {AssessmentId, "assessment-id", ""},
  )

  # Entry in task history.
  class TaskHistoryEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The comment.
    member comment : ::String, "comment", required: true

    # **Required.**
    # The identity of the principal who made this historical change.
    member modified_by : ::String, "modifiedBy", required: true

    # **Required.**
    # The timestamp when this historical change was made.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comment="
      io << "[REDACTED]"
      io << ", modified_by="
      @modified_by.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Identifying key for a single task in a batch request (within the
  # environment and project named in the request).
  class TaskKey
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The identifier of the task.
    member task_id : ::String, "taskId", required: true

    define_shape_methods
  end

  # The relative priority of the task.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::TaskPriority, TaskPriority,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  # The current lifecycle state of the task.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::TaskStatus, TaskStatus,
    {Open, "OPEN", ""},
    {Pending, "PENDING", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Contains a summary of a task.
  class TaskSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the governance environment the task belongs to.
    member environment : ::String, "environment", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The identifier of the task.
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The human-readable title of the task.
    member title : ::String, "title", required: true

    # **Required.**
    # The current lifecycle state of the task.
    member status : (AWS::Assurance::TaskStatus | ::String), "status", converter: AWS::Assurance::Converters::TaskStatus, required: true

    # The identity of the principal who created the task.
    member created_by : ::String, "createdBy"

    # The assessment whose task history this task was reached through.
    # Present when the request selected an assessment.
    member assessment_id : ::String, "assessmentId"

    # The deadline for the task.
    member due_at : ::Time, "dueAt", converter: AWS::JSON::EpochSecondsConverter

    # The relative priority of the item.
    member priority : (AWS::Assurance::TaskPriority | ::String), "priority", converter: AWS::Assurance::Converters::TaskPriority

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was throttled.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  class UntagResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateCommentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # **Required.**
    # The unique identifier of the comment.
    member comment_id : ::String, "commentId", required: true

    # The replacement free-text content of the comment.
    member content : ::String, "content"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_arn="
      @environment_arn.inspect(io)
      io << ", project="
      @project.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", framework_version="
      @framework_version.inspect(io)
      io << ", control_id="
      @control_id.inspect(io)
      io << ", comment_id="
      @comment_id.inspect(io)
      io << ", content="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCommentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateControlGroupRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # The new display name for the control group. Omit to leave it
    # unchanged.
    member title : ::String, "title"

    # The new description for the control group. Omit to leave it unchanged.
    member description : ::String, "description"

    # The ordering key that determines the display sequence within the
    # framework.
    member display_order : ::Int32, "displayOrder"

    define_shape_methods
  end

  class UpdateControlGroupResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateControlRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # The identifier of the parent control group.
    member parent_control_id : ::String, "parentControlId"

    # The new display name for the control. Omit to leave it unchanged.
    member title : ::String, "title"

    # The new description for the control. Omit to leave it unchanged.
    member description : ::String, "description"

    # The replacement set of requirements. Supplying this replaces the
    # control's existing requirements in full; omit to leave them unchanged.
    member requirements : ::Array(AWS::Assurance::Requirement), "requirements"

    # The ordering key that determines the display sequence within the
    # framework.
    member display_order : ::Int32, "displayOrder"

    # The technical control intents that classify how an assessment
    # evaluates this leaf control. Supplying at least one intent makes the
    # control eligible for automated scanning. Leaf controls only.
    member control_intents : ::Array(::String), "controlIntents"

    # The optional evaluation workflow type. When omitted and controlIntents
    # are present, the service defaults this to automated-scan. Leaf
    # controls only.
    member workflow_type : (AWS::Assurance::WorkflowType | ::String), "workflowType", converter: AWS::Assurance::Converters::WorkflowType

    define_shape_methods
  end

  class UpdateControlResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateEnvironmentRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # A description of the environment.
    member description : ::String, "description"

    # The update to the identity store configuration. You can provide a new
    # configuration or disable the identity store.
    member identity_store : AWS::Assurance::IdentityStoreUpdate::Type, "identityStore", converter: AWS::Assurance::IdentityStoreUpdate

    # The IAM role that AWS Assurance assumes to issue temporary credentials
    # to operators who use your application. The role's trust policy must
    # allow the AWS Assurance service principal to call `sts:AssumeRole`.
    member operator_role : ::String, "operatorRole"

    # The ARN of the AWS KMS key that encrypts evidence. To change the key,
    # specify a new ARN. To remove the key, specify an empty string.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The AWS Regions to evaluate across. Replaces existing list. Send empty
    # list to revert to all generally available Regions in the partition.
    member regions : ::Array(::String), "regions"

    # The set of AWS accounts this environment evaluates.
    #
    # ORGANIZATION: convert the environment into an organization
    # environment. Only valid when the environment is owned by the
    # organization's management account and AWS Organizations trusted access
    # for AWS Assurance is enabled; you must be in that organization.
    # Idempotent when the scope is already ORGANIZATION.
    #
    # SINGLE_ACCOUNT: revert the environment to evaluating only its own
    # account. This operation is idempotent when the scope is already
    # SINGLE_ACCOUNT. After this change, the environment no longer evaluates
    # organization member accounts.
    #
    # null or omitted: leaves the environment's scope unchanged.
    member environment_scope : (AWS::Assurance::EnvironmentScope | ::String), "environmentScope", converter: AWS::Assurance::Converters::EnvironmentScope

    # The replacement organizational unit scope for the environment. Provide
    # a replacement list of organizational units, or set cleared to evaluate
    # the entire organization. Only valid on an organization environment, or
    # together with a scope change to ORGANIZATION. Null or omitted leaves
    # organizational unit scoping unchanged.
    member organizational_unit_ids : AWS::Assurance::OrganizationalUnitIdsUpdate::Type, "organizationalUnitIds", converter: AWS::Assurance::OrganizationalUnitIdsUpdate

    define_shape_methods
  end

  class UpdateEnvironmentResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateEvidenceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The unique identifier of the evidence item.
    member evidence_id : ::String, "evidenceId", required: true

    # The optional new title.
    member title : ::String, "title"

    # The optional new description.
    member description : ::String, "description"

    # The control links to add.
    member add_control_reference_links : ::Array(AWS::Assurance::ControlReference), "addControlReferenceLinks"

    # The control links to remove. AWS Assurance doesn't suggest removed
    # links again.
    member remove_control_reference_links : ::Array(AWS::Assurance::ControlReference), "removeControlReferenceLinks"

    # Controls whether AWS Assurance analyzes the latest version of the
    # evidence again and suggests new control links. Specify one of the
    # following values:
    #
    # - `AUTO` – Starts an analysis. The analysis only adds links. It
    #   keeps existing links, and it doesn't suggest links that you removed.
    # - `MANUAL` – Doesn't run an analysis. This is the default if you
    #   omit this parameter.
    #
    # You can't specify `DISABLED`. If an analysis that started less than 10
    # minutes ago is still running, AWS Assurance returns a
    # `ConflictException`. Other changes in the same request might already
    # be applied, so it's safe to retry.
    member link_mode : (AWS::Assurance::LinkMode | ::String), "linkMode", converter: AWS::Assurance::Converters::LinkMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_arn="
      @environment_arn.inspect(io)
      io << ", project="
      @project.inspect(io)
      io << ", evidence_id="
      @evidence_id.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", add_control_reference_links="
      @add_control_reference_links.inspect(io)
      io << ", remove_control_reference_links="
      @remove_control_reference_links.inspect(io)
      io << ", link_mode="
      @link_mode.inspect(io)
      io << ">"
    end
  end

  class UpdateEvidenceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateFrameworkRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # The human-readable title of the framework.
    member title : ::String, "title"

    # A description of the framework.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateFrameworkResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the compliance framework.
    member framework : AWS::Assurance::Framework, "framework", required: true

    define_shape_methods
  end

  class UpdatePermissionSetRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The identifier of the permission set.
    member permission_set_id : ::String, "permissionSetId", required: true

    # The name of the permission set.
    member name : ::String, "name"

    # A description of the permission set.
    member description : ::String, "description"

    # The permissions granted by the permission set.
    member permissions : ::Array(::String), "permissions"

    define_shape_methods
  end

  class UpdatePermissionSetResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class UpdateProjectRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # The filters that determine which resources are in scope.
    member resource_filters : ::Array(::String), "resourceFilters"

    define_shape_methods
  end

  class UpdateProjectResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the project.
    member project : ::String, "project"

    # The filters that determine which resources are in scope.
    member resource_filters : ::Array(::String), "resourceFilters"

    define_shape_methods
  end

  class UpdateTaskRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of this governance environment.
    member environment_arn : ::String, "environmentArn", required: true

    # **Required.**
    # The name of the project.
    member project : ::String, "project", required: true

    # **Required.**
    # The name of the compliance framework.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The version of the compliance framework.
    member framework_version : ::String, "frameworkVersion", required: true

    # **Required.**
    # The control identifier. Optional. If omitted, the operation applies to
    # the full framework.
    member control_id : ::String, "controlId", required: true

    # The identifier of the assessment.
    member assessment_id : ::String, "assessmentId"

    # **Required.**
    # The identifier of the task.
    member task_id : ::String, "taskId", required: true

    # The lifecycle state to set on the task.
    member status : (AWS::Assurance::TaskStatus | ::String), "status", converter: AWS::Assurance::Converters::TaskStatus

    # The new deadline for the task.
    member due_at : ::Time, "dueAt", converter: AWS::JSON::EpochSecondsConverter

    # The relative priority of the item.
    member priority : (AWS::Assurance::TaskPriority | ::String), "priority", converter: AWS::Assurance::Converters::TaskPriority

    define_shape_methods
  end

  class UpdateTaskResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The remediation task after the update, including its status, priority
    # and due date.
    member task : AWS::Assurance::Task, "task", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " task="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed validation.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # How AWS Assurance evaluates a control. Valid values:
  #
  # - `automated-scan` – Evaluates the configuration of your AWS
  #   resources.
  # - `document` – Evaluates the evidence documents that you provide.
  # - `hybrid` – Evaluates both resource configuration and evidence
  #   documents.
  ::AWS::Core.define_aws_enum(::AWS::Assurance::WorkflowType, WorkflowType,
    {AutomatedScan, "automated-scan", ""},
    {Document, "document", ""},
    {Hybrid, "hybrid", ""},
  )
end
