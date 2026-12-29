require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CODAAccess
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("CODAAccess_20261007", "coda-access", "1.0", config, sdk_id: "CODA Access")
    end

    private RETRYABLE_ERRORS_ISSUEGRANTCONTEXT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ISSUEGRANTCONTEXT = ::Set(::String){"ThrottlingException"}
    # Returns a grant context for a capability grant. To assume the grant's
    # role, call the STS AssumeRole operation with the grant context's
    # `RoleArn` as the role to assume and its `ProvidedContext` as an entry
    # in `ProvidedContexts`. You must have permission for `sts:AssumeRole`
    # and `sts:SetContext` on the role.
    #
    # The access group's resource policy must allow you, and the grant must
    # be associated with the access group. The grant must be `ACTIVE` and of
    # type `DELEGATION_AND_ACCESS`, and its delegation must be `ACCEPTED`
    # and not about to expire. Otherwise, or if the access group or the
    # grant does not exist or is not in your account, the operation fails
    # with `AccessDeniedException`. The session context mapping of your
    # account must set `Operator` and `OperatorEntity`, and both must
    # resolve for the calling principal; otherwise, the operation fails with
    # `ValidationException`.
    #
    # The grant context is valid only for the calling principal and only for
    # the role in its `RoleArn`. The session that you obtain lasts up to 1
    # hour and ends no later than the delegation's `ExpiresAt`. IAM CODA
    # does not issue credentials, and a grant context does not guarantee
    # that the role's trust policy allows you to assume the role. Each call
    # returns a new grant context, and an unused grant context expires.
    json_operation issue_grant_context, "IssueGrantContext", ::AWS::CODAAccess::IssueGrantContextRequest, ::AWS::CODAAccess::IssueGrantContextResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_ISSUEGRANTCONTEXT, throttling_error_codes: THROTTLING_ERRORS_ISSUEGRANTCONTEXT}

    OPERATIONS = {
      {name: :issue_grant_context, input: IssueGrantContextRequest, output: IssueGrantContextResponse, kind: :request},
    }
  end
end
