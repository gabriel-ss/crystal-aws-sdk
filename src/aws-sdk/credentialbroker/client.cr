require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CredentialBroker
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("credentialbroker", config, sdk_id: "CredentialBroker")
    end

    private RETRYABLE_ERRORS_COMPLETEOAUTHSESSIONBINDING  = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_COMPLETEOAUTHSESSIONBINDING = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETAPIKEY                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETAPIKEY                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETOAUTHTOKEN                = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETOAUTHTOKEN               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTOAUTHSESSION            = ::Set(::String){"InternalServerException", "ServiceUnavailableException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTOAUTHSESSION           = ::Set(::String){"ThrottlingException"}
    # Completes a consent session. Call this from the handler at your
    # session-binding URL, over a session carrying the same end-user
    # identity that started the flow. On a match the broker obtains the
    # token and holds it for later retrieval. On a mismatch it fails with
    # AccessDeniedException and reason SESSION_BINDING_IDENTITY_MISMATCH,
    # and no token is kept.
    rest_operation complete_o_auth_session_binding, "CompleteOAuthSessionBinding", ::AWS::CredentialBroker::CompleteOAuthSessionBindingRequest, ::AWS::CredentialBroker::CompleteOAuthSessionBindingResponse, "POST", "/CompleteOAuthSessionBinding",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_COMPLETEOAUTHSESSIONBINDING, throttling_error_codes: THROTTLING_ERRORS_COMPLETEOAUTHSESSIONBINDING}

    # Retrieves the API key held by an API key credential provider. The
    # broker reads the key from the AWS Secrets Manager secret the provider
    # was configured with and returns it, so your workload does not need its
    # own access to that secret.
    rest_operation get_api_key, "GetApiKey", ::AWS::CredentialBroker::GetApiKeyRequest, ::AWS::CredentialBroker::GetApiKeyResponse, "POST", "/GetApiKey",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETAPIKEY, throttling_error_codes: THROTTLING_ERRORS_GETAPIKEY}

    # Retrieves an OAuth access token from a credential provider. The broker
    # authenticates to the provider's authorization server with the client
    # credentials configured on the provider, obtains a token, and returns
    # it — so your workload never handles the provider's client secret.
    #
    # The broker caches the access token it obtains until that token
    # expires, or for up to one hour when the token's own lifetime is longer
    # than an hour. A call made while a cached token is still valid returns
    # that token instead of requesting a new one; set `forceAuthentication`
    # to bypass the cache and force a fresh request to the authorization
    # server.
    #
    # The grant type you name must be one the provider allows.
    # CLIENT_CREDENTIALS returns a token representing the workload itself;
    # TOKEN_EXCHANGE returns a token that preserves the identity of the
    # caller the workload is acting for; AUTHORIZATION_CODE returns a token
    # representing an end user who granted consent, and requires a consent
    # session that user has already completed, named in `sessionUri`;
    # JWT_AUTHORIZATION_GRANT presents a signed JWT as the grant, so no
    # client secret is sent on the token request. Of the supported vendors,
    # only Microsoft Entra ID accepts this grant today: Entra implements
    # on-behalf-of delegation with the RFC 7523 JWT bearer grant
    # (`urn:ietf:params:oauth:grant-type:jwt-bearer`), where other
    # authorization servers use RFC 8693 token exchange.
    rest_operation get_o_auth_token, "GetOAuthToken", ::AWS::CredentialBroker::GetOAuthTokenRequest, ::AWS::CredentialBroker::GetOAuthTokenResponse, "POST", "/oauth2/token",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETOAUTHTOKEN, throttling_error_codes: THROTTLING_ERRORS_GETOAUTHTOKEN}

    # Starts a consent session so an end user can authorize the broker to
    # obtain tokens on their behalf. Returns a URL to send the user's
    # browser to, and a handle identifying the session.
    #
    # Call this when GetOAuthToken returns no token for a provider that
    # requires user consent. When a valid token is already available, this
    # returns it directly and no consent is needed.
    #
    # The operation is not idempotent and takes no idempotency token: it is
    # an OAuth consent-flow step rather than durable resource creation. A
    # replayed session is rejected by `CompleteOAuthSessionBinding` with
    # `SESSION_STATE_CONFLICT`.
    rest_operation start_o_auth_session, "StartOAuthSession", ::AWS::CredentialBroker::StartOAuthSessionRequest, ::AWS::CredentialBroker::StartOAuthSessionResponse, "POST", "/StartOAuthSession",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_STARTOAUTHSESSION, throttling_error_codes: THROTTLING_ERRORS_STARTOAUTHSESSION}

    OPERATIONS = {
      {name: :complete_o_auth_session_binding, input: CompleteOAuthSessionBindingRequest, output: CompleteOAuthSessionBindingResponse, kind: :request},
      {name: :get_api_key, input: GetApiKeyRequest, output: GetApiKeyResponse, kind: :request},
      {name: :get_o_auth_token, input: GetOAuthTokenRequest, output: GetOAuthTokenResponse, kind: :request},
      {name: :start_o_auth_session, input: StartOAuthSessionRequest, output: StartOAuthSessionResponse, kind: :request},
    }
  end
end
