require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ConnectScheduling
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "connect", sdk_id: "ConnectScheduling")
    end

    private RETRYABLE_ERRORS_APPROVETIMEOFF     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_APPROVETIMEOFF    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELTIMEOFF      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELTIMEOFF     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETIMEOFF      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATETIMEOFF     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTIMEOFF         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTIMEOFF        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_PUTTIMEOFFBALANCE  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_PUTTIMEOFFBALANCE = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REJECTTIMEOFF      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REJECTTIMEOFF     = ::Set(::String){"ThrottlingException"}
    # Approves a time off request. Evaluates agent time off balances and
    # group time off allowances before approving. `RuleFailureAction`
    # controls what happens when these evaluations fail. The request is
    # rejected with `CONFLICTING_TIME_OFF_REQUEST` if it overlaps another
    # time off request for the user that is `APPROVED` or being approved.
    #
    # The time off request is processed asynchronously, so a successful call
    # doesn't indicate the final status. Read the resulting status with
    # `GetTimeOff` or from the time off state-change events.
    #
    # Approving an `APPROVED` request succeeds without a change. Approving a
    # `REJECTED` request evaluates the rules again, so it can end `APPROVED`
    # or `REJECTED`, and repeating the call can give a different result.
    # Check the status with `GetTimeOff` before you retry.
    #
    # Returns `ConflictException` if the request is `PENDING` or
    # `CANCELLED`. `PENDING` means Connect Customer is still processing the
    # request asynchronously. Wait until `GetTimeOff` returns a status other
    # than `PENDING`, and then retry.
    #
    # **Important:**
    #
    # When the approval succeeds, Connect Customer cancels any overtime or
    # voluntary time off activity that overlaps the approved window.
    #
    # **Note:**
    #
    # Connect Customer doesn't check whether the principal that calls this
    # operation supervises the user. The staffing group's approval settings
    # also don't apply. IAM permissions are the only control. If you allow a
    # principal to call this operation, that principal can send
    # `RuleFailureAction` `OVERRIDE` and approve a request past failed
    # rules. Grant permission for this operation only to principals that you
    # trust to override time off rules.
    rest_operation approve_time_off, "ApproveTimeOff", ::AWS::ConnectScheduling::ApproveTimeOffRequest, ::AWS::ConnectScheduling::ApproveTimeOffResponse, "POST", "/scheduling/instances/{InstanceId}/users/{UserId}/timeoffs/{TimeOffId}/approve", path_shape: "ApproveTimeOffRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_APPROVETIMEOFF, throttling_error_codes: THROTTLING_ERRORS_APPROVETIMEOFF}

    # Cancels a time off request.
    #
    # Cancelling a `CANCELLED` request succeeds without a change. Returns
    # `ConflictException` if the request is `PENDING`, which means Connect
    # Customer is still processing the request asynchronously. Wait until
    # `GetTimeOff` returns a status other than `PENDING`, and then retry.
    rest_operation cancel_time_off, "CancelTimeOff", ::AWS::ConnectScheduling::CancelTimeOffRequest, ::AWS::ConnectScheduling::CancelTimeOffResponse, "POST", "/scheduling/instances/{InstanceId}/users/{UserId}/timeoffs/{TimeOffId}/cancel", path_shape: "CancelTimeOffRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELTIMEOFF, throttling_error_codes: THROTTLING_ERRORS_CANCELTIMEOFF}

    # Creates a time off request for a user. You don't provide a status,
    # because Connect Customer owns the request lifecycle. To get the
    # decided status, call `GetTimeOff` or use the time off state-change
    # events.
    #
    # `ApprovalType` controls who approves the request. You can specify one
    # of the following values:
    #
    # - `AWAIT_APPROVAL`: the request waits in `AWAITING_APPROVAL` until you
    #   call `ApproveTimeOff` or `RejectTimeOff`. Rule evaluation and the
    #   overlap check run at approval, not at creation. A waiting request
    #   doesn't reserve its window, so another request for the same window
    #   can be approved first.
    # - `AUTOMATIC`: Connect Customer evaluates the rules (time off balances
    #   and group allowances) and decides the request. The request can be
    #   `PENDING` while Connect Customer decides, and then ends `APPROVED`
    #   or `REJECTED`. If it overlaps another time off request for the user,
    #   the requested time off ends `REJECTED` with
    #   `CONFLICTING_TIME_OFF_REQUEST`. It also ends `REJECTED` if it
    #   overlaps overtime or voluntary time off. If the whole window is in
    #   the past, Connect Customer records failed rules as `WARNING` and
    #   doesn't reject the request, whatever the `RuleFailureAction`.
    #
    # The staffing group's *Supervisor approval needed* setting doesn't
    # apply to this operation. `ApprovalType` alone decides whether the
    # request waits for approval. The operation fails with
    # `ValidationException` on `UserId` in the following cases:
    #
    # - The user isn't in a staffing group, or the staffing group isn't
    #   associated with a forecast group.
    # - Time off isn't
    #   [enabled](https://docs.aws.amazon.com/connect/latest/adminguide/enable-to.html)
    #   for the user's staffing group, or the user's staff rules don't allow
    #   time off.
    #
    # To change the dates of a request, cancel it with `CancelTimeOff` and
    # create a new request. The new request has a new `TimeOffId`.
    #
    # **Note:**
    #
    # Connect Customer doesn't check whether the principal that calls this
    # operation supervises the user. The staffing group's approval settings
    # also don't apply. IAM permissions are the only control. If you allow a
    # principal to call this operation, that principal can send
    # `ApprovalType` `AUTOMATIC` with `RuleFailureAction` `OVERRIDE` and
    # approve a request past failed rules. Grant permission for this
    # operation only to principals that you trust to override time off
    # rules.
    #
    # For information about time off in the Connect Customer admin website,
    # see [Time off
    # management](https://docs.aws.amazon.com/connect/latest/adminguide/scheduling-time-off.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation create_time_off, "CreateTimeOff", ::AWS::ConnectScheduling::CreateTimeOffRequest, ::AWS::ConnectScheduling::CreateTimeOffResponse, "POST", "/scheduling/instances/{InstanceId}/users/{UserId}/timeoffs", path_shape: "CreateTimeOffRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETIMEOFF, throttling_error_codes: THROTTLING_ERRORS_CREATETIMEOFF},
      idempotency_token: true

    # Returns a time off request, including its current status and
    # validation results.
    rest_operation get_time_off, "GetTimeOff", ::AWS::ConnectScheduling::GetTimeOffRequest, ::AWS::ConnectScheduling::GetTimeOffResponse, "GET", "/scheduling/instances/{InstanceId}/users/{UserId}/timeoffs/{TimeOffId}", path_shape: "GetTimeOffRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETTIMEOFF, throttling_error_codes: THROTTLING_ERRORS_GETTIMEOFF}

    # Sets the time off balance for one user and shift activity. The value
    # replaces the existing balance rather than adjusting it, so you can
    # safely retry the call. This operation can't remove a balance. To
    # remove one, upload a blank balance in the Connect Customer admin
    # website. For more information, see [Import an agent's time off
    # balance](https://docs.aws.amazon.com/connect/latest/adminguide/upload-timeoff-balance.html)
    # in the *Connect Customer Administrator Guide*.
    rest_operation put_time_off_balance, "PutTimeOffBalance", ::AWS::ConnectScheduling::PutTimeOffBalanceRequest, ::AWS::ConnectScheduling::PutTimeOffBalanceResponse, "PUT", "/scheduling/instances/{InstanceId}/users/{UserId}/timeoff-balances/{ShiftActivityId}", path_shape: "PutTimeOffBalanceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_PUTTIMEOFFBALANCE, throttling_error_codes: THROTTLING_ERRORS_PUTTIMEOFFBALANCE}

    # Rejects a time off request.
    #
    # Rejecting a `REJECTED` request succeeds without a change. Returns
    # `ConflictException` if the request is `PENDING` or `CANCELLED`.
    # `PENDING` means Connect Customer is still processing the request
    # asynchronously. Wait until `GetTimeOff` returns a status other than
    # `PENDING`, and then retry.
    rest_operation reject_time_off, "RejectTimeOff", ::AWS::ConnectScheduling::RejectTimeOffRequest, ::AWS::ConnectScheduling::RejectTimeOffResponse, "POST", "/scheduling/instances/{InstanceId}/users/{UserId}/timeoffs/{TimeOffId}/reject", path_shape: "RejectTimeOffRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REJECTTIMEOFF, throttling_error_codes: THROTTLING_ERRORS_REJECTTIMEOFF}

    OPERATIONS = {
      {name: :approve_time_off, input: ApproveTimeOffRequest, output: ApproveTimeOffResponse, kind: :request},
      {name: :cancel_time_off, input: CancelTimeOffRequest, output: CancelTimeOffResponse, kind: :request},
      {name: :create_time_off, input: CreateTimeOffRequest, output: CreateTimeOffResponse, kind: :request},
      {name: :get_time_off, input: GetTimeOffRequest, output: GetTimeOffResponse, kind: :request},
      {name: :put_time_off_balance, input: PutTimeOffBalanceRequest, output: PutTimeOffBalanceResponse, kind: :request},
      {name: :reject_time_off, input: RejectTimeOffRequest, output: RejectTimeOffResponse, kind: :request},
    }
  end
end
