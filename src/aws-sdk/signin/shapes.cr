require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Signin
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One of TOKEN_EXPIRED, AUTHCODE_EXPIRED, USER_CREDENTIALS_CHANGED, or
    # INSUFFICIENT_PERMISSIONS.
    member error : (AWS::Signin::OAuth2ErrorCode | ::String), "error", converter: AWS::Signin::Converters::OAuth2ErrorCode

    # **Required.**
    # The reason access was denied.
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains the scoped, temporary AWS credentials used to sign requests
  # with SigV4. Valid for 15 minutes.
  class AccessToken
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS access key ID for the temporary credentials.
    member access_key_id : ::String, "accessKeyId", required: true

    # **Required.**
    # The AWS secret access key used to sign requests.
    member secret_access_key : ::String, "secretAccessKey", required: true

    # **Required.**
    # The session token that validates the temporary security credentials.
    member session_token : ::String, "sessionToken", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      io << "[REDACTED]"
      io << ", secret_access_key="
      io << "[REDACTED]"
      io << ", session_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A session that could not be revoked
  class BatchRevokeSessionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session ARN
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The error code
    member code : ::String, "code", required: true

    # **Required.**
    # The error message
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Input for BatchRevokeSessions operation
  class BatchRevokeSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identity that owns the sessions. Omit to use the caller. Specify
    # arn:aws:iam::{account-id}:* to revoke any session in the account.
    member principal_arn : ::String, "principalArn"

    # **Required.**
    # The ARNs of the sessions to revoke
    member session_arns : ::Array(::String), "sessionArns", required: true

    # The reason for revoking the sessions
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Output for BatchRevokeSessions operation
  class BatchRevokeSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sessions that were revoked
    member revoked_sessions : ::Array(AWS::Signin::RevokedSession), "revokedSessions", required: true

    # **Required.**
    # Sessions that could not be revoked
    member errors : ::Array(AWS::Signin::BatchRevokeSessionError), "errors", required: true

    define_shape_methods
  end

  # Type of OAuth client that created a session
  ::AWS::Core.define_aws_enum(::AWS::Signin::ClientType, ClientType,
    {Cli, "CLI", "The AWS CLI"},
    {Mcp, "MCP", "An MCP server"},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # OAuth 2.0 error code indicating conflict Will be CONFLICT
    member error : (AWS::Signin::OAuth2ErrorCode | ::String), "error", converter: AWS::Signin::Converters::OAuth2ErrorCode

    # **Required.**
    # Detailed message explaining the conflict Provides specific information
    # about what caused the conflict
    member message : ::String, "message"

    define_shape_methods
  end

  # Error thrown when request conflicts with current state
  #
  # HTTP Status Code: 409 Conflict
  #
  # Used when the request conflicts with the current state of the resource
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Input structure for CreateBearerToken operation
  class CreateBearerTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The grant type. Must be "client_credentials".
    member grant_type : ::String, "grant_type", required: true

    # **Required.**
    # The AWS service the bearer token is for. Example: "ecr.amazonaws.com".
    member resource : ::String, "resource", required: true

    # The requested token lifetime in seconds, from 300 (5 minutes) up to
    # the maximum allowed for the service, currently 43200 (12 hours). If
    # omitted, the token is valid for 12 hours.
    member duration_seconds : ::Int32, "duration"

    define_shape_methods
  end

  # Output structure for CreateBearerToken operation
  #
  # Contains the bearer token, its type, and its lifetime.
  class CreateBearerTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The bearer token. Present it to the AWS service named in the request.
    member access_token : ::String, "access_token", required: true

    # **Required.**
    # The token type. Always "Bearer".
    member token_type : ::String, "token_type", required: true

    # **Required.**
    # Token lifetime in seconds.
    member expires_in : ::Int32, "expires_in", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", token_type="
      @token_type.inspect(io)
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ">"
    end
  end

  # Input structure for CreateOAuth2Token operation
  #
  # Contains flattened token operation inputs for both authorization code
  # and refresh token flows. The operation type is determined by the
  # grant_type parameter in the request body.
  class CreateOAuth2TokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Flattened token operation inputs. The "grant_type" in the request body
    # determines the specific operation.
    member token_input : AWS::Signin::CreateOAuth2TokenRequestBody, "tokenInput", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token_input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request body for creating an OAuth 2.0 token. Supports both the
  # authorization code and refresh token flows, selected by the "grant_type"
  # parameter.
  class CreateOAuth2TokenRequestBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The OAuth 2.0 client identifier. Expected values:
    # "arn:aws:signin:::devtools/same-device" or
    # "arn:aws:signin:::devtools/cross-device".
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The OAuth 2.0 grant type. Supported values:
    # - "authorization_code" - Exchange an authorization code for tokens.
    # - "refresh_token" - Use a refresh token to obtain a new access token.
    member grant_type : ::String, "grantType", required: true

    # The authorization code received from the "/v1/authorize" endpoint.
    # Required when "grant_type=authorization_code".
    member code : ::String, "code"

    # The redirect URI that was used in the original authorization request.
    # Must match exactly. Required when "grant_type=authorization_code".
    member redirect_uri : ::String, "redirectUri"

    # The PKCE code verifier that proves possession of the original code
    # challenge. Required when "grant_type=authorization_code".
    member code_verifier : ::String, "codeVerifier"

    # The refresh token issued by a previous token response. Required when
    # "grant_type=refresh_token".
    member refresh_token : ::String, "refreshToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", grant_type="
      @grant_type.inspect(io)
      io << ", code="
      @code.inspect(io)
      io << ", redirect_uri="
      @redirect_uri.inspect(io)
      io << ", code_verifier="
      @code_verifier.inspect(io)
      io << ", refresh_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Output structure for CreateOAuth2Token operation
  #
  # Contains flattened token operation outputs for both authorization code
  # and refresh token flows. The response content depends on the grant_type
  # from the original request.
  class CreateOAuth2TokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Flattened token operation outputs. The specific response fields depend
    # on the grant_type used in the request.
    member token_output : AWS::Signin::CreateOAuth2TokenResponseBody, "tokenOutput", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure, payload_required: true, member_name: "tokenOutput"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token_output="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The response body for an OAuth 2.0 token request. The fields returned
  # depend on the "grant_type". The authorization code flow returns
  # "refresh_token" and "id_token". The refresh token flow omits "id_token".
  class CreateOAuth2TokenResponseBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access token issued by the authorization server. The token
    # contains temporary AWS security credentials that you use to sign
    # requests with SigV4.
    member access_token : AWS::Signin::AccessToken, "accessToken", required: true

    # **Required.**
    # The type of token issued. Value is "aws_sigv4".
    member token_type : ::String, "tokenType", required: true

    # **Required.**
    # The number of seconds until the access token expires. Maximum value is
    # 900 seconds (15 minutes).
    member expires_in : ::Int32, "expiresIn", required: true

    # **Required.**
    # A refresh token that can be used to obtain new access tokens without
    # re-authenticating.
    member refresh_token : ::String, "refreshToken", required: true

    # A JSON Web Token (JWT) containing user identity claims. Present only
    # when "grant_type=authorization_code". Not included in refresh token
    # responses.
    member id_token : ::String, "idToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", token_type="
      @token_type.inspect(io)
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ", refresh_token="
      io << "[REDACTED]"
      io << ", id_token="
      @id_token.inspect(io)
      io << ">"
    end
  end

  # Input structure for CreateOAuth2TokenWithIAM operation
  class CreateOAuth2TokenWithIAMRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The OAuth 2.0 grant type. Must be "client_credentials".
    member grant_type : ::String, "grant_type", required: true

    # **Required.**
    # The OAuth resource for which the access token is requested. Example:
    # "aws-mcp.amazonaws.com".
    member resource : ::String, "resource", required: true

    define_shape_methods
  end

  # Output structure for CreateOAuth2TokenWithIAM operation
  #
  # Contains the access token, token type, and expiration as defined in RFC
  # 6749 §5.1.
  class CreateOAuth2TokenWithIAMResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access token containing principal identity, resource scope, and
    # session metadata.
    member access_token : ::String, "access_token", required: true

    # **Required.**
    # The token type. Always "Bearer" as defined in RFC 6749.
    member token_type : ::String, "token_type", required: true

    # **Required.**
    # The token lifetime in seconds. Value is the minimum of the caller's
    # session validity and 1 hour (3600 seconds).
    member expires_in : ::Int32, "expires_in", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", token_type="
      @token_type.inspect(io)
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ">"
    end
  end

  # Input structure for CreateOAuth2TokenWithTokenExchange operation
  class CreateOAuth2TokenWithTokenExchangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The OAuth 2.0 grant type. Currently supports
    # "urn:ietf:params:oauth:grant-type:token-exchange" and
    # "urn:ietf:params:oauth:grant-type:jwt-bearer".
    member grant_type : ::String, "grant_type", required: true

    # The subject token that represents the identity of the party on whose
    # behalf the request is made. Required when
    # "grant_type=urn:ietf:params:oauth:grant-type:token-exchange".
    member subject_token : ::String, "subject_token"

    # The token type of the subject token. Currently only supports
    # "urn:ietf:params:oauth:token-type:jwt". Required when
    # "grant_type=urn:ietf:params:oauth:grant-type:token-exchange".
    member subject_token_type : ::String, "subject_token_type"

    # The JWT authorization grant, as defined in RFC 7523. Required when
    # "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer".
    member assertion : ::String, "assertion"

    # The OAuth 2.0 client identifier. If provided with
    # "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer", must match
    # the assertion's "client_id" claim.
    member client_id : ::String, "client_id"

    # The OAuth resource for which the access token is requested:
    #
    # - "grant_type=urn:ietf:params:oauth:grant-type:token-exchange":
    #   Required. Must be a service principal. Example:
    #   "glue.amazonaws.com".
    # - "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer": Required
    #   when the assertion has no "resource" claim, otherwise must match it.
    #   Must be a URI. Example: "https://aws-mcp.us-east-1.api.aws/mcp".
    member resource : ::String, "resource"

    # The IAM managed policy Amazon Resource Names (ARNs) to apply as
    # session policies that further scope down the permissions of the issued
    # access token, provided as a space-delimited list. Example:
    # "arn:aws:iam::444455556666:policy/MyPolicy".
    #
    # If provided with
    # "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer", must match
    # the assertion's "scope" claim.
    member scope : ::String, "scope"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " grant_type="
      @grant_type.inspect(io)
      io << ", subject_token="
      io << "[REDACTED]"
      io << ", subject_token_type="
      @subject_token_type.inspect(io)
      io << ", assertion="
      io << "[REDACTED]"
      io << ", client_id="
      @client_id.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ">"
    end
  end

  # Output structure for CreateOAuth2TokenWithTokenExchange operation.
  #
  # Contains the access token, token type, and expiration as defined in RFC
  # 6749 §5.1, plus fields specific to the grant type.
  class CreateOAuth2TokenWithTokenExchangeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access token containing principal identity, resource scope, and
    # session metadata.
    member access_token : ::String, "access_token", required: true

    # **Required.**
    # The token type. Currently only supports "Bearer" as defined in RFC
    # 6749.
    member token_type : ::String, "token_type", required: true

    # **Required.**
    # The token lifetime in seconds. Value is the minimum of the provided
    # token's validity and 1 hour (3600 seconds).
    member expires_in : ::Int32, "expires_in", required: true

    # The token type of the issued token. Returned when
    # "grant_type=urn:ietf:params:oauth:grant-type:token-exchange". Value is
    # "urn:ietf:params:oauth:token-type:access_token" as defined in RFC 8693
    # §2.2.1.
    member issued_token_type : ::String, "issued_token_type"

    # The resource the access token is scoped to. Returned when
    # "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer".
    member resource : ::String, "resource"

    # The IAM managed policy ARNs applied as session policies, as a
    # space-delimited list. Returned when
    # "grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer" and the
    # assertion has a scope.
    member scope : ::String, "scope"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_token="
      io << "[REDACTED]"
      io << ", token_type="
      @token_type.inspect(io)
      io << ", expires_in="
      @expires_in.inspect(io)
      io << ", issued_token_type="
      @issued_token_type.inspect(io)
      io << ", resource="
      @resource.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ">"
    end
  end

  # Input for DeleteConsoleAuthorizationConfiguration operation
  class DeleteConsoleAuthorizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Target account identifier
    member target_id : ::String, "targetId"

    define_shape_methods
  end

  # Output for DeleteConsoleAuthorizationConfiguration operation
  class DeleteConsoleAuthorizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Target account identifier
    member target_id : ::String, "targetId", required: true

    # **Required.**
    # Authorization scope
    member scope : ::String, "scope", required: true

    # **Required.**
    # Whether console authorization is enabled
    member console_authorization_enabled : ::Bool, "consoleAuthorizationEnabled", required: true

    define_shape_methods
  end

  # Input for DeleteResourcePermissionStatement operation
  class DeleteResourcePermissionStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of the permission statement to delete
    member statement_id : ::String, "statementId", required: true

    # Idempotency token for the request
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for DeleteResourcePermissionStatement operation
  class DeleteResourcePermissionStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for GetConsoleAuthorizationConfiguration operation
  class GetConsoleAuthorizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Target account identifier
    member target_id : ::String, "targetId"

    define_shape_methods
  end

  # Output for GetConsoleAuthorizationConfiguration operation
  class GetConsoleAuthorizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Target account identifier
    member target_id : ::String, "targetId", required: true

    # **Required.**
    # Authorization scope
    member scope : ::String, "scope", required: true

    # **Required.**
    # Whether console authorization is enabled
    member console_authorization_enabled : ::Bool, "consoleAuthorizationEnabled", required: true

    define_shape_methods
  end

  # Input for GetResourcePolicy operation
  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Output for GetResourcePolicy operation
  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account's SignIn resource-based policy
    member signin_resource_based_policy : AWS::Signin::SigninResourceBasedPolicy, "signinResourceBasedPolicy", required: true

    define_shape_methods
  end

  # Input for GetSession operation
  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the session to retrieve
    member session_arn : ::String, "sessionArn", required: true

    # The identity that owns the session. Omit to use the caller. Specify
    # arn:aws:iam::{account-id}:* to retrieve any session in the account.
    member principal_arn : ::String, "principalArn"

    define_shape_methods
  end

  # Output for GetSession operation
  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session ARN
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The IAM identity that owns the session
    member principal_arn : ::String, "principalArn", required: true

    # **Required.**
    # The time the session was created, in Unix epoch seconds
    member issued_at : ::Int64, "issuedAt", required: true

    # **Required.**
    # The time the session expires, in Unix epoch seconds
    member expires_at : ::Int64, "expiresAt", required: true

    # The IAM role for the session, when the owner is a role
    member role : ::String, "role"

    # The session status
    member status : (AWS::Signin::SessionStatus | ::String), "status", converter: AWS::Signin::Converters::SessionStatus

    # The OAuth client that created the session
    member client_id : ::String, "clientId"

    # The type of OAuth client that created the session
    member client_type : (AWS::Signin::ClientType | ::String), "clientType", converter: AWS::Signin::Converters::ClientType

    # The resource that the session's tokens are bound to
    member resource : ::String, "resource"

    # The time the session was last refreshed, in Unix epoch seconds
    member last_used_at : ::Int64, "lastUsedAt"

    # The AWS Region where the session was created
    member issued_in_region : ::String, "issuedInRegion"

    # The ARN of the session this session originated from
    member origin_session_arn : ::String, "originSessionArn"

    # The user agent captured when the session was created or last refreshed
    member user_agent : ::String, "userAgent"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Will be server_error.
    member error : (AWS::Signin::OAuth2ErrorCode | ::String), "error", converter: AWS::Signin::Converters::OAuth2ErrorCode

    # **Required.**
    # The server error detail.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because of an internal server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Input structure for IntrospectOAuth2TokenWithIAM operation
  #
  # RFC 7662 §2.1 introspection request. Contains the token to inspect and
  # an optional hint about the token's type.
  class IntrospectOAuth2TokenWithIAMRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The access token or refresh token issued by AWS Sign-In.
    member token : ::String, "token", required: true

    # An optional hint about the type of the token submitted for
    # introspection, as defined in RFC 7662 §2.1. The server checks both
    # token types regardless of the hint. Allowed values: "access_token",
    # "refresh_token".
    member token_type_hint : ::String, "token_type_hint"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token="
      io << "[REDACTED]"
      io << ", token_type_hint="
      @token_type_hint.inspect(io)
      io << ">"
    end
  end

  # Output structure for IntrospectOAuth2TokenWithIAM operation
  #
  # RFC 7662 §2.2 introspection response. Only `active` is required; all
  # other claims are omitted when the token is inactive.
  class IntrospectOAuth2TokenWithIAMResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether the token is currently active. Returns "true" only
    # when the token is valid, has not expired, has not been revoked, and
    # belongs to the caller's account.
    member active : ::Bool, "active", required: true

    # Client identifier for the OAuth 2.0 client that requested the token.
    member client_id : ::String, "client_id"

    # User identifier matching the "UserId" field from
    # "sts:GetCallerIdentity" for the token's subject principal.
    member user_id : ::String, "user_id"

    # Indicates which kind of token was introspected. One of "access_token"
    # or "refresh_token".
    member token_type : ::String, "token_type"

    # Token expiration time as a NumericDate (Unix epoch seconds).
    member exp : ::Int64, "exp"

    # Token issuance time as a NumericDate (Unix epoch seconds).
    member iat : ::Int64, "iat"

    # Token "not before" time as a NumericDate (Unix epoch seconds).
    member nbf : ::Int64, "nbf"

    # The IAM principal Amazon Resource Name (ARN). For assumed-role
    # sessions, this is the session ARN.
    member sub : ::String, "sub"

    # The OAuth resource the token is scoped to. Omitted for refresh tokens.
    # Example: "aws-mcp.amazonaws.com".
    member aud : ::String, "aud"

    # Issuer of the token. Always "signin.amazonaws.com" for AWS Sign-In.
    member iss : ::String, "iss"

    # Unique identifier for the token.
    member jti : ::String, "jti"

    # 12-digit AWS account ID of the token's subject principal.
    member account_id : ::String, "account_id"

    # AWS Sign-In session ARN bound to the token, of the form
    # arn:aws:signin:{region}:{account}:session/{uuid}.
    member signin_session : ::String, "signin_session"

    # The OAuth resource the token is scoped to. Only present for refresh
    # token introspection.
    member resource : ::String, "resource"

    define_shape_methods
  end

  struct InvalidGrantExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Will be invalid_grant.
    member error : (AWS::Signin::OAuth2ErrorCode | ::String), "error", converter: AWS::Signin::Converters::OAuth2ErrorCode

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because the provided grant is invalid or expired.
  class InvalidGrantException < ServiceError
    json_error InvalidGrantExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidScopeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Will be invalid_scope.
    member error : (AWS::Signin::OAuth2ErrorCode | ::String), "error", converter: AWS::Signin::Converters::OAuth2ErrorCode

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because the requested scope is invalid or exceeds the
  # scope that can be granted.
  class InvalidScopeException < ServiceError
    json_error InvalidScopeExceptionPayload, message: message, message_key: "message"
  end

  # Input for ListResourcePermissionStatements operation
  class ListResourcePermissionStatementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of results to return
    member max_results : ::Int32, "maxResults"

    # Token for pagination
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Output for ListResourcePermissionStatements operation
  class ListResourcePermissionStatementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of permission statement summaries
    member permission_statements : ::Array(AWS::Signin::PermissionStatementSummary), "permissionStatements", required: true

    # Token for next page of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListSessions operation
  class ListSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identity whose sessions to list. Omit to list the caller's own
    # sessions. Specify arn:aws:iam::{account-id}:* to list all sessions in
    # the account.
    member principal_arn : ::String, "principalArn"

    # Maximum number of results to return
    member max_results : ::Int32, "maxResults"

    # Token for pagination
    member next_token : ::String, "nextToken"

    # Returns only sessions with this status
    member status : (AWS::Signin::SessionStatus | ::String), "status", converter: AWS::Signin::Converters::SessionStatus

    # Returns only sessions created by this OAuth client
    member client_id : ::String, "clientId"

    # Returns only sessions created at or after this time, in Unix epoch
    # seconds
    member issued_after : ::Int64, "issuedAfter"

    # Returns only sessions created before this time, in Unix epoch seconds
    member issued_before : ::Int64, "issuedBefore"

    define_shape_methods
  end

  # Output for ListSessions operation
  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of session summaries
    member items : ::Array(AWS::Signin::Session), "items", required: true

    # Token for next page of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # OAuth 2.0 error codes returned by the server
  #
  # Standard OAuth 2.0 error codes used in error responses to indicate the
  # specific type of error that occurred during token operations.
  ::AWS::Core.define_aws_enum(::AWS::Signin::OAuth2ErrorCode, OAuth2ErrorCode,
    {TokenExpired, "TOKEN_EXPIRED", "Token has expired."},
    {UserCredentialsChanged, "USER_CREDENTIALS_CHANGED", "User credentials have been changed."},
    {InsufficientPermissions, "INSUFFICIENT_PERMISSIONS", "Insufficient permissions to perform this operation."},
    {AuthcodeExpired, "AUTHCODE_EXPIRED", "Authorization code has expired."},
    {ServerError, "server_error", "Internal server error occurred."},
    {InvalidRequest, "INVALID_REQUEST", "The request is missing a required parameter, includes an invalid parameter\nvalue, or is otherwise malformed."},
    {ResourceNotFound, "RESOURCE_NOT_FOUND", "Requested resource was not found."},
    {Conflict, "CONFLICT", "Request conflicts with the current state of the resource."},
    {ServiceQuotaExceeded, "SERVICE_QUOTA_EXCEEDED", "Request would cause a service quota to be exceeded."},
    {OauthUnsupportedGrantType, "unsupported_grant_type", ""},
    {OauthInvalidRequest, "invalid_request", ""},
    {OauthInvalidGrant, "invalid_grant", ""},
    {OauthInvalidScope, "invalid_scope", ""},
    {OauthInvalidTarget, "invalid_target", ""},
    {OauthInvalidClient, "invalid_client", ""},
    {OauthRateExceeded, "rate_exceeded", ""},
    {OauthServiceUnavailable, "service_unavailable", ""},
  )

  # Summary of a permission statement
  class PermissionStatementSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the permission statement
    member sid : ::String, "sid", required: true

    # Condition block for the permission statement
    member condition : ::Hash(::String, ::Hash(::String, ::Array(::String))), "condition"

    define_shape_methods
  end

  # Individual policy statement within a resource-based policy
  class PolicyStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Effect of the policy statement (Allow/Deny)
    member effect : ::String, "Effect"

    # Principal the statement applies to
    member principal : ::Hash(::String, ::String), "Principal"

    # Actions the statement controls
    member action : ::Array(::String), "Action"

    # Resource the statement applies to
    member resource : ::String, "Resource"

    # Condition block for the statement
    member condition : ::Hash(::String, ::Hash(::String, ::Array(::String))), "Condition"

    define_shape_methods
  end

  # Input for PutConsoleAuthorizationConfiguration operation
  class PutConsoleAuthorizationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Target account identifier
    member target_id : ::String, "targetId"

    define_shape_methods
  end

  # Output for PutConsoleAuthorizationConfiguration operation
  class PutConsoleAuthorizationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Target account identifier
    member target_id : ::String, "targetId", required: true

    # **Required.**
    # Authorization scope
    member scope : ::String, "scope", required: true

    # **Required.**
    # Whether console authorization is enabled
    member console_authorization_enabled : ::Bool, "consoleAuthorizationEnabled", required: true

    define_shape_methods
  end

  # Input for PutResourcePermissionStatement operation
  class PutResourcePermissionStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # VPC identifier to restrict console access
    member source_vpc : ::String, "sourceVpc"

    # SignIn VPC endpoint identifier
    member signin_source_vpce : ::String, "signinSourceVpce"

    # Console VPC endpoint identifier
    member console_source_vpce : ::String, "consoleSourceVpce"

    # Source IP address within VPC
    member vpc_source_ip : ::String, "vpcSourceIp"

    # Source IP address
    member source_ip : ::String, "sourceIp"

    # AWS region where the VPC and VPC endpoint reside Required when
    # sourceVpc or signinSourceVpce/consoleSourceVpce is provided
    member requested_region : ::String, "requestedRegion"

    # Principal to exclude from the permission statement
    member excluded_principal : ::String, "excludedPrincipal"

    # Idempotency token for the request
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for PutResourcePermissionStatement operation
  class PutResourcePermissionStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the created permission statement
    member statement_id : ::String, "statementId", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # OAuth 2.0 error code indicating resource not found Will be
    # RESOURCE_NOT_FOUND
    member error : (AWS::Signin::OAuth2ErrorCode | ::String), "error", converter: AWS::Signin::Converters::OAuth2ErrorCode

    # **Required.**
    # Detailed message explaining which resource was not found Provides
    # specific information about the missing resource
    member message : ::String, "message"

    define_shape_methods
  end

  # Error thrown when requested resource is not found
  #
  # HTTP Status Code: 404 Not Found
  #
  # Used when the specified resource does not exist
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Input structure for RevokeOAuth2TokenWithIAM operation
  #
  # RFC 7009 §2.1 revocation request. Contains the refresh_token to revoke.
  class RevokeOAuth2TokenWithIAMRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The refresh token to revoke. Must be a refresh token issued by AWS
    # Sign-In. Access tokens are not accepted for revocation.
    member token : ::String, "token", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Output structure for RevokeOAuth2TokenWithIAM operation
  #
  # RFC 7009 §2.2 revocation response. The endpoint returns 200 OK with an
  # empty body on success; there are no response fields.
  class RevokeOAuth2TokenWithIAMResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A session that was revoked
  class RevokedSession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The revoked session ARN
    member session_arn : ::String, "sessionArn", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # OAuth 2.0 error code indicating service quota exceeded Will be
    # SERVICE_QUOTA_EXCEEDED
    member error : (AWS::Signin::OAuth2ErrorCode | ::String), "error", converter: AWS::Signin::Converters::OAuth2ErrorCode

    # **Required.**
    # Detailed message explaining which quota was exceeded Provides specific
    # information about the limit and current usage
    member message : ::String, "message"

    define_shape_methods
  end

  # Error thrown when service quota is exceeded
  #
  # HTTP Status Code: 402 Payment Required (used as quota exceeded
  # indicator)
  #
  # Used when the request would cause a service quota to be exceeded
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Will be service_unavailable.
    member error : (AWS::Signin::OAuth2ErrorCode | ::String), "error", converter: AWS::Signin::Converters::OAuth2ErrorCode

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because a dependency is temporarily unavailable. You
  # can retry the request.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # Summary of a sign-in session
  class Session
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The session ARN
    member session_arn : ::String, "sessionArn", required: true

    # **Required.**
    # The IAM identity that owns the session
    member principal_arn : ::String, "principalArn", required: true

    # **Required.**
    # The time the session was created, in Unix epoch seconds
    member issued_at : ::Int64, "issuedAt", required: true

    # **Required.**
    # The time the session expires, in Unix epoch seconds
    member expires_at : ::Int64, "expiresAt", required: true

    # The IAM role for the session, when the owner is a role
    member role : ::String, "role"

    # The session status
    member status : (AWS::Signin::SessionStatus | ::String), "status", converter: AWS::Signin::Converters::SessionStatus

    # The OAuth client that created the session
    member client_id : ::String, "clientId"

    # The type of OAuth client that created the session
    member client_type : (AWS::Signin::ClientType | ::String), "clientType", converter: AWS::Signin::Converters::ClientType

    # The resource that the session's tokens are bound to
    member resource : ::String, "resource"

    define_shape_methods
  end

  # Status of a sign-in session
  ::AWS::Core.define_aws_enum(::AWS::Signin::SessionStatus, SessionStatus,
    {Active, "ACTIVE", "The session is active"},
    {Revoked, "REVOKED", "The session has been revoked"},
  )

  # SignIn resource-based policy document
  class SigninResourceBasedPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Policy version
    member version : ::String, "Version"

    # Policy statements
    member statement : ::Array(AWS::Signin::PolicyStatement), "Statement"

    define_shape_methods
  end

  struct TooManyRequestsErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Will be rate_exceeded.
    member error : (AWS::Signin::OAuth2ErrorCode | ::String), "error", converter: AWS::Signin::Converters::OAuth2ErrorCode

    # **Required.**
    # Details about the rate limit.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because you exceeded the request rate limit for this
  # operation.
  class TooManyRequestsError < ServiceError
    json_error TooManyRequestsErrorPayload, message: message, message_key: "message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The specific code depends on which validation failed.
    member error : (AWS::Signin::OAuth2ErrorCode | ::String), "error", converter: AWS::Signin::Converters::OAuth2ErrorCode

    # **Required.**
    # The validation constraint that failed.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request failed because it contains a malformed, missing, or invalid
  # parameter.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
