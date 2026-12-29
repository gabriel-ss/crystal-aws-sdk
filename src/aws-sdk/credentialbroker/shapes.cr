require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CredentialBroker
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    member reason : (AWS::CredentialBroker::AccessDeniedReason | ::String), "reason", converter: AWS::CredentialBroker::Converters::AccessDeniedReason

    define_shape_methods
  end

  # The caller is not authorized to perform the request, or a resource the
  # request depends on refused access. `reason` distinguishes a denial by
  # this service from a denial reported by a dependency the caller
  # configured, such as a customer-owned secret, KMS key, or external
  # identity provider, which usually points at a permission or configuration
  # fix outside this API.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Identifies what denied the request. New values may be added over time,
  # so treat an unrecognized value as a generic authorization failure and
  # rely on `message` for detail.
  ::AWS::Core.define_aws_enum(::AWS::CredentialBroker::AccessDeniedReason, AccessDeniedReason,
    {SecretAccessDenied, "SECRET_ACCESS_DENIED", "The service was denied access to a Secrets Manager secret you own. Check\nthe secret's resource policy and, if it is encrypted with a\ncustomer-managed key, that key's policy."},
    {IdentityCenterAccessDenied, "IDENTITY_CENTER_ACCESS_DENIED", "The service was denied access to the IAM Identity Center instance or\napplication the request needed."},
    {KmsKeyAccessDenied, "KMS_KEY_ACCESS_DENIED", "Caller does not have permission to use the customer-managed KMS key (key\npolicy missing required grants such as kms:Encrypt, kms:Decrypt,\nkms:ReEncrypt*)."},
    {IdentityCenterGrantMissing, "IDENTITY_CENTER_GRANT_MISSING", "The required IAM Identity Center application grant is not configured."},
    {IdentityCenterSessionExpired, "IDENTITY_CENTER_SESSION_EXPIRED", "The IAM Identity Center session has expired. Re-authenticate."},
    {ExternalIdpInvalidRequest, "EXTERNAL_IDP_INVALID_REQUEST", "The external IdP rejected the request as malformed or invalid (RFC 6749\n§5.2 `invalid_request`)."},
    {ExternalIdpInvalidClient, "EXTERNAL_IDP_INVALID_CLIENT", "The external IdP failed client authentication — unknown client, bad\nsecret, or unsupported auth method (RFC 6749 §5.2 `invalid_client`)."},
    {ExternalIdpUnauthorizedClient, "EXTERNAL_IDP_UNAUTHORIZED_CLIENT", "The external IdP determined the authenticated client is not authorized to\nuse this grant type (RFC 6749 §5.2 `unauthorized_client`)."},
    {ExternalIdpInvalidGrant, "EXTERNAL_IDP_INVALID_GRANT", "The external IdP rejected the provided grant as invalid, expired, or\nrevoked (RFC 6749 §5.2 `invalid_grant`)."},
    {ExternalIdpUnsupportedGrantType, "EXTERNAL_IDP_UNSUPPORTED_GRANT_TYPE", "The external IdP does not support the requested grant type (RFC 6749 §5.2\n`unsupported_grant_type`)."},
    {ExternalIdpInvalidScope, "EXTERNAL_IDP_INVALID_SCOPE", "The external IdP rejected the requested scope as invalid, unknown, or\nexceeding what was granted (RFC 6749 §5.2 `invalid_scope`)."},
    {ExternalIdpInvalidTarget, "EXTERNAL_IDP_INVALID_TARGET", "The external IdP rejected the requested resource or audience (RFC 8707\n`invalid_target`)."},
    {ExternalIdpRequestDenied, "EXTERNAL_IDP_REQUEST_DENIED", "The external IdP rejected the token request for another\nconfiguration-related reason not covered by a more specific code. See logs\nfor the upstream error detail."},
    {IdentityCenterSessionAccessDenied, "IDENTITY_CENTER_SESSION_ACCESS_DENIED", "The IAM Identity Center token associated with the request's session is not\nauthorized to perform this operation."},
    {SessionBindingIdentityMismatch, "SESSION_BINDING_IDENTITY_MISMATCH", "The identity that completed the session-binding call is not the identity\nthat started the consent flow. The same identity must do both."},
    {SubjectTokenMissing, "SUBJECT_TOKEN_MISSING", "No stored user token is available to exchange for the requested target.\nThe end user must complete the consent flow for this provider before a\ntoken can be issued on their behalf."},
  )

  class CompleteOAuthSessionBindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The session handle from StartOAuthSession.
    member session_uri : ::String, "sessionUri", required: true

    define_shape_methods
  end

  class CompleteOAuthSessionBindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Echoes the bound session handle.
    member session_uri : ::String, "sessionUri", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    member reason : (AWS::CredentialBroker::ConflictExceptionReason | ::String), "reason", converter: AWS::CredentialBroker::Converters::ConflictExceptionReason

    # The identifier of the resource the request conflicted with, when the
    # service attributes the conflict to a single resource.
    member resource_id : ::String, "resourceId"

    # The type of the resource named by `resourceId`, when present.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. Nothing
  # was changed. Depending on `reason`, the request may succeed if retried
  # once the resource reaches a settled state, or it may require different
  # input (for example a name that is not already taken).
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Identifies the kind of state conflict that caused the request to be
  # rejected. New values may be added over time, so treat an unrecognized
  # value as a generic conflict and rely on `message`.
  ::AWS::Core.define_aws_enum(::AWS::CredentialBroker::ConflictExceptionReason, ConflictExceptionReason,
    {ResourceAlreadyExists, "RESOURCE_ALREADY_EXISTS", "A resource with the requested name already exists in the same scope.\nChoose a different name."},
    {ConcurrentModification, "CONCURRENT_MODIFICATION", "Another request modified the resource at the same time. Read the resource\nagain and retry."},
    {ResourceStateConflict, "RESOURCE_STATE_CONFLICT", "The resource's current status does not permit this operation. Wait until\nit reaches a settled state and retry."},
    {KeyTransitionInProgress, "KEY_TRANSITION_IN_PROGRESS", "The resource's stored credentials are being re-encrypted under a different\nkey. The operation conflicts with that transition and can be retried once\nit completes."},
    {SessionStateConflict, "SESSION_STATE_CONFLICT", "The user consent session is already bound, has expired, or is not waiting\nto be bound, so it cannot be bound again. Start a new consent session."},
  )

  class GetApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name of the credential provider to obtain the key
    # from. The provider must be an API key provider and must be READY.
    member credential_provider_arn : ::String, "credentialProviderArn", required: true

    define_shape_methods
  end

  class GetApiKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The API key. Present it to the third-party API however that API
    # expects, commonly a header or query parameter.
    member api_key : ::String, "apiKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetOAuthTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name of the credential provider to obtain the token
    # from. The provider must be an OAuth provider and must be READY.
    member credential_provider_arn : ::String, "credentialProviderArn", required: true

    # **Required.**
    # How the token is obtained. Must be one of the grant types the provider
    # allows; a grant the provider does not allow is rejected.
    member grant_type : (AWS::CredentialBroker::GrantType | ::String), "grantType", converter: AWS::CredentialBroker::Converters::GrantType, required: true

    # The OAuth scopes to request from the authorization server.
    member scopes : ::Array(::String), "scopes"

    # Resource indicators (RFC 8707) naming the APIs this token is for. Omit
    # unless the authorization server requires them.
    member resources : ::Array(::String), "resources"

    # Audience values (RFC 8693) naming the intended recipients of this
    # token. Omit unless the authorization server requires them.
    member audiences : ::Array(::String), "audiences"

    # Extra parameters to include in the request to the authorization
    # server, for vendor extensions. Added to the standard OAuth parameters;
    # they never override them.
    member custom_parameters : ::Hash(::String, ::String), "customParameters"

    # Request a new token from the authorization server even when the broker
    # already holds a valid one for this provider. Defaults to false, which
    # returns the held token when one is available.
    member force_authentication : ::Bool, "forceAuthentication"

    # Return the token obtained for a consent session that a user has
    # already completed. Supply the handle returned when the session was
    # started.
    member session_uri : ::String, "sessionUri"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credential_provider_arn="
      @credential_provider_arn.inspect(io)
      io << ", grant_type="
      @grant_type.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", audiences="
      @audiences.inspect(io)
      io << ", custom_parameters="
      io << "[REDACTED]"
      io << ", force_authentication="
      @force_authentication.inspect(io)
      io << ", session_uri="
      @session_uri.inspect(io)
      io << ">"
    end
  end

  class GetOAuthTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access token. Present it to the third-party API as a bearer
    # credential.
    member access_token : ::String, "accessToken"

    # When the access token expires. Absent when the authorization server
    # does not report an expiry, in which case the token's lifetime is
    # whatever that server applies.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    # Status of the consent session named in the request, so a repeated call
    # can tell whether the user has finished granting consent.
    member session_status : (AWS::CredentialBroker::SessionStatus | ::String), "sessionStatus", converter: AWS::CredentialBroker::Converters::SessionStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", session_status="
      @session_status.inspect(io)
      io << ">"
    end
  end

  # An OAuth 2.0 grant type. A credential provider declares the grant types
  # it is allowed to use when it is created, and a token request names the
  # grant to use for that call. Requesting a grant the provider does not
  # allow is rejected.
  ::AWS::Core.define_aws_enum(::AWS::CredentialBroker::GrantType, GrantType,
    {ClientCredentials, "CLIENT_CREDENTIALS", "The client authenticates as itself and receives a token representing the\napplication rather than a user (RFC 6749 section 4.4). No user is\ninvolved."},
    {TokenExchange, "TOKEN_EXCHANGE", "An existing token is exchanged for a token scoped to a different audience,\npreserving the identity it represents (RFC 8693). Used to act on behalf of\na caller downstream."},
    {JwtAuthorizationGrant, "JWT_AUTHORIZATION_GRANT", "A signed JWT is presented as the authorization grant (RFC 7523), so no\nclient secret is sent on the token request."},
    {AuthorizationCode, "AUTHORIZATION_CODE", "The end user grants consent in a browser and the resulting authorization\ncode is redeemed for a token (RFC 6749 section 4.1). The token represents\nthat user."},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying. If this field is
    # absent, retry with exponential backoff.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request failed because of an unexpected error in the service.
  # Whether the request took effect is undefined, so for a create or update,
  # read the resource back before retrying. Retryable: the same request may
  # succeed later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The identifier of the resource that could not be found, echoed from
    # the request.
    member resource_id : ::String, "resourceId"

    # The type of the resource named by `resourceId`, when present.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested resource does not exist, or the caller is not permitted to
  # know that it exists. A resource that was deleted, or that is still being
  # created, can also be reported this way.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The identifier of the resource whose quota was exceeded, when the
    # quota applies to a specific resource rather than the account.
    member resource_id : ::String, "resourceId"

    # The type of the resource named by `resourceId`, when present.
    member resource_type : ::String, "resourceType"

    # The Service Quotas requirement that identifies the originating
    # service.
    member service_code : ::String, "serviceCode"

    # The Service Quotas requirement that identifies the originating quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request would exceed a service quota, so it was rejected and nothing
  # was created or changed. Delete resources that are no longer needed, or
  # request a quota increase in Service Quotas using `serviceCode` and
  # `quotaCode`, then retry.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying. If this field is
    # absent, retry with exponential backoff.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # A downstream dependency the broker relies on is temporarily unavailable,
  # notably the customer's external IdP token/discovery endpoint (upstream
  # 5xx, `server_error`, or `temporarily_unavailable`). Retryable: the same
  # request may succeed later.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::CredentialBroker::SessionStatus, SessionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  class StartOAuthSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name of the credential provider the user is granting
    # consent for.
    member credential_provider_arn : ::String, "credentialProviderArn", required: true

    # The OAuth scopes to request from the authorization server.
    member scopes : ::Array(::String), "scopes"

    # **Required.**
    # The URL the end user's browser is returned to once they have responded
    # to the consent prompt. Must match one of the session-binding URLs
    # allowed on the provider.
    member session_binding_url : ::String, "sessionBindingUrl", required: true

    # Resource indicators (RFC 8707) naming the APIs this token is for. Omit
    # unless the authorization server requires them.
    member resources : ::Array(::String), "resources"

    # Audience values (RFC 8693) naming the intended recipients of this
    # token. Omit unless the authorization server requires them.
    member audiences : ::Array(::String), "audiences"

    # Extra parameters to include in the request to the authorization
    # server, for vendor extensions. Added to the standard OAuth parameters;
    # they never override them.
    member custom_parameters : ::Hash(::String, ::String), "customParameters"

    # An opaque string of your own that is sent back to your session-binding
    # URL unchanged. Use it to tie the response to the request you issued,
    # so your handler can reject a response it did not initiate.
    member custom_state : ::String, "customState"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credential_provider_arn="
      @credential_provider_arn.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ", session_binding_url="
      @session_binding_url.inspect(io)
      io << ", resources="
      @resources.inspect(io)
      io << ", audiences="
      @audiences.inspect(io)
      io << ", custom_parameters="
      io << "[REDACTED]"
      io << ", custom_state="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartOAuthSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL to send the end user's browser to so they can grant consent.
    # Present only when consent is required; absent when a token was
    # available and is returned instead.
    member authorization_url : ::String, "authorizationUrl"

    # Opaque handle to the pending consent session. Present only when
    # interactive consent is required (absent when accessToken is returned).
    member session_uri : ::String, "sessionUri"

    # Status of the session (IN_PROGRESS when consent is required).
    member session_status : (AWS::CredentialBroker::SessionStatus | ::String), "sessionStatus", converter: AWS::CredentialBroker::Converters::SessionStatus

    # Present only when a valid token already existed (no consent needed).
    member access_token : ::String, "accessToken"

    # Expiry of accessToken when returned.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authorization_url="
      @authorization_url.inspect(io)
      io << ", session_uri="
      @session_uri.inspect(io)
      io << ", session_status="
      @session_status.inspect(io)
      io << ", access_token="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying. If this field is
    # absent, retry with exponential backoff.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied because the caller exceeded a request rate limit.
  # Nothing was changed. Retry with exponential backoff, honoring
  # `retryAfterSeconds` when it is present.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    member reason : (AWS::CredentialBroker::ValidationExceptionReason | ::String), "reason", converter: AWS::CredentialBroker::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The request is not valid. The request was rejected before any change was
  # made, so it is safe to correct the input and retry. Use `reason` to
  # branch in code and `message` for the human-readable detail of which
  # field or combination of fields was at fault.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Identifies which validation check a request failed. New values may be
  # added over time, so treat an unrecognized value as a generic validation
  # failure and rely on `message` for detail.
  ::AWS::Core.define_aws_enum(::AWS::CredentialBroker::ValidationExceptionReason, ValidationExceptionReason,
    {MissingRequiredField, "MISSING_REQUIRED_FIELD", "A required or conditionally-required field is absent."},
    {InvalidFieldValue, "INVALID_FIELD_VALUE", "A single field's value violates a format/length/pattern rule."},
    {InvalidSecretReference, "INVALID_SECRET_REFERENCE", "The referenced AWS Secrets Manager secret could not be found or read, the\nJSON key named in the reference is absent from the secret, or the secret's\nvalue is not valid JSON."},
    {FieldCombinationInvalid, "FIELD_COMBINATION_INVALID", "Two fields were supplied that are mutually exclusive, or a field that\nrequires exactly one of several alternatives received none or more than\none — for example how the secret is supplied, how endpoints are\ndiscovered, or how the requester is identified for an on-behalf-of\nexchange."},
    {UnsupportedConfiguration, "UNSUPPORTED_CONFIGURATION", "Every field is individually valid, but the service does not support this\ncombination — for example a capability the chosen vendor does not offer,\nor a feature not yet available in this Region."},
    {ImmutableFieldChange, "IMMUTABLE_FIELD_CHANGE", "The update tried to change a field that is fixed once the resource is\ncreated, such as its vendor or its provider type."},
    {IdempotentParameterMismatch, "IDEMPOTENT_PARAMETER_MISMATCH", "The same idempotency token was reused with different request parameters.\nUse a new token, or resend the original request unchanged."},
    {InvalidIdentityCenterInstanceReference, "INVALID_IDENTITY_CENTER_INSTANCE_REFERENCE", "The referenced IAM Identity Center instance does not exist or is not\naccessible."},
    {KmsKeyNotFound, "KMS_KEY_NOT_FOUND", "The customer-managed KMS key ARN is malformed or does not exist."},
    {KmsKeyDisabled, "KMS_KEY_DISABLED", "The customer-managed KMS key is disabled."},
    {KmsKeyInvalidState, "KMS_KEY_INVALID_STATE", "The customer-managed KMS key is in an invalid state (e.g. pending deletion\nor pending import)."},
    {KmsKeyInvalidUsage, "KMS_KEY_INVALID_USAGE", "The customer-managed KMS key usage is not compatible (must support\nENCRYPT_DECRYPT)."},
    {InvalidDiscoveryMetadata, "INVALID_DISCOVERY_METADATA", "The OAuth discovery document is missing, unparseable, or lacks required\nfields (e.g. token_endpoint). Fix the discovery URL or the IdP's\n.well-known document."},
    {InvalidIdpResponse, "INVALID_IDP_RESPONSE", "The external IdP returned an HTTP 200 token response that violates RFC\n6749 §5.1 — the body is unparseable or is missing the required\naccess_token."},
    {SessionBindingUrlNotAllowed, "SESSION_BINDING_URL_NOT_ALLOWED", "The supplied `sessionBindingUrl` is not one of the provider's\n`allowedSessionBindingUrls`. Add the URL to the provider, or use one that\nis already allowed."},
    {GrantTypeNotAllowed, "GRANT_TYPE_NOT_ALLOWED", "The provider's `allowedGrantTypes` does not include `AUTHORIZATION_CODE`,\nso it cannot start a user consent flow. Update the provider to allow that\ngrant type."},
    {ExternalIdpUnavailable, "EXTERNAL_IDP_UNAVAILABLE", "The external identity provider that the caller configured did not return a\nusable response to the token or discovery request — for example its\nendpoint could not be reached, or it answered with something other than\nthe expected token or metadata. This is a problem with the caller's IdP\nconfiguration or that external dependency, surfaced as a client-side\nvalidation error — it is not a failure or unavailability of this\nservice. Verify the configured IdP endpoint is correct and responding as\nexpected."},
  )
end
