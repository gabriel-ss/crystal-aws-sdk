require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Signin
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("signin", config, sdk_id: "Signin")
    end

    private RETRYABLE_ERRORS_CREATEOAUTH2TOKENWITHTOKENEXCHANGE = ::Set(::String){"ServiceUnavailableException"}
    # Revokes up to five sign-in sessions. A revoked session can no longer
    # be refreshed. Revoking a session that is already revoked succeeds.
    # Each session must belong to the identity specified by principalArn, or
    # to the caller if principalArn is omitted. Failures for individual
    # sessions are returned in the errors list and do not fail the whole
    # request.
    rest_operation batch_revoke_sessions, "BatchRevokeSessions", ::AWS::Signin::BatchRevokeSessionsRequest, ::AWS::Signin::BatchRevokeSessionsResponse, "POST", "/batch-revoke-sessions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: true)

    # Creates a bearer token that represents your IAM credentials and can be
    # used to access a supported AWS service. By default, the token is valid
    # for 12 hours.
    rest_operation create_bearer_token, "CreateBearerToken", ::AWS::Signin::CreateBearerTokenRequest, ::AWS::Signin::CreateBearerTokenResponse, "POST", "/v1/token?x-amz-token-request-type=bearer",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsError, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_o_auth_endpoint: true)

    # Exchanges an authorization code or refresh token for an OAuth 2.0
    # access token and refresh token.
    rest_operation create_o_auth2_token, "CreateOAuth2Token", ::AWS::Signin::CreateOAuth2TokenRequest, ::AWS::Signin::CreateOAuth2TokenResponse, "POST", "/v1/token", decode: :response,
      body: (input.token_input.try(&.to_json) || "{}"), content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsError, ValidationException],
      traits: {unsigned: true, response_contains_sensitive: true},
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: false)

    # Exchanges client credentials for an OAuth 2.0 access token scoped to a
    # resource, which you can use to access AWS services from applications.
    rest_operation create_o_auth2_token_with_iam, "CreateOAuth2TokenWithIAM", ::AWS::Signin::CreateOAuth2TokenWithIAMRequest, ::AWS::Signin::CreateOAuth2TokenWithIAMResponse, "POST", "/v1/token?x-amz-client-auth-method=iam",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsError, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_o_auth_endpoint: true)

    # Exchanges a supported token for an OAuth 2.0 access token scoped to a
    # resource, which you can use to access AWS services from applications.
    rest_operation create_o_auth2_token_with_token_exchange, "CreateOAuth2TokenWithTokenExchange", ::AWS::Signin::CreateOAuth2TokenWithTokenExchangeRequest, ::AWS::Signin::CreateOAuth2TokenWithTokenExchangeResponse, "POST", "/v1/token?x-amz-oauth-token-method=token-exchange",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidGrantException, InvalidScopeException, ServiceUnavailableException, TooManyRequestsError, ValidationException],
      traits: {unsigned: true, response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_CREATEOAUTH2TOKENWITHTOKENEXCHANGE},
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_o_auth_endpoint: true)

    # Delete console authorization configuration with automatic scope
    # detection
    rest_operation delete_console_authorization_configuration, "DeleteConsoleAuthorizationConfiguration", ::AWS::Signin::DeleteConsoleAuthorizationConfigurationRequest, ::AWS::Signin::DeleteConsoleAuthorizationConfigurationResponse, "POST", "/delete-console-authorization-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: true)

    # Remove a permission statement from the account's SignIn resource-based
    # policy
    rest_operation delete_resource_permission_statement, "DeleteResourcePermissionStatement", ::AWS::Signin::DeleteResourcePermissionStatementRequest, ::AWS::Signin::DeleteResourcePermissionStatementResponse, "POST", "/delete-resource-permission-statement",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: true),
      idempotency_token: true

    # Get console authorization configuration with automatic scope detection
    rest_operation get_console_authorization_configuration, "GetConsoleAuthorizationConfiguration", ::AWS::Signin::GetConsoleAuthorizationConfigurationRequest, ::AWS::Signin::GetConsoleAuthorizationConfigurationResponse, "POST", "/get-console-authorization-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: true)

    # Retrieve the account's consolidated SignIn resource-based policy
    rest_operation get_resource_policy, "GetResourcePolicy", ::AWS::Signin::GetResourcePolicyRequest, ::AWS::Signin::GetResourcePolicyResponse, "POST", "/get-resource-policy",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsError],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: true)

    # Returns the details of a single sign-in session. The session must
    # belong to the identity specified by principalArn, or to the caller if
    # principalArn is omitted. A session that belongs to a different
    # identity or account is reported as not found.
    rest_operation get_session, "GetSession", ::AWS::Signin::GetSessionRequest, ::AWS::Signin::GetSessionResponse, "POST", "/get-session",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: true)

    # Inspects the metadata and active state of an OAuth 2.0 access token or
    # refresh token.
    #
    # Implements RFC 7662 OAuth 2.0 Token Introspection over a
    # SigV4-authenticated endpoint. Returns the claims associated with a
    # token issued by AWS Sign-In.
    rest_operation introspect_o_auth2_token_with_iam, "IntrospectOAuth2TokenWithIAM", ::AWS::Signin::IntrospectOAuth2TokenWithIAMRequest, ::AWS::Signin::IntrospectOAuth2TokenWithIAMResponse, "POST", "/v1/introspect?x-amz-client-auth-method=iam",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_o_auth_endpoint: true)

    # Retrieve all permission statements in the account's SignIn
    # resource-based policy
    rest_operation list_resource_permission_statements, "ListResourcePermissionStatements", ::AWS::Signin::ListResourcePermissionStatementsRequest, ::AWS::Signin::ListResourcePermissionStatementsResponse, "POST", "/list-resource-permission-statements",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: true)

    # Lists sign-in sessions for an IAM identity in your account. If you
    # omit principalArn, the operation lists the caller's own sessions.
    # Specify a user or role ARN to list that identity's sessions, or
    # specify arn:aws:iam::{account-id}:* to list all sessions in the
    # account. Filters are combined with a logical AND.
    rest_operation list_sessions, "ListSessions", ::AWS::Signin::ListSessionsRequest, ::AWS::Signin::ListSessionsResponse, "POST", "/list-sessions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: true)

    # Enable console authorization configuration with automatic scope
    # detection
    rest_operation put_console_authorization_configuration, "PutConsoleAuthorizationConfiguration", ::AWS::Signin::PutConsoleAuthorizationConfigurationRequest, ::AWS::Signin::PutConsoleAuthorizationConfigurationResponse, "POST", "/put-console-authorization-configuration",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: true)

    # Create a permission statement in the account's SignIn resource-based
    # policy
    rest_operation put_resource_permission_statement, "PutResourcePermissionStatement", ::AWS::Signin::PutResourcePermissionStatementRequest, ::AWS::Signin::PutResourcePermissionStatementResponse, "POST", "/put-resource-permission-statement",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_control_plane: true),
      idempotency_token: true

    # Revokes an OAuth 2.0 refresh token and its associated token chain.
    rest_operation revoke_o_auth2_token_with_iam, "RevokeOAuth2TokenWithIAM", ::AWS::Signin::RevokeOAuth2TokenWithIAMRequest, ::AWS::Signin::RevokeOAuth2TokenWithIAMResponse, "POST", "/v1/revoke?x-amz-client-auth-method=iam",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, TooManyRequestsError, ValidationException],
      static_endpoint_params: ::AWS::Signin::Client::EndpointParams.new(is_o_auth_endpoint: true)

    def list_resource_permission_statements_pages(input : ListResourcePermissionStatementsRequest) : ::Iterator(ListResourcePermissionStatementsResponse)
      Paginators::ListResourcePermissionStatements.new(self, input)
    end

    define_kwargs_overload(:list_resource_permission_statements_pages, ListResourcePermissionStatementsRequest, ::Iterator(ListResourcePermissionStatementsResponse))

    def list_resource_permission_statements_each_item(input : ListResourcePermissionStatementsRequest) : ::Iterator(PermissionStatementSummary)
      list_resource_permission_statements_pages(input).flat_map do |page|
        page.permission_statements || ::Array(PermissionStatementSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_permission_statements_each_item, ListResourcePermissionStatementsRequest, ::Iterator(PermissionStatementSummary))

    def list_sessions_pages(input : ListSessionsRequest) : ::Iterator(ListSessionsResponse)
      Paginators::ListSessions.new(self, input)
    end

    define_kwargs_overload(:list_sessions_pages, ListSessionsRequest, ::Iterator(ListSessionsResponse))

    def list_sessions_each_item(input : ListSessionsRequest) : ::Iterator(Session)
      list_sessions_pages(input).flat_map do |page|
        page.items || ::Array(Session?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sessions_each_item, ListSessionsRequest, ::Iterator(Session))
    OPERATIONS = {
      {name: :batch_revoke_sessions, input: BatchRevokeSessionsRequest, output: BatchRevokeSessionsResponse, kind: :request},
      {name: :create_bearer_token, input: CreateBearerTokenRequest, output: CreateBearerTokenResponse, kind: :request},
      {name: :create_o_auth2_token, input: CreateOAuth2TokenRequest, output: CreateOAuth2TokenResponse, kind: :request},
      {name: :create_o_auth2_token_with_iam, input: CreateOAuth2TokenWithIAMRequest, output: CreateOAuth2TokenWithIAMResponse, kind: :request},
      {name: :create_o_auth2_token_with_token_exchange, input: CreateOAuth2TokenWithTokenExchangeRequest, output: CreateOAuth2TokenWithTokenExchangeResponse, kind: :request},
      {name: :delete_console_authorization_configuration, input: DeleteConsoleAuthorizationConfigurationRequest, output: DeleteConsoleAuthorizationConfigurationResponse, kind: :request},
      {name: :delete_resource_permission_statement, input: DeleteResourcePermissionStatementRequest, output: DeleteResourcePermissionStatementResponse, kind: :request},
      {name: :get_console_authorization_configuration, input: GetConsoleAuthorizationConfigurationRequest, output: GetConsoleAuthorizationConfigurationResponse, kind: :request},
      {name: :get_resource_policy, input: GetResourcePolicyRequest, output: GetResourcePolicyResponse, kind: :request},
      {name: :get_session, input: GetSessionRequest, output: GetSessionResponse, kind: :request},
      {name: :introspect_o_auth2_token_with_iam, input: IntrospectOAuth2TokenWithIAMRequest, output: IntrospectOAuth2TokenWithIAMResponse, kind: :request},
      {name: :list_resource_permission_statements, input: ListResourcePermissionStatementsRequest, output: ListResourcePermissionStatementsResponse, kind: :request},
      {name: :list_sessions, input: ListSessionsRequest, output: ListSessionsResponse, kind: :request},
      {name: :put_console_authorization_configuration, input: PutConsoleAuthorizationConfigurationRequest, output: PutConsoleAuthorizationConfigurationResponse, kind: :request},
      {name: :put_resource_permission_statement, input: PutResourcePermissionStatementRequest, output: PutResourcePermissionStatementResponse, kind: :request},
      {name: :revoke_o_auth2_token_with_iam, input: RevokeOAuth2TokenWithIAMRequest, output: RevokeOAuth2TokenWithIAMResponse, kind: :request},
    }
  end
end
