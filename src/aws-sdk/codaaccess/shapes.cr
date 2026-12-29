require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CODAAccess
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # The values that you present to the STS AssumeRole operation to assume a
  # capability grant's role, with the role that they are bound to and their
  # expiration time.
  class GrantContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the role to assume. The grant context is valid only for
    # this role.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The entry to pass in `ProvidedContexts` on AssumeRole.
    member provided_context : AWS::CODAAccess::ProvidedContext, "ProvidedContext", required: true

    # **Required.**
    # The date and time when the grant context expires. Present the grant
    # context to AssumeRole before this time.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The request ID of the IssueGrantContext call, which is also the
    # `x-amzn-RequestId` response header and the `requestID` of the call's
    # CloudTrail event. Use this value to correlate the AssumeRole call with
    # that event.
    member request_id : ::String, "RequestId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " role_arn="
      @role_arn.inspect(io)
      io << ", provided_context="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", request_id="
      @request_id.inspect(io)
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request failed because of an unexpected server-side error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class IssueGrantContextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the access group to issue the grant context for.
    member access_group_arn : ::String, "AccessGroupArn", required: true

    # **Required.**
    # The ARN of the capability grant to issue the grant context for.
    member capability_grant_arn : ::String, "CapabilityGrantArn", required: true

    define_shape_methods
  end

  class IssueGrantContextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The issued grant context.
    member grant_context : AWS::CODAAccess::GrantContext, "GrantContext", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " grant_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A context assertion and the context provider that issued it. Pass the
  # two values together as an entry of `ProvidedContexts` on AssumeRole,
  # under the same member names.
  class ProvidedContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM CODA context provider for STS.
    member provider_arn : ::String, "ProviderArn", required: true

    # **Required.**
    # The signed, opaque assertion. Pass it through unaltered; any change
    # invalidates it.
    member context_assertion : ::String, "ContextAssertion", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " provider_arn="
      @provider_arn.inspect(io)
      io << ", context_assertion="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because of throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was rejected because the input is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
