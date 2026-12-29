require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CredentialBrokerControl
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    member reason : (AWS::CredentialBrokerControl::AccessDeniedReason | ::String), "reason", converter: AWS::CredentialBrokerControl::Converters::AccessDeniedReason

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
  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::AccessDeniedReason, AccessDeniedReason,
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

  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::ActorTokenContent, ActorTokenContent,
    {None, "NONE", ""},
    {M2M, "M2M", ""},
  )

  # API key credential provider input configuration. On create,
  # apiKeySecretInput is required (enforced by the service); on update it is
  # optional and omitting it leaves the stored secret unchanged.
  class ApiKeyCredentialProviderConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # API key material: a raw managed key or an external secret reference.
    member api_key_secret_input : AWS::CredentialBrokerControl::ApiKeySecretInput::Type, "apiKeySecretInput", converter: AWS::CredentialBrokerControl::ApiKeySecretInput

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key_secret_input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Redacted API key configuration.
  class ApiKeyCredentialProviderConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Secret pointer and source; never the API key value.
    member api_key_secret_output : AWS::CredentialBrokerControl::ApiKeySecretOutput, "apiKeySecretOutput"

    define_shape_methods
  end

  # How the provider's API key is supplied. Set exactly one member: give the
  # key value and let the service store it in a secret it owns, or point at an
  # AWS Secrets Manager secret you already own. Either way, reads return only
  # the ARN of the secret, never the key.
  module ApiKeySecretInput
    module Readers
      define_variant_readers(
        {as_api_key, Variants::ApiKey, ::String},
        {as_api_key_secret_reference, Variants::ApiKeySecretReference, AWS::CredentialBrokerControl::SecretReference},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The API key value. The service stores it in an AWS Secrets Manager
      # secret that the service owns. Write-only: reads return only the ARN of
      # the secret holding it.
      class ApiKey
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_api_key, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An AWS Secrets Manager secret you own that holds the API key. The
      # service reads the key from your secret rather than storing a copy of
      # its own.
      class ApiKeySecretReference
        getter value : AWS::CredentialBrokerControl::SecretReference

        def initialize(@value : AWS::CredentialBrokerControl::SecretReference)
        end

        include Readers
        override_variant_reader(as_api_key_secret_reference, AWS::CredentialBrokerControl::SecretReference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::SecretReference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ApiKey | Variants::ApiKeySecretReference | Unknown

    define_variant_factories(
      {api_key, ApiKey, ::String},
      {api_key_secret_reference, ApiKeySecretReference, AWS::CredentialBrokerControl::SecretReference},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "apiKey"                then Variants::ApiKey.new(pull)
                 when "apiKeySecretReference" then Variants::ApiKeySecretReference.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ApiKeySecretInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ApiKeySecretInput",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::ApiKey                then "apiKey"
              in Variants::ApiKeySecretReference then "apiKeySecretReference"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::ApiKeySecretInput::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::ApiKeySecretInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::ApiKeySecretInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::ApiKeySecretInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::ApiKeySecretInput.to_json(__v, json) } }
        end
      end
    end
  end

  # Where the provider's API key is stored. Reports the ARN of the AWS
  # Secrets Manager secret holding it and whether that secret is
  # service-owned or yours, never the key itself.
  class ApiKeySecretOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Secrets Manager secret
    # holding the API key. Returned instead of the key itself, so reads
    # never expose the value.
    member api_key_secret_arn : ::String, "apiKeySecretArn", required: true

    # **Required.**
    # Whether the secret holding the API key is one the service created and
    # owns (MANAGED), or one you own in AWS Secrets Manager that the service
    # reads (EXTERNAL).
    member api_key_secret_source : (AWS::CredentialBrokerControl::SecretSource | ::String), "apiKeySecretSource", converter: AWS::CredentialBrokerControl::Converters::SecretSource, required: true

    # The key read from the secret's JSON payload to obtain the API key.
    # Present only when the secret is one you own and holds a JSON object.
    member api_key_secret_json_key : ::String, "apiKeySecretJsonKey"

    define_shape_methods
  end

  # Settings for a provider that obtains credentials from Atlassian.
  # Atlassian's OAuth endpoints are known to the service, so only client
  # credentials are required.
  class AtlassianOAuthConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput, "clientAuthenticationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_authentication_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An Atlassian provider's stored configuration.
  class AtlassianOAuthConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput, "clientAuthenticationConfiguration"

    define_shape_methods
  end

  # An authorization server's OAuth endpoints, stated explicitly rather than
  # discovered. Use this when the authorization server publishes no
  # discovery document, or when you want to pin the endpoints instead of
  # resolving them.
  class AuthorizationServerMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier the authorization server uses for itself, as it appears in
    # the tokens it issues.
    member issuer : ::String, "issuer", required: true

    # **Required.**
    # An HTTPS URL identifying or exposed by an authorization server, its
    # issuer identifier, its authorization endpoint, or its token endpoint.
    member token_endpoint : ::String, "tokenEndpoint", required: true

    # Where the end user is sent to grant consent. Required in practice for
    # a provider using AUTHORIZATION_CODE, which has no other source for it;
    # a provider that resolves its endpoints from discoveryUrl instead takes
    # it from the discovery document. Optional so the grants that never
    # redirect a browser need not supply one.
    member authorization_endpoint : ::String, "authorizationEndpoint"

    define_shape_methods
  end

  # The OAuth client credentials a provider uses to authenticate to its
  # authorization server. Supply this when creating a provider; on update,
  # omit it to leave the existing client unchanged. Any client secret given
  # here is write-only and is never returned on reads.
  class ClientAuthenticationConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # OAuth client identifier registered with the authorization server.
    member client_id : ::String, "clientId", required: true

    # How the client authenticates to its authorization server. Optional:
    # when omitted, the service defaults to CLIENT_SECRET_BASIC.
    # CLIENT_SECRET_BASIC and CLIENT_SECRET_POST both require a
    # clientSecret; NONE is a public client that sends no secret.
    member client_authentication_method : (AWS::CredentialBrokerControl::ClientAuthenticationMethod | ::String), "clientAuthenticationMethod", converter: AWS::CredentialBrokerControl::Converters::ClientAuthenticationMethod

    # The client secret, supplied either as a value for the service to store
    # or as a reference to a secret you own. Required when
    # clientAuthenticationMethod is CLIENT_SECRET_BASIC or
    # CLIENT_SECRET_POST, and must be omitted when it is NONE.
    member client_secret : AWS::CredentialBrokerControl::ClientSecretInput::Type, "clientSecret", converter: AWS::CredentialBrokerControl::ClientSecretInput

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_authentication_method="
      @client_authentication_method.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The client credentials this provider uses to authenticate to its
  # authorization server. The client secret is reported as an AWS Secrets
  # Manager ARN, never as a value.
  class ClientAuthenticationConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # How a credential provider authenticates itself to its authorization
    # server on token requests. The authorization server decides which
    # methods it accepts, so choose the one it is configured for.
    member client_authentication_method : (AWS::CredentialBrokerControl::ClientAuthenticationMethod | ::String), "clientAuthenticationMethod", converter: AWS::CredentialBrokerControl::Converters::ClientAuthenticationMethod

    # OAuth client identifier registered with the authorization server.
    member client_id : ::String, "clientId"

    # The Amazon Resource Name (ARN) of the AWS Secrets Manager secret
    # holding the client secret. Present when clientAuthenticationMethod is
    # CLIENT_SECRET_BASIC or CLIENT_SECRET_POST; absent for a public client
    # authenticating with NONE.
    member client_secret_arn : ::String, "clientSecretArn"

    # Key to read from the secret's JSON payload. The secret value must be a
    # JSON object, and this key must be present in it; the value stored
    # under the key is used as the credential.
    member client_secret_json_key : ::String, "clientSecretJsonKey"

    # Whether the client secret is held in a secret the service owns or in
    # one you own.
    member client_secret_source : (AWS::CredentialBrokerControl::ClientSecretSource | ::String), "clientSecretSource", converter: AWS::CredentialBrokerControl::Converters::ClientSecretSource

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::ClientAuthenticationMethod, ClientAuthenticationMethod,
    {ClientSecretBasic, "CLIENT_SECRET_BASIC", ""},
    {ClientSecretPost, "CLIENT_SECRET_POST", ""},
    {None, "NONE", ""},
  )

  # How the provider's OAuth client secret is supplied. Set exactly one
  # member: give the secret value and let the service store it, or point at a
  # Secrets Manager secret you already own. Either way, reads return only the
  # ARN of the secret, never the value.
  module ClientSecretInput
    module Readers
      define_variant_readers(
        {as_client_secret, Variants::ClientSecret, ::String},
        {as_client_secret_reference, Variants::ClientSecretReference, AWS::CredentialBrokerControl::SecretReference},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The client secret value. The service stores it in a Secrets Manager
      # secret that it owns.
      class ClientSecret
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_client_secret, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Secrets Manager secret you own that holds the client secret.
      class ClientSecretReference
        getter value : AWS::CredentialBrokerControl::SecretReference

        def initialize(@value : AWS::CredentialBrokerControl::SecretReference)
        end

        include Readers
        override_variant_reader(as_client_secret_reference, AWS::CredentialBrokerControl::SecretReference)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::SecretReference.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ClientSecret | Variants::ClientSecretReference | Unknown

    define_variant_factories(
      {client_secret, ClientSecret, ::String},
      {client_secret_reference, ClientSecretReference, AWS::CredentialBrokerControl::SecretReference},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "clientSecret"          then Variants::ClientSecret.new(pull)
                 when "clientSecretReference" then Variants::ClientSecretReference.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ClientSecretInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ClientSecretInput",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::ClientSecret          then "clientSecret"
              in Variants::ClientSecretReference then "clientSecretReference"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::ClientSecretInput::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::ClientSecretInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::ClientSecretInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::ClientSecretInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::ClientSecretInput.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::ClientSecretSource, ClientSecretSource,
    {Managed, "MANAGED", ""},
    {External, "EXTERNAL", ""},
  )

  # Settings for a provider that obtains credentials from an Amazon Cognito
  # user pool. The user pool determines the endpoints, so `userPoolId` is
  # required.
  class CognitoOAuthConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the Amazon Cognito user pool that issues the
    # credentials.
    member user_pool_id : ::String, "userPoolId", required: true

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput, "clientAuthenticationConfiguration"

    # Defaults to the call region when omitted.
    member cognito_region : ::String, "cognitoRegion"

    member on_behalf_of_token_exchange_configuration : AWS::CredentialBrokerControl::OnBehalfOfTokenExchangeConfigurationInput, "onBehalfOfTokenExchangeConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_id="
      @user_pool_id.inspect(io)
      io << ", client_authentication_configuration="
      io << "[REDACTED]"
      io << ", cognito_region="
      @cognito_region.inspect(io)
      io << ", on_behalf_of_token_exchange_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An Amazon Cognito provider's stored configuration.
  class CognitoOAuthConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput, "clientAuthenticationConfiguration"

    member on_behalf_of_token_exchange_configuration : AWS::CredentialBrokerControl::OnBehalfOfTokenExchangeConfigurationOutput, "onBehalfOfTokenExchangeConfiguration"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    member reason : (AWS::CredentialBrokerControl::ConflictExceptionReason | ::String), "reason", converter: AWS::CredentialBrokerControl::Converters::ConflictExceptionReason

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
  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::ConflictExceptionReason, ConflictExceptionReason,
    {ResourceAlreadyExists, "RESOURCE_ALREADY_EXISTS", "A resource with the requested name already exists in the same scope.\nChoose a different name."},
    {ConcurrentModification, "CONCURRENT_MODIFICATION", "Another request modified the resource at the same time. Read the resource\nagain and retry."},
    {ResourceStateConflict, "RESOURCE_STATE_CONFLICT", "The resource's current status does not permit this operation. Wait until\nit reaches a settled state and retry."},
    {KeyTransitionInProgress, "KEY_TRANSITION_IN_PROGRESS", "The resource's stored credentials are being re-encrypted under a different\nkey. The operation conflicts with that transition and can be retried once\nit completes."},
    {SessionStateConflict, "SESSION_STATE_CONFLICT", "The user consent session is already bound, has expired, or is not waiting\nto be bound, so it cannot be bound again. Start a new consent session."},
  )

  class CreateCredentialProviderPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the credential provider pool. Must be unique among the
    # pools that currently exist in your account. You can change it later
    # with UpdateCredentialProviderPool.
    member name : ::String, "name", required: true

    # SDK auto-populates; enables safe retries.
    member client_token : ::String, "clientToken"

    # How cached tokens are encrypted at rest for the providers in this
    # pool. Omit to encrypt with a service-owned key. Each provider in the
    # pool uses this configuration unless it overrides it with a customer
    # managed key of its own.
    member encryption_configuration : AWS::CredentialBrokerControl::EncryptionConfiguration::Type, "encryptionConfiguration", converter: AWS::CredentialBrokerControl::EncryptionConfiguration

    # Links a credential provider pool to an IAM Identity Center instance,
    # so that providers in the pool can issue credentials for the identity
    # in the caller's Identity Center session. A pool can be associated with
    # at most one instance. Associating an instance creates an Identity
    # Center application that the pool owns; every provider in the pool
    # reports that same application.
    member identity_center_configuration : AWS::CredentialBrokerControl::IdentityCenterConfiguration, "identityCenterConfiguration"

    # Tags attached to a resource, as key-value pairs. Keys are unique
    # within a resource and are case-sensitive. Use tags to categorize
    # resources and to control access with tag-based IAM policies.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCredentialProviderPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of a credential provider pool. Service-generated
    # and stable for the life of the pool. Use it in IAM policies and
    # anywhere an operation accepts a pool identifier.
    member credential_provider_pool_arn : ::String, "credentialProviderPoolArn", required: true

    # **Required.**
    # Service-generated identifier of a credential provider pool. Opaque and
    # stable for the life of the pool.
    member credential_provider_pool_id : ::String, "credentialProviderPoolId", required: true

    # **Required.**
    # The name of a credential provider pool. Must be unique among the pools
    # that currently exist in your account, and can be changed after
    # creation with UpdateCredentialProviderPool. A deleted pool's name
    # becomes available for reuse.
    member name : ::String, "name", required: true

    # **Required.**
    # Lifecycle status of a resource. Create, update, and delete are
    # asynchronous: the operation returns immediately with a transitional
    # status, and the resource reaches `READY` or `FAILED` on its own. Poll
    # with the matching `Get` operation to observe the transition. New
    # values may be added over time, so treat an unrecognized value as
    # "still settling" rather than an error.
    member status : (AWS::CredentialBrokerControl::Status | ::String), "status", converter: AWS::CredentialBrokerControl::Converters::Status, required: true

    # How cached tokens are encrypted at rest for the providers in this
    # pool. Omit to encrypt with a service-owned key. Each provider in the
    # pool uses this configuration unless it overrides it with a customer
    # managed key of its own.
    member encryption_configuration : AWS::CredentialBrokerControl::EncryptionConfiguration::Type, "encryptionConfiguration", converter: AWS::CredentialBrokerControl::EncryptionConfiguration

    # Links a credential provider pool to an IAM Identity Center instance,
    # so that providers in the pool can issue credentials for the identity
    # in the caller's Identity Center session. A pool can be associated with
    # at most one instance. Associating an instance creates an Identity
    # Center application that the pool owns; every provider in the pool
    # reports that same application.
    member identity_center_configuration : AWS::CredentialBrokerControl::IdentityCenterConfiguration, "identityCenterConfiguration"

    # Amazon Resource Name of the IAM Identity Center application created
    # for a pool. Service-generated and read-only. It is created when an
    # Identity Center instance is associated with the pool and deleted when
    # the association is removed. Because the application belongs to the
    # pool, every credential provider in that pool reports the same value.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn"

    # When the pool was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the pool was last modified. Equal to `createdAt` until the first
    # successful update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateCredentialProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies a credential provider pool. Accepts either the pool's ARN
    # or its service-generated ID; both refer to the same pool.
    member credential_provider_pool_identifier : ::String, "credentialProviderPoolIdentifier", required: true

    # **Required.**
    # The name for the credential provider. Must be unique among the
    # providers that currently exist in the same pool. You can change it
    # later with UpdateCredentialProvider.
    member name : ::String, "name", required: true

    # SDK-populated idempotency token for safe retries.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Type-specific input configuration. Exactly one member must be set.
    member provider_configuration_input : AWS::CredentialBrokerControl::CredentialProviderConfigurationInput::Type, "providerConfigurationInput", converter: AWS::CredentialBrokerControl::CredentialProviderConfigurationInput, required: true

    # Tags attached to a resource, as key-value pairs. Keys are unique
    # within a resource and are case-sensitive. Use tags to categorize
    # resources and to control access with tag-based IAM policies.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credential_provider_pool_identifier="
      @credential_provider_pool_identifier.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", provider_configuration_input="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateCredentialProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of a credential provider. Service-generated and
    # stable for the life of the provider. The ARN embeds the parent pool,
    # so it identifies the provider on its own without a separate pool
    # identifier. Use it in IAM policies and anywhere an operation accepts a
    # credential provider identifier.
    member credential_provider_arn : ::String, "credentialProviderArn", required: true

    # **Required.**
    # Service-generated identifier of a credential provider. Opaque and
    # stable for the life of the provider, and unique within its parent
    # pool. Accepted anywhere an operation takes a provider identifier, in
    # place of the provider's ARN.
    member credential_provider_id : ::String, "credentialProviderId", required: true

    # **Required.**
    # Service-generated identifier of a credential provider pool. Opaque and
    # stable for the life of the pool. Accepted anywhere an operation takes
    # a pool identifier, in place of the pool's ARN.
    member credential_provider_pool_id : ::String, "credentialProviderPoolId", required: true

    # **Required.**
    # The name of a credential provider. Must be unique among the providers
    # that currently exist in the same pool, and can be changed after
    # creation with UpdateCredentialProvider. A deleted provider's name
    # becomes available for reuse.
    member name : ::String, "name", required: true

    # **Required.**
    # The kind of credential a provider obtains and the configuration it
    # requires. Fixed when the provider is created and cannot be changed by
    # a later update. New values may be added over time.
    member provider_type : (AWS::CredentialBrokerControl::ProviderType | ::String), "providerType", converter: AWS::CredentialBrokerControl::Converters::ProviderType, required: true

    # **Required.**
    # Lifecycle status of a credential provider. Create, update, and delete
    # are asynchronous: the operation returns immediately with a
    # transitional status, and the provider reaches `READY` or `FAILED` on
    # its own. Poll `GetCredentialProvider` to observe the transition. New
    # values may be added over time, so treat an unrecognized value as
    # "still settling" rather than an error.
    member status : (AWS::CredentialBrokerControl::ProviderStatus | ::String), "status", converter: AWS::CredentialBrokerControl::Converters::ProviderStatus, required: true

    # Type-specific resolved configuration with redacted secrets.
    member provider_configuration : AWS::CredentialBrokerControl::CredentialProviderConfigurationOutput::Type, "providerConfiguration", converter: AWS::CredentialBrokerControl::CredentialProviderConfigurationOutput

    # Explains why a resource is in a non-terminal status (e.g., FAILED,
    # DELETING).
    member status_reason : ::String, "statusReason"

    # When the credential provider was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the credential provider was last modified. Equal to `createdAt`
    # until the first successful update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Tags attached to a resource, as key-value pairs. Keys are unique
    # within a resource and are case-sensitive. Use tags to categorize
    # resources and to control access with tag-based IAM policies.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Selects this provider's own stored end-user token as the exchange
  # subject. Takes no parameters.
  class CredentialBrokerSelfSubjectTokenSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Credential provider input configuration. Exactly one member is set based
  # on the provider type. The same shape is used for create and update: on
  # create the service requires the type-specific fields (enforced in the
  # business layer); on update every field is optional and an omitted field is
  # left unchanged (partial update).
  module CredentialProviderConfigurationInput
    module Readers
      define_variant_readers(
        {as_oauth_configuration, Variants::OauthConfiguration, AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationInput},
        {as_api_key_configuration, Variants::ApiKeyConfiguration, AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # OAuth / OIDC configuration.
      class OauthConfiguration
        getter value : AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationInput)
        end

        include Readers
        override_variant_reader(as_oauth_configuration, AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # API key configuration.
      class ApiKeyConfiguration
        getter value : AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationInput)
        end

        include Readers
        override_variant_reader(as_api_key_configuration, AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OauthConfiguration | Variants::ApiKeyConfiguration | Unknown

    define_variant_factories(
      {oauth_configuration, OauthConfiguration, AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationInput},
      {api_key_configuration, ApiKeyConfiguration, AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationInput},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "oauthConfiguration"  then Variants::OauthConfiguration.new(pull)
                 when "apiKeyConfiguration" then Variants::ApiKeyConfiguration.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CredentialProviderConfigurationInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CredentialProviderConfigurationInput",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::OauthConfiguration  then "oauthConfiguration"
              in Variants::ApiKeyConfiguration then "apiKeyConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::CredentialProviderConfigurationInput::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::CredentialProviderConfigurationInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::CredentialProviderConfigurationInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::CredentialProviderConfigurationInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::CredentialProviderConfigurationInput.to_json(__v, json) } }
        end
      end
    end
  end

  # Type-specific output configuration. The member that is set matches the
  # provider type.
  module CredentialProviderConfigurationOutput
    module Readers
      define_variant_readers(
        {as_oauth_configuration, Variants::OauthConfiguration, AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationOutput},
        {as_api_key_configuration, Variants::ApiKeyConfiguration, AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration of an OAuth credential provider.
      class OauthConfiguration
        getter value : AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_oauth_configuration, AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration of an API key credential provider, with the key reported
      # as a Secrets Manager ARN rather than a value.
      class ApiKeyConfiguration
        getter value : AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_api_key_configuration, AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OauthConfiguration | Variants::ApiKeyConfiguration | Unknown

    define_variant_factories(
      {oauth_configuration, OauthConfiguration, AWS::CredentialBrokerControl::OAuthCredentialProviderConfigurationOutput},
      {api_key_configuration, ApiKeyConfiguration, AWS::CredentialBrokerControl::ApiKeyCredentialProviderConfigurationOutput},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "oauthConfiguration"  then Variants::OauthConfiguration.new(pull)
                 when "apiKeyConfiguration" then Variants::ApiKeyConfiguration.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CredentialProviderConfigurationOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CredentialProviderConfigurationOutput",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::OauthConfiguration  then "oauthConfiguration"
              in Variants::ApiKeyConfiguration then "apiKeyConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::CredentialProviderConfigurationOutput::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::CredentialProviderConfigurationOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::CredentialProviderConfigurationOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::CredentialProviderConfigurationOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::CredentialProviderConfigurationOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary of a credential provider pool as returned by
  # ListCredentialProviderPools. Omits the pool's encryption and IAM
  # Identity Center configuration; call GetCredentialProviderPool for a
  # single pool's full detail.
  class CredentialProviderPoolSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of a credential provider pool. Service-generated
    # and stable for the life of the pool. Use it in IAM policies and
    # anywhere an operation accepts a pool identifier.
    member credential_provider_pool_arn : ::String, "credentialProviderPoolArn", required: true

    # **Required.**
    # Service-generated identifier of a credential provider pool. Opaque and
    # stable for the life of the pool. Accepted anywhere an operation takes
    # a pool identifier, in place of the pool's ARN.
    member credential_provider_pool_id : ::String, "credentialProviderPoolId", required: true

    # **Required.**
    # The name of a credential provider pool. Must be unique among the pools
    # that currently exist in your account, and can be changed after
    # creation with UpdateCredentialProviderPool. A deleted pool's name
    # becomes available for reuse.
    member name : ::String, "name", required: true

    # **Required.**
    # Lifecycle status of a resource. Create, update, and delete are
    # asynchronous: the operation returns immediately with a transitional
    # status, and the resource reaches `READY` or `FAILED` on its own. Poll
    # with the matching `Get` operation to observe the transition. New
    # values may be added over time, so treat an unrecognized value as
    # "still settling" rather than an error.
    member status : (AWS::CredentialBrokerControl::Status | ::String), "status", converter: AWS::CredentialBrokerControl::Converters::Status, required: true

    # When the pool was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the pool was last modified. Equal to `createdAt` until the first
    # successful update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Summary of a credential provider as returned by ListCredentialProviders.
  # Omits the provider's type-specific configuration; call
  # GetCredentialProvider for a single provider's full detail.
  class CredentialProviderSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of a credential provider. Service-generated and
    # stable for the life of the provider. The ARN embeds the parent pool,
    # so it identifies the provider on its own without a separate pool
    # identifier. Use it in IAM policies and anywhere an operation accepts a
    # credential provider identifier.
    member credential_provider_arn : ::String, "credentialProviderArn", required: true

    # **Required.**
    # Service-generated identifier of a credential provider. Opaque and
    # stable for the life of the provider, and unique within its parent
    # pool. Accepted anywhere an operation takes a provider identifier, in
    # place of the provider's ARN.
    member credential_provider_id : ::String, "credentialProviderId", required: true

    # **Required.**
    # Service-generated identifier of a credential provider pool. Opaque and
    # stable for the life of the pool. Accepted anywhere an operation takes
    # a pool identifier, in place of the pool's ARN.
    member credential_provider_pool_id : ::String, "credentialProviderPoolId", required: true

    # **Required.**
    # The name of a credential provider. Must be unique among the providers
    # that currently exist in the same pool, and can be changed after
    # creation with UpdateCredentialProvider. A deleted provider's name
    # becomes available for reuse.
    member name : ::String, "name", required: true

    # **Required.**
    # The kind of credential a provider obtains and the configuration it
    # requires. Fixed when the provider is created and cannot be changed by
    # a later update. New values may be added over time.
    member provider_type : (AWS::CredentialBrokerControl::ProviderType | ::String), "providerType", converter: AWS::CredentialBrokerControl::Converters::ProviderType, required: true

    # **Required.**
    # Lifecycle status of a credential provider. Create, update, and delete
    # are asynchronous: the operation returns immediately with a
    # transitional status, and the provider reaches `READY` or `FAILED` on
    # its own. Poll `GetCredentialProvider` to observe the transition. New
    # values may be added over time, so treat an unrecognized value as
    # "still settling" rather than an error.
    member status : (AWS::CredentialBrokerControl::ProviderStatus | ::String), "status", converter: AWS::CredentialBrokerControl::Converters::ProviderStatus, required: true

    # Explains why a resource is in a non-terminal status (e.g., FAILED,
    # DELETING).
    member status_reason : ::String, "statusReason"

    # When the credential provider was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the credential provider was last modified. Equal to `createdAt`
    # until the first successful update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Settings for a provider that obtains credentials from an OAuth
  # authorization server the service has no built-in knowledge of. Because
  # nothing can be inferred about the server, `oauthDiscovery` is required
  # so its endpoints are either discovered or stated.
  class CustomOAuthConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery, required: true

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput, "clientAuthenticationConfiguration"

    member on_behalf_of_token_exchange_configuration : AWS::CredentialBrokerControl::OnBehalfOfTokenExchangeConfigurationInput, "onBehalfOfTokenExchangeConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " oauth_discovery="
      @oauth_discovery.inspect(io)
      io << ", client_authentication_configuration="
      io << "[REDACTED]"
      io << ", on_behalf_of_token_exchange_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The stored configuration of a provider for any other OAuth authorization
  # server.
  class CustomOAuthConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput, "clientAuthenticationConfiguration"

    member on_behalf_of_token_exchange_configuration : AWS::CredentialBrokerControl::OnBehalfOfTokenExchangeConfigurationOutput, "onBehalfOfTokenExchangeConfiguration"

    define_shape_methods
  end

  # Encryption with a KMS key that you own and manage, rather than one owned
  # by the service.
  class CustomerManagedEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the customer-managed KMS key used to encrypt cached
    # tokens. Accepts a key ARN (`...:key/`), an alias ARN (`...:alias/`),
    # or a bare alias name (`alias/`). Any alias is dereferenced to its
    # underlying key ARN via `kms:DescribeKey` at create/update time, and
    # only the resolved key ARN is persisted and returned, a KMS alias is a
    # mutable pointer, so pinning the key ARN keeps the configuration
    # stable. A bare alias name resolves in the caller's own account and
    # Region; to reference a key in a different account (cross-account),
    # supply a full key ARN or alias ARN so the account is explicit.
    member kms_key_identifier : ::String, "kmsKeyIdentifier", required: true

    define_shape_methods
  end

  class DeleteCredentialProviderPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies a credential provider pool. Accepts either the pool's ARN
    # or its service-generated ID; both refer to the same pool.
    member credential_provider_pool_identifier : ::String, "credentialProviderPoolIdentifier", required: true

    define_shape_methods
  end

  class DeleteCredentialProviderPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of a credential provider pool. Service-generated
    # and stable for the life of the pool. Use it in IAM policies and
    # anywhere an operation accepts a pool identifier.
    member credential_provider_pool_arn : ::String, "credentialProviderPoolArn", required: true

    # **Required.**
    # Service-generated identifier of a credential provider pool. Opaque and
    # stable for the life of the pool. Accepted anywhere an operation takes
    # a pool identifier, in place of the pool's ARN.
    member credential_provider_pool_id : ::String, "credentialProviderPoolId", required: true

    # **Required.**
    # Delete is asynchronous; the pool transitions to DELETING.
    member status : (AWS::CredentialBrokerControl::Status | ::String), "status", converter: AWS::CredentialBrokerControl::Converters::Status, required: true

    define_shape_methods
  end

  class DeleteCredentialProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies a credential provider pool. Accepts either the pool's ARN
    # or its service-generated ID; both refer to the same pool.
    member credential_provider_pool_identifier : ::String, "credentialProviderPoolIdentifier", required: true

    # **Required.**
    # Identifies a credential provider. Accepts either the provider's ARN or
    # its service-generated ID; both refer to the same provider.
    member credential_provider_identifier : ::String, "credentialProviderIdentifier", required: true

    define_shape_methods
  end

  class DeleteCredentialProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of a credential provider. Service-generated and
    # stable for the life of the provider. The ARN embeds the parent pool,
    # so it identifies the provider on its own without a separate pool
    # identifier. Use it in IAM policies and anywhere an operation accepts a
    # credential provider identifier.
    member credential_provider_arn : ::String, "credentialProviderArn", required: true

    # **Required.**
    # Service-generated identifier of a credential provider. Opaque and
    # stable for the life of the provider, and unique within its parent
    # pool. Accepted anywhere an operation takes a provider identifier, in
    # place of the provider's ARN.
    member credential_provider_id : ::String, "credentialProviderId", required: true

    # **Required.**
    # Service-generated identifier of a credential provider pool. Opaque and
    # stable for the life of the pool. Accepted anywhere an operation takes
    # a pool identifier, in place of the pool's ARN.
    member credential_provider_pool_id : ::String, "credentialProviderPoolId", required: true

    # **Required.**
    # The kind of credential a provider obtains and the configuration it
    # requires. Fixed when the provider is created and cannot be changed by
    # a later update. New values may be added over time.
    member provider_type : (AWS::CredentialBrokerControl::ProviderType | ::String), "providerType", converter: AWS::CredentialBrokerControl::Converters::ProviderType, required: true

    # **Required.**
    # The provider transitions to DELETING while asynchronous cleanup
    # completes.
    member status : (AWS::CredentialBrokerControl::ProviderStatus | ::String), "status", converter: AWS::CredentialBrokerControl::Converters::ProviderStatus, required: true

    define_shape_methods
  end

  # How cached tokens are encrypted at rest. Set exactly one member: a
  # customer-managed configuration must name a KMS key, and a service-managed
  # configuration takes no parameters.
  module EncryptionConfiguration
    module Readers
      define_variant_readers(
        {as_customer_managed, Variants::CustomerManaged, AWS::CredentialBrokerControl::CustomerManagedEncryption},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Encrypt with a customer managed KMS key that you own.
      class CustomerManaged
        getter value : AWS::CredentialBrokerControl::CustomerManagedEncryption

        def initialize(@value : AWS::CredentialBrokerControl::CustomerManagedEncryption)
        end

        include Readers
        override_variant_reader(as_customer_managed, AWS::CredentialBrokerControl::CustomerManagedEncryption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::CustomerManagedEncryption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Encrypt with a service-owned, AWS-managed key. Carries no parameters.
      class ServiceManaged
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end
    end

    alias Type = Variants::CustomerManaged | Variants::ServiceManaged | Unknown

    define_variant_factories(
      {customer_managed, CustomerManaged, AWS::CredentialBrokerControl::CustomerManagedEncryption},
      {service_managed, ServiceManaged, ::Nil},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "customerManaged" then Variants::CustomerManaged.new(pull)
                 when "serviceManaged"  then Variants::ServiceManaged.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EncryptionConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EncryptionConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::CustomerManaged then "customerManaged"
              in Variants::ServiceManaged  then "serviceManaged"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::EncryptionConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::EncryptionConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::EncryptionConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::EncryptionConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::EncryptionConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::EncryptionSource, EncryptionSource,
    {Inherited, "INHERITED", ""},
    {ProviderOverride, "PROVIDER_OVERRIDE", ""},
  )

  class GetCredentialProviderPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies a credential provider pool. Accepts either the pool's ARN
    # or its service-generated ID; both refer to the same pool.
    member credential_provider_pool_identifier : ::String, "credentialProviderPoolIdentifier", required: true

    define_shape_methods
  end

  class GetCredentialProviderPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of a credential provider pool. Service-generated
    # and stable for the life of the pool. Use it in IAM policies and
    # anywhere an operation accepts a pool identifier.
    member credential_provider_pool_arn : ::String, "credentialProviderPoolArn", required: true

    # **Required.**
    # Service-generated identifier of a credential provider pool. Opaque and
    # stable for the life of the pool. Accepted anywhere an operation takes
    # a pool identifier, in place of the pool's ARN.
    member credential_provider_pool_id : ::String, "credentialProviderPoolId", required: true

    # **Required.**
    # The name of a credential provider pool. Must be unique among the pools
    # that currently exist in your account, and can be changed after
    # creation with UpdateCredentialProviderPool. A deleted pool's name
    # becomes available for reuse.
    member name : ::String, "name", required: true

    # **Required.**
    # Lifecycle status of a resource. Create, update, and delete are
    # asynchronous: the operation returns immediately with a transitional
    # status, and the resource reaches `READY` or `FAILED` on its own. Poll
    # with the matching `Get` operation to observe the transition. New
    # values may be added over time, so treat an unrecognized value as
    # "still settling" rather than an error.
    member status : (AWS::CredentialBrokerControl::Status | ::String), "status", converter: AWS::CredentialBrokerControl::Converters::Status, required: true

    # How cached tokens are encrypted at rest for the providers in this
    # pool. Omit to encrypt with a service-owned key. Each provider in the
    # pool uses this configuration unless it overrides it with a customer
    # managed key of its own.
    member encryption_configuration : AWS::CredentialBrokerControl::EncryptionConfiguration::Type, "encryptionConfiguration", converter: AWS::CredentialBrokerControl::EncryptionConfiguration

    # Links a credential provider pool to an IAM Identity Center instance,
    # so that providers in the pool can issue credentials for the identity
    # in the caller's Identity Center session. A pool can be associated with
    # at most one instance. Associating an instance creates an Identity
    # Center application that the pool owns; every provider in the pool
    # reports that same application.
    member identity_center_configuration : AWS::CredentialBrokerControl::IdentityCenterConfiguration, "identityCenterConfiguration"

    # Amazon Resource Name of the IAM Identity Center application created
    # for a pool. Service-generated and read-only. It is created when an
    # Identity Center instance is associated with the pool and deleted when
    # the association is removed. Because the application belongs to the
    # pool, every credential provider in that pool reports the same value.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn"

    # Present when status = FAILED.
    member status_reason : ::String, "statusReason"

    # When the pool was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the pool was last modified. Equal to `createdAt` until the first
    # successful update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetCredentialProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies a credential provider pool. Accepts either the pool's ARN
    # or its service-generated ID; both refer to the same pool.
    member credential_provider_pool_identifier : ::String, "credentialProviderPoolIdentifier", required: true

    # **Required.**
    # Identifies a credential provider. Accepts either the provider's ARN or
    # its service-generated ID; both refer to the same provider.
    member credential_provider_identifier : ::String, "credentialProviderIdentifier", required: true

    define_shape_methods
  end

  class GetCredentialProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of a credential provider. Service-generated and
    # stable for the life of the provider. The ARN embeds the parent pool,
    # so it identifies the provider on its own without a separate pool
    # identifier. Use it in IAM policies and anywhere an operation accepts a
    # credential provider identifier.
    member credential_provider_arn : ::String, "credentialProviderArn", required: true

    # **Required.**
    # Service-generated identifier of a credential provider. Opaque and
    # stable for the life of the provider, and unique within its parent
    # pool. Accepted anywhere an operation takes a provider identifier, in
    # place of the provider's ARN.
    member credential_provider_id : ::String, "credentialProviderId", required: true

    # **Required.**
    # Service-generated identifier of a credential provider pool. Opaque and
    # stable for the life of the pool. Accepted anywhere an operation takes
    # a pool identifier, in place of the pool's ARN.
    member credential_provider_pool_id : ::String, "credentialProviderPoolId", required: true

    # **Required.**
    # The name of a credential provider. Must be unique among the providers
    # that currently exist in the same pool, and can be changed after
    # creation with UpdateCredentialProvider. A deleted provider's name
    # becomes available for reuse.
    member name : ::String, "name", required: true

    # **Required.**
    # The kind of credential a provider obtains and the configuration it
    # requires. Fixed when the provider is created and cannot be changed by
    # a later update. New values may be added over time.
    member provider_type : (AWS::CredentialBrokerControl::ProviderType | ::String), "providerType", converter: AWS::CredentialBrokerControl::Converters::ProviderType, required: true

    # **Required.**
    # Lifecycle status of a credential provider. Create, update, and delete
    # are asynchronous: the operation returns immediately with a
    # transitional status, and the provider reaches `READY` or `FAILED` on
    # its own. Poll `GetCredentialProvider` to observe the transition. New
    # values may be added over time, so treat an unrecognized value as
    # "still settling" rather than an error.
    member status : (AWS::CredentialBrokerControl::ProviderStatus | ::String), "status", converter: AWS::CredentialBrokerControl::Converters::ProviderStatus, required: true

    # Type-specific configuration. The member that is set matches
    # providerType.
    member provider_configuration : AWS::CredentialBrokerControl::CredentialProviderConfigurationOutput::Type, "providerConfiguration", converter: AWS::CredentialBrokerControl::CredentialProviderConfigurationOutput

    # Explains why a resource is in a non-terminal status (e.g., FAILED,
    # DELETING).
    member status_reason : ::String, "statusReason"

    # When the credential provider was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the credential provider was last modified. Equal to `createdAt`
    # until the first successful update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Settings for a provider that obtains credentials from GitHub. GitHub's
  # OAuth endpoints are known to the service, so only client credentials are
  # required.
  class GithubOAuthConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput, "clientAuthenticationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_authentication_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A GitHub provider's stored configuration.
  class GithubOAuthConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput, "clientAuthenticationConfiguration"

    define_shape_methods
  end

  # Settings for a provider that obtains credentials from Google. Google's
  # OAuth endpoints are known to the service, so only client credentials are
  # required.
  class GoogleOAuthConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput, "clientAuthenticationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_authentication_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A Google provider's stored configuration.
  class GoogleOAuthConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput, "clientAuthenticationConfiguration"

    define_shape_methods
  end

  # An OAuth 2.0 grant type. A credential provider declares the grant types
  # it is allowed to use when it is created, and a token request names the
  # grant to use for that call. Requesting a grant the provider does not
  # allow is rejected.
  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::GrantType, GrantType,
    {ClientCredentials, "CLIENT_CREDENTIALS", "The client authenticates as itself and receives a token representing the\napplication rather than a user (RFC 6749 section 4.4). No user is\ninvolved."},
    {TokenExchange, "TOKEN_EXCHANGE", "An existing token is exchanged for a token scoped to a different audience,\npreserving the identity it represents (RFC 8693). Used to act on behalf of\na caller downstream."},
    {JwtAuthorizationGrant, "JWT_AUTHORIZATION_GRANT", "A signed JWT is presented as the authorization grant (RFC 7523), so no\nclient secret is sent on the token request."},
    {AuthorizationCode, "AUTHORIZATION_CODE", "The end user grants consent in a browser and the resulting authorization\ncode is redeemed for a token (RFC 6749 section 4.1). The token represents\nthat user."},
  )

  # Links a credential provider pool to an IAM Identity Center instance, so
  # that providers in the pool can issue credentials for the identity in the
  # caller's Identity Center session. A pool can be associated with at most
  # one instance. Associating an instance creates an Identity Center
  # application that the pool owns; every provider in the pool reports that
  # same application.
  class IdentityCenterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name of the IAM Identity Center instance to associate
    # with a pool. The instance must already exist and be in the same Region
    # as the pool.
    member idc_instance_arn : ::String, "idcInstanceArn", required: true

    define_shape_methods
  end

  # Union describing the Identity Center action to take during
  # UpdateCredentialProviderPool. Omit the field entirely to preserve the
  # existing binding (no-op).
  module IdentityCenterUpdate
    module Readers
      define_variant_readers(
        {as_associate, Variants::Associate, AWS::CredentialBrokerControl::IdentityCenterConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Associate Identity Center with the pool using the provided
      # configuration.
      class Associate
        getter value : AWS::CredentialBrokerControl::IdentityCenterConfiguration

        def initialize(@value : AWS::CredentialBrokerControl::IdentityCenterConfiguration)
        end

        include Readers
        override_variant_reader(as_associate, AWS::CredentialBrokerControl::IdentityCenterConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::IdentityCenterConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Disassociate Identity Center from the pool. The existing application
      # is deleted.
      class Disassociate
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end
    end

    alias Type = Variants::Associate | Variants::Disassociate | Unknown

    define_variant_factories(
      {associate, Associate, AWS::CredentialBrokerControl::IdentityCenterConfiguration},
      {disassociate, Disassociate, ::Nil},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "associate"    then Variants::Associate.new(pull)
                 when "disassociate" then Variants::Disassociate.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentityCenterUpdate",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentityCenterUpdate",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Associate    then "associate"
              in Variants::Disassociate then "disassociate"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::IdentityCenterUpdate::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::IdentityCenterUpdate.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::IdentityCenterUpdate.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::IdentityCenterUpdate.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::IdentityCenterUpdate.to_json(__v, json) } }
        end
      end
    end
  end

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

  # Settings for a provider that obtains credentials from LinkedIn.
  # LinkedIn's OAuth endpoints are known to the service, so only client
  # credentials are required.
  class LinkedinOAuthConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput, "clientAuthenticationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_authentication_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A LinkedIn provider's stored configuration.
  class LinkedinOAuthConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput, "clientAuthenticationConfiguration"

    define_shape_methods
  end

  class ListCredentialProviderPoolsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Return only pools whose name contains this substring. Matching is
    # case-sensitive. Omit to return pools of any name.
    member name_contains : ::String, "nameContains"

    # Continues a previous `ListCredentialProviderPools` call. Set it to the
    # `nextToken` the previous response returned, passed back unchanged.
    # Valid only when you received a `nextToken`; there is no dedicated
    # error for a token that is invalid or no longer current, so one is
    # rejected as `ValidationException`.
    member next_token : ::String, "nextToken"

    # The maximum number of pools to return in one page. The service might
    # return fewer than the number you request even when more results are
    # available, so check `nextToken` on every response rather than
    # inferring from the number of items returned.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListCredentialProviderPoolsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A page of credential provider pools, each a summary that omits the
    # pool's encryption and IAM Identity Center configuration. Empty when
    # the account has no pools, or none that match the requested filter.
    member items : ::Array(AWS::CredentialBrokerControl::CredentialProviderPoolSummary), "items", required: true

    # Present when more results are available than this response contains;
    # absent on the last page. Call `ListCredentialProviderPools` again with
    # this value to get the next page, and repeat until a response comes
    # back without a `nextToken`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCredentialProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Parent pool identifier. Accepts an ARN or service-generated ID.
    member credential_provider_pool_identifier : ::String, "credentialProviderPoolIdentifier", required: true

    # Return only providers whose name contains this substring. Matching is
    # case-sensitive. Omit to return providers of any name.
    member name_contains : ::String, "nameContains"

    # Provider types to include. When omitted, all provider types are
    # returned.
    member provider_types : ::Array((AWS::CredentialBrokerControl::ProviderType | ::String)), "providerTypes", converter: ::JSON::ArrayConverter(AWS::CredentialBrokerControl::Converters::ProviderType)

    # The maximum number of providers to return in one page. The service
    # might return fewer than the number you request even when more results
    # are available, so check `nextToken` on every response rather than
    # inferring from the number of items returned.
    member max_results : ::Int32, "maxResults"

    # Continues a previous `ListCredentialProviders` call. Set it to the
    # `nextToken` the previous response returned, passed back unchanged.
    # Valid only when you received a `nextToken`; there is no dedicated
    # error for a token that is invalid or no longer current, so one is
    # rejected as `ValidationException`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCredentialProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A page of credential providers, each a summary that omits the
    # provider's type-specific configuration. Empty when the pool contains
    # no providers, or none that match the requested filters.
    member items : ::Array(AWS::CredentialBrokerControl::CredentialProviderSummary), "items", required: true

    # Present when more results are available than this response contains;
    # absent on the last page. Call `ListCredentialProviders` again with
    # this value to get the next page, and repeat until a response comes
    # back without a `nextToken`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name of a taggable resource, either a credential
    # provider pool or a credential provider within a pool.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Tags attached to a resource, as key-value pairs. Keys are unique
    # within a resource and are case-sensitive. Use tags to categorize
    # resources and to control access with tag-based IAM policies.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Settings for a provider that obtains credentials from Microsoft Entra
  # ID. Supply `tenantId` to target a specific tenant's endpoints.
  class MicrosoftOAuthConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput, "clientAuthenticationConfiguration"

    # Entra tenant. Resolves into tenant-specific discovery endpoints.
    member tenant_id : ::String, "tenantId"

    member on_behalf_of_token_exchange_configuration : AWS::CredentialBrokerControl::OnBehalfOfTokenExchangeConfigurationInput, "onBehalfOfTokenExchangeConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_authentication_configuration="
      io << "[REDACTED]"
      io << ", tenant_id="
      @tenant_id.inspect(io)
      io << ", on_behalf_of_token_exchange_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A Microsoft Entra ID provider's stored configuration.
  class MicrosoftOAuthConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput, "clientAuthenticationConfiguration"

    member on_behalf_of_token_exchange_configuration : AWS::CredentialBrokerControl::OnBehalfOfTokenExchangeConfigurationOutput, "onBehalfOfTokenExchangeConfiguration"

    define_shape_methods
  end

  # OAuth credential provider input configuration. On create,
  # allowedGrantTypes and vendorConfigurationInput are required (enforced by
  # the service). On update every field is optional; omit a field to leave
  # it unchanged, and the supplied vendor member must match the provider's
  # existing vendor type.
  class OAuthCredentialProviderConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The grant types this provider is allowed to use. Required on create;
    # omit on update to leave unchanged.
    member allowed_grant_types : ::Array((AWS::CredentialBrokerControl::GrantType | ::String)), "allowedGrantTypes", converter: ::JSON::ArrayConverter(AWS::CredentialBrokerControl::Converters::GrantType)

    # Vendor-specific OAuth configuration (GitHub, Google, custom, and
    # others). Required on create; omit on update to leave unchanged.
    member vendor_configuration_input : AWS::CredentialBrokerControl::OAuthVendorConfigurationInput::Type, "vendorConfigurationInput", converter: AWS::CredentialBrokerControl::OAuthVendorConfigurationInput

    # Return URLs this provider accepts at the end of a user consent flow.
    # Required when allowedGrantTypes includes AUTHORIZATION_CODE.
    member allowed_session_binding_urls : ::Array(::String), "allowedSessionBindingUrls"

    # Overrides the pool-level customer-managed KMS key. Omit to leave the
    # current encryption configuration unchanged.
    member provider_encryption_configuration : AWS::CredentialBrokerControl::ProviderEncryptionConfiguration::Type, "providerEncryptionConfiguration", converter: AWS::CredentialBrokerControl::ProviderEncryptionConfiguration

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allowed_grant_types="
      @allowed_grant_types.inspect(io)
      io << ", vendor_configuration_input="
      io << "[REDACTED]"
      io << ", allowed_session_binding_urls="
      @allowed_session_binding_urls.inspect(io)
      io << ", provider_encryption_configuration="
      @provider_encryption_configuration.inspect(io)
      io << ">"
    end
  end

  # Resolved OAuth configuration with redacted client authentication
  # details.
  class OAuthCredentialProviderConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The grant types this credential provider is allowed to use. A token
    # request naming a grant that is not in this list is rejected.
    member allowed_grant_types : ::Array((AWS::CredentialBrokerControl::GrantType | ::String)), "allowedGrantTypes", converter: ::JSON::ArrayConverter(AWS::CredentialBrokerControl::Converters::GrantType), required: true

    # Resolved discovery and redacted client authentication details.
    member vendor_configuration_output : AWS::CredentialBrokerControl::OAuthVendorConfigurationOutput::Type, "vendorConfigurationOutput", converter: AWS::CredentialBrokerControl::OAuthVendorConfigurationOutput

    # How cached tokens are encrypted at rest. Set exactly one member: a
    # customer-managed configuration must name a KMS key, and a
    # service-managed configuration takes no parameters.
    member encryption_configuration : AWS::CredentialBrokerControl::EncryptionConfiguration::Type, "encryptionConfiguration", converter: AWS::CredentialBrokerControl::EncryptionConfiguration

    # Whether encryptionConfiguration comes from the pool or the provider
    # override.
    member encryption_source : (AWS::CredentialBrokerControl::EncryptionSource | ::String), "encryptionSource", converter: AWS::CredentialBrokerControl::Converters::EncryptionSource

    # Amazon Resource Name of the IAM Identity Center application created
    # for a pool. Service-generated and read-only. It is created when an
    # Identity Center instance is associated with the pool and deleted when
    # the association is removed. Because the application belongs to the
    # pool, every credential provider in that pool reports the same value.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn"

    # Amazon Resource Name of the IAM Identity Center instance to associate
    # with a pool. The instance must already exist and be in the same Region
    # as the pool.
    member idc_instance_arn : ::String, "idcInstanceArn"

    # The return URLs this provider accepts at the end of a user consent
    # flow, as configured at creation. Present only when the provider allows
    # the AUTHORIZATION_CODE grant.
    member allowed_session_binding_urls : ::Array(::String), "allowedSessionBindingUrls"

    # Redirect URIs to register with the authorization server as allowed
    # callbacks for this provider. These are the URLs the authorization
    # server redirects a user to after they complete the authorization flow.
    # Present only when the provider allows the AUTHORIZATION_CODE grant.
    member callback_urls : ::Array(::String), "callbackUrls"

    define_shape_methods
  end

  # How the authorization server's OAuth endpoints are determined. Set exactly
  # one member: give a discovery URL and let the service fetch the endpoints,
  # or state the endpoints yourself. On reads, this reports the endpoints the
  # service resolved and is using.
  module OAuthDiscovery
    module Readers
      define_variant_readers(
        {as_discovery_url, Variants::DiscoveryUrl, ::String},
        {as_authorization_server_metadata, Variants::AuthorizationServerMetadata, AWS::CredentialBrokerControl::AuthorizationServerMetadata},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # URL of the authorization server's discovery document. The service
      # fetches it and resolves the endpoints from it.
      class DiscoveryUrl
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_discovery_url, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The authorization server's endpoints, supplied explicitly instead of
      # discovered.
      class AuthorizationServerMetadata
        getter value : AWS::CredentialBrokerControl::AuthorizationServerMetadata

        def initialize(@value : AWS::CredentialBrokerControl::AuthorizationServerMetadata)
        end

        include Readers
        override_variant_reader(as_authorization_server_metadata, AWS::CredentialBrokerControl::AuthorizationServerMetadata)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::AuthorizationServerMetadata.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DiscoveryUrl | Variants::AuthorizationServerMetadata | Unknown

    define_variant_factories(
      {discovery_url, DiscoveryUrl, ::String},
      {authorization_server_metadata, AuthorizationServerMetadata, AWS::CredentialBrokerControl::AuthorizationServerMetadata},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "discoveryUrl"                then Variants::DiscoveryUrl.new(pull)
                 when "authorizationServerMetadata" then Variants::AuthorizationServerMetadata.new(pull)
                 else                                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OAuthDiscovery",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OAuthDiscovery",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::DiscoveryUrl                then "discoveryUrl"
              in Variants::AuthorizationServerMetadata then "authorizationServerMetadata"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::OAuthDiscovery::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::OAuthDiscovery.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::OAuthDiscovery.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::OAuthDiscovery.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::OAuthDiscovery.to_json(__v, json) } }
        end
      end
    end
  end

  # Identifies the authorization server a credential provider talks to, and
  # carries the settings that server needs. Set exactly one member; the member
  # you choose fixes the provider's vendor, which cannot be changed
  # afterwards. Well-known vendors resolve their own OAuth endpoints, so you
  # supply only client credentials and any tenant-specific detail. Use
  # `customConfiguration` for any other OAuth authorization server.
  module OAuthVendorConfigurationInput
    module Readers
      define_variant_readers(
        {as_github_configuration, Variants::GithubConfiguration, AWS::CredentialBrokerControl::GithubOAuthConfigurationInput},
        {as_google_configuration, Variants::GoogleConfiguration, AWS::CredentialBrokerControl::GoogleOAuthConfigurationInput},
        {as_cognito_configuration, Variants::CognitoConfiguration, AWS::CredentialBrokerControl::CognitoOAuthConfigurationInput},
        {as_microsoft_configuration, Variants::MicrosoftConfiguration, AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationInput},
        {as_atlassian_configuration, Variants::AtlassianConfiguration, AWS::CredentialBrokerControl::AtlassianOAuthConfigurationInput},
        {as_okta_configuration, Variants::OktaConfiguration, AWS::CredentialBrokerControl::OktaOAuthConfigurationInput},
        {as_slack_configuration, Variants::SlackConfiguration, AWS::CredentialBrokerControl::SlackOAuthConfigurationInput},
        {as_salesforce_configuration, Variants::SalesforceConfiguration, AWS::CredentialBrokerControl::SalesforceOAuthConfigurationInput},
        {as_linkedin_configuration, Variants::LinkedinConfiguration, AWS::CredentialBrokerControl::LinkedinOAuthConfigurationInput},
        {as_custom_configuration, Variants::CustomConfiguration, AWS::CredentialBrokerControl::CustomOAuthConfigurationInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration for GitHub.
      class GithubConfiguration
        getter value : AWS::CredentialBrokerControl::GithubOAuthConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::GithubOAuthConfigurationInput)
        end

        include Readers
        override_variant_reader(as_github_configuration, AWS::CredentialBrokerControl::GithubOAuthConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::GithubOAuthConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for Google.
      class GoogleConfiguration
        getter value : AWS::CredentialBrokerControl::GoogleOAuthConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::GoogleOAuthConfigurationInput)
        end

        include Readers
        override_variant_reader(as_google_configuration, AWS::CredentialBrokerControl::GoogleOAuthConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::GoogleOAuthConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for an Amazon Cognito user pool.
      class CognitoConfiguration
        getter value : AWS::CredentialBrokerControl::CognitoOAuthConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::CognitoOAuthConfigurationInput)
        end

        include Readers
        override_variant_reader(as_cognito_configuration, AWS::CredentialBrokerControl::CognitoOAuthConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::CognitoOAuthConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for Microsoft Entra ID.
      class MicrosoftConfiguration
        getter value : AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationInput)
        end

        include Readers
        override_variant_reader(as_microsoft_configuration, AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for Atlassian.
      class AtlassianConfiguration
        getter value : AWS::CredentialBrokerControl::AtlassianOAuthConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::AtlassianOAuthConfigurationInput)
        end

        include Readers
        override_variant_reader(as_atlassian_configuration, AWS::CredentialBrokerControl::AtlassianOAuthConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::AtlassianOAuthConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for Okta.
      class OktaConfiguration
        getter value : AWS::CredentialBrokerControl::OktaOAuthConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::OktaOAuthConfigurationInput)
        end

        include Readers
        override_variant_reader(as_okta_configuration, AWS::CredentialBrokerControl::OktaOAuthConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::OktaOAuthConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for Slack.
      class SlackConfiguration
        getter value : AWS::CredentialBrokerControl::SlackOAuthConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::SlackOAuthConfigurationInput)
        end

        include Readers
        override_variant_reader(as_slack_configuration, AWS::CredentialBrokerControl::SlackOAuthConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::SlackOAuthConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for Salesforce.
      class SalesforceConfiguration
        getter value : AWS::CredentialBrokerControl::SalesforceOAuthConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::SalesforceOAuthConfigurationInput)
        end

        include Readers
        override_variant_reader(as_salesforce_configuration, AWS::CredentialBrokerControl::SalesforceOAuthConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::SalesforceOAuthConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for LinkedIn.
      class LinkedinConfiguration
        getter value : AWS::CredentialBrokerControl::LinkedinOAuthConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::LinkedinOAuthConfigurationInput)
        end

        include Readers
        override_variant_reader(as_linkedin_configuration, AWS::CredentialBrokerControl::LinkedinOAuthConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::LinkedinOAuthConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration for any other OAuth authorization server, whose
      # endpoints you supply.
      class CustomConfiguration
        getter value : AWS::CredentialBrokerControl::CustomOAuthConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::CustomOAuthConfigurationInput)
        end

        include Readers
        override_variant_reader(as_custom_configuration, AWS::CredentialBrokerControl::CustomOAuthConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::CustomOAuthConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GithubConfiguration | Variants::GoogleConfiguration | Variants::CognitoConfiguration | Variants::MicrosoftConfiguration | Variants::AtlassianConfiguration | Variants::OktaConfiguration | Variants::SlackConfiguration | Variants::SalesforceConfiguration | Variants::LinkedinConfiguration | Variants::CustomConfiguration | Unknown

    define_variant_factories(
      {github_configuration, GithubConfiguration, AWS::CredentialBrokerControl::GithubOAuthConfigurationInput},
      {google_configuration, GoogleConfiguration, AWS::CredentialBrokerControl::GoogleOAuthConfigurationInput},
      {cognito_configuration, CognitoConfiguration, AWS::CredentialBrokerControl::CognitoOAuthConfigurationInput},
      {microsoft_configuration, MicrosoftConfiguration, AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationInput},
      {atlassian_configuration, AtlassianConfiguration, AWS::CredentialBrokerControl::AtlassianOAuthConfigurationInput},
      {okta_configuration, OktaConfiguration, AWS::CredentialBrokerControl::OktaOAuthConfigurationInput},
      {slack_configuration, SlackConfiguration, AWS::CredentialBrokerControl::SlackOAuthConfigurationInput},
      {salesforce_configuration, SalesforceConfiguration, AWS::CredentialBrokerControl::SalesforceOAuthConfigurationInput},
      {linkedin_configuration, LinkedinConfiguration, AWS::CredentialBrokerControl::LinkedinOAuthConfigurationInput},
      {custom_configuration, CustomConfiguration, AWS::CredentialBrokerControl::CustomOAuthConfigurationInput},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "githubConfiguration"     then Variants::GithubConfiguration.new(pull)
                 when "googleConfiguration"     then Variants::GoogleConfiguration.new(pull)
                 when "cognitoConfiguration"    then Variants::CognitoConfiguration.new(pull)
                 when "microsoftConfiguration"  then Variants::MicrosoftConfiguration.new(pull)
                 when "atlassianConfiguration"  then Variants::AtlassianConfiguration.new(pull)
                 when "oktaConfiguration"       then Variants::OktaConfiguration.new(pull)
                 when "slackConfiguration"      then Variants::SlackConfiguration.new(pull)
                 when "salesforceConfiguration" then Variants::SalesforceConfiguration.new(pull)
                 when "linkedinConfiguration"   then Variants::LinkedinConfiguration.new(pull)
                 when "customConfiguration"     then Variants::CustomConfiguration.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OAuthVendorConfigurationInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OAuthVendorConfigurationInput",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::GithubConfiguration     then "githubConfiguration"
              in Variants::GoogleConfiguration     then "googleConfiguration"
              in Variants::CognitoConfiguration    then "cognitoConfiguration"
              in Variants::MicrosoftConfiguration  then "microsoftConfiguration"
              in Variants::AtlassianConfiguration  then "atlassianConfiguration"
              in Variants::OktaConfiguration       then "oktaConfiguration"
              in Variants::SlackConfiguration      then "slackConfiguration"
              in Variants::SalesforceConfiguration then "salesforceConfiguration"
              in Variants::LinkedinConfiguration   then "linkedinConfiguration"
              in Variants::CustomConfiguration     then "customConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::OAuthVendorConfigurationInput::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::OAuthVendorConfigurationInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::OAuthVendorConfigurationInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::OAuthVendorConfigurationInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::OAuthVendorConfigurationInput.to_json(__v, json) } }
        end
      end
    end
  end

  # A provider's vendor configuration as stored. The member that is set
  # matches the provider's vendor, which is fixed at creation. Each member
  # reports the OAuth endpoints the service resolved, and reports client
  # secrets as Secrets Manager ARNs rather than values.
  module OAuthVendorConfigurationOutput
    module Readers
      define_variant_readers(
        {as_github_configuration, Variants::GithubConfiguration, AWS::CredentialBrokerControl::GithubOAuthConfigurationOutput},
        {as_google_configuration, Variants::GoogleConfiguration, AWS::CredentialBrokerControl::GoogleOAuthConfigurationOutput},
        {as_cognito_configuration, Variants::CognitoConfiguration, AWS::CredentialBrokerControl::CognitoOAuthConfigurationOutput},
        {as_microsoft_configuration, Variants::MicrosoftConfiguration, AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationOutput},
        {as_atlassian_configuration, Variants::AtlassianConfiguration, AWS::CredentialBrokerControl::AtlassianOAuthConfigurationOutput},
        {as_okta_configuration, Variants::OktaConfiguration, AWS::CredentialBrokerControl::OktaOAuthConfigurationOutput},
        {as_slack_configuration, Variants::SlackConfiguration, AWS::CredentialBrokerControl::SlackOAuthConfigurationOutput},
        {as_salesforce_configuration, Variants::SalesforceConfiguration, AWS::CredentialBrokerControl::SalesforceOAuthConfigurationOutput},
        {as_linkedin_configuration, Variants::LinkedinConfiguration, AWS::CredentialBrokerControl::LinkedinOAuthConfigurationOutput},
        {as_custom_configuration, Variants::CustomConfiguration, AWS::CredentialBrokerControl::CustomOAuthConfigurationOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration of a GitHub provider.
      class GithubConfiguration
        getter value : AWS::CredentialBrokerControl::GithubOAuthConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::GithubOAuthConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_github_configuration, AWS::CredentialBrokerControl::GithubOAuthConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::GithubOAuthConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration of a Google provider.
      class GoogleConfiguration
        getter value : AWS::CredentialBrokerControl::GoogleOAuthConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::GoogleOAuthConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_google_configuration, AWS::CredentialBrokerControl::GoogleOAuthConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::GoogleOAuthConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration of an Amazon Cognito provider.
      class CognitoConfiguration
        getter value : AWS::CredentialBrokerControl::CognitoOAuthConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::CognitoOAuthConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_cognito_configuration, AWS::CredentialBrokerControl::CognitoOAuthConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::CognitoOAuthConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration of a Microsoft Entra ID provider.
      class MicrosoftConfiguration
        getter value : AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_microsoft_configuration, AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration of an Atlassian provider.
      class AtlassianConfiguration
        getter value : AWS::CredentialBrokerControl::AtlassianOAuthConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::AtlassianOAuthConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_atlassian_configuration, AWS::CredentialBrokerControl::AtlassianOAuthConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::AtlassianOAuthConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration of an Okta provider.
      class OktaConfiguration
        getter value : AWS::CredentialBrokerControl::OktaOAuthConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::OktaOAuthConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_okta_configuration, AWS::CredentialBrokerControl::OktaOAuthConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::OktaOAuthConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration of a Slack provider.
      class SlackConfiguration
        getter value : AWS::CredentialBrokerControl::SlackOAuthConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::SlackOAuthConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_slack_configuration, AWS::CredentialBrokerControl::SlackOAuthConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::SlackOAuthConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration of a Salesforce provider.
      class SalesforceConfiguration
        getter value : AWS::CredentialBrokerControl::SalesforceOAuthConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::SalesforceOAuthConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_salesforce_configuration, AWS::CredentialBrokerControl::SalesforceOAuthConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::SalesforceOAuthConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration of a LinkedIn provider.
      class LinkedinConfiguration
        getter value : AWS::CredentialBrokerControl::LinkedinOAuthConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::LinkedinOAuthConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_linkedin_configuration, AWS::CredentialBrokerControl::LinkedinOAuthConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::LinkedinOAuthConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Configuration of a provider for any other OAuth authorization server.
      class CustomConfiguration
        getter value : AWS::CredentialBrokerControl::CustomOAuthConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::CustomOAuthConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_custom_configuration, AWS::CredentialBrokerControl::CustomOAuthConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::CustomOAuthConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GithubConfiguration | Variants::GoogleConfiguration | Variants::CognitoConfiguration | Variants::MicrosoftConfiguration | Variants::AtlassianConfiguration | Variants::OktaConfiguration | Variants::SlackConfiguration | Variants::SalesforceConfiguration | Variants::LinkedinConfiguration | Variants::CustomConfiguration | Unknown

    define_variant_factories(
      {github_configuration, GithubConfiguration, AWS::CredentialBrokerControl::GithubOAuthConfigurationOutput},
      {google_configuration, GoogleConfiguration, AWS::CredentialBrokerControl::GoogleOAuthConfigurationOutput},
      {cognito_configuration, CognitoConfiguration, AWS::CredentialBrokerControl::CognitoOAuthConfigurationOutput},
      {microsoft_configuration, MicrosoftConfiguration, AWS::CredentialBrokerControl::MicrosoftOAuthConfigurationOutput},
      {atlassian_configuration, AtlassianConfiguration, AWS::CredentialBrokerControl::AtlassianOAuthConfigurationOutput},
      {okta_configuration, OktaConfiguration, AWS::CredentialBrokerControl::OktaOAuthConfigurationOutput},
      {slack_configuration, SlackConfiguration, AWS::CredentialBrokerControl::SlackOAuthConfigurationOutput},
      {salesforce_configuration, SalesforceConfiguration, AWS::CredentialBrokerControl::SalesforceOAuthConfigurationOutput},
      {linkedin_configuration, LinkedinConfiguration, AWS::CredentialBrokerControl::LinkedinOAuthConfigurationOutput},
      {custom_configuration, CustomConfiguration, AWS::CredentialBrokerControl::CustomOAuthConfigurationOutput},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "githubConfiguration"     then Variants::GithubConfiguration.new(pull)
                 when "googleConfiguration"     then Variants::GoogleConfiguration.new(pull)
                 when "cognitoConfiguration"    then Variants::CognitoConfiguration.new(pull)
                 when "microsoftConfiguration"  then Variants::MicrosoftConfiguration.new(pull)
                 when "atlassianConfiguration"  then Variants::AtlassianConfiguration.new(pull)
                 when "oktaConfiguration"       then Variants::OktaConfiguration.new(pull)
                 when "slackConfiguration"      then Variants::SlackConfiguration.new(pull)
                 when "salesforceConfiguration" then Variants::SalesforceConfiguration.new(pull)
                 when "linkedinConfiguration"   then Variants::LinkedinConfiguration.new(pull)
                 when "customConfiguration"     then Variants::CustomConfiguration.new(pull)
                 else                                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OAuthVendorConfigurationOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OAuthVendorConfigurationOutput",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::GithubConfiguration     then "githubConfiguration"
              in Variants::GoogleConfiguration     then "googleConfiguration"
              in Variants::CognitoConfiguration    then "cognitoConfiguration"
              in Variants::MicrosoftConfiguration  then "microsoftConfiguration"
              in Variants::AtlassianConfiguration  then "atlassianConfiguration"
              in Variants::OktaConfiguration       then "oktaConfiguration"
              in Variants::SlackConfiguration      then "slackConfiguration"
              in Variants::SalesforceConfiguration then "salesforceConfiguration"
              in Variants::LinkedinConfiguration   then "linkedinConfiguration"
              in Variants::CustomConfiguration     then "customConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::OAuthVendorConfigurationOutput::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::OAuthVendorConfigurationOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::OAuthVendorConfigurationOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::OAuthVendorConfigurationOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::OAuthVendorConfigurationOutput.to_json(__v, json) } }
        end
      end
    end
  end

  # Settings for a provider that obtains credentials from Okta. The Okta
  # organization's domain determines its endpoints, so `oktaDomain` is
  # required.
  class OktaOAuthConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Okta org domain (e.g. "mycompany.okta.com"). Resolves per-tenant
    # endpoints.
    member okta_domain : ::String, "oktaDomain", required: true

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput, "clientAuthenticationConfiguration"

    member on_behalf_of_token_exchange_configuration : AWS::CredentialBrokerControl::OnBehalfOfTokenExchangeConfigurationInput, "onBehalfOfTokenExchangeConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " okta_domain="
      @okta_domain.inspect(io)
      io << ", client_authentication_configuration="
      io << "[REDACTED]"
      io << ", on_behalf_of_token_exchange_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An Okta provider's stored configuration.
  class OktaOAuthConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput, "clientAuthenticationConfiguration"

    member on_behalf_of_token_exchange_configuration : AWS::CredentialBrokerControl::OnBehalfOfTokenExchangeConfigurationOutput, "onBehalfOfTokenExchangeConfiguration"

    define_shape_methods
  end

  # Configures on-behalf-of token exchange (RFC 8693) for a credential
  # provider, so the provider can trade a token identifying a user for a
  # token scoped to another audience while preserving that user's identity.
  # Supply this to enable the `TOKEN_EXCHANGE` grant; omit it on update to
  # leave the existing exchange configuration unchanged.
  class OnBehalfOfTokenExchangeConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Where an on-behalf-of token exchange gets the subject token. The token
    # identifying the user the exchanged token will represent. Set exactly
    # one member.
    member subject_token_source : AWS::CredentialBrokerControl::SubjectTokenSourceConfiguration::Type, "subjectTokenSource", converter: AWS::CredentialBrokerControl::SubjectTokenSourceConfiguration, required: true

    # The actor presented alongside the subject in a token exchange, the
    # party acting on the user's behalf. Omit to send no actor token.
    member token_exchange_actor_configuration : AWS::CredentialBrokerControl::TokenExchangeActorConfigurationInput, "tokenExchangeActorConfiguration"

    # How the provider authenticates to the authorization server when making
    # the token exchange request. Set exactly one member. This is separate
    # from the provider's main client, so an exchange can present a
    # different client than the one used to obtain the subject token.
    member token_exchange_requester_configuration : AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationInput::Type, "tokenExchangeRequesterConfiguration", converter: AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationInput

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " subject_token_source="
      @subject_token_source.inspect(io)
      io << ", token_exchange_actor_configuration="
      @token_exchange_actor_configuration.inspect(io)
      io << ", token_exchange_requester_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The provider's on-behalf-of token exchange configuration as stored, with
  # client secrets reported as Secrets Manager ARNs rather than values.
  # Present only when the provider is configured for token exchange.
  class OnBehalfOfTokenExchangeConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Where an on-behalf-of token exchange gets the subject token. The token
    # identifying the user the exchanged token will represent. Set exactly
    # one member.
    member subject_token_source : AWS::CredentialBrokerControl::SubjectTokenSourceConfiguration::Type, "subjectTokenSource", converter: AWS::CredentialBrokerControl::SubjectTokenSourceConfiguration, required: true

    # The actor presented alongside the subject in a token exchange, the
    # party acting on the user's behalf. Omit to send no actor token.
    member token_exchange_actor_configuration : AWS::CredentialBrokerControl::TokenExchangeActorConfigurationOutput, "tokenExchangeActorConfiguration"

    # How the provider authenticates to the authorization server when making
    # the token exchange request. Set exactly one member. This is separate
    # from the provider's main client, so an exchange can present a
    # different client than the one used to obtain the subject token.
    member token_exchange_requester_configuration : AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationOutput::Type, "tokenExchangeRequesterConfiguration", converter: AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationOutput

    define_shape_methods
  end

  # How a single credential provider's cached tokens are encrypted at rest.
  # Set exactly one member. A provider either uses its own customer-managed
  # KMS key or inherits whatever the parent pool uses; it cannot independently
  # choose service-managed encryption.
  module ProviderEncryptionConfiguration
    module Readers
      define_variant_readers(
        {as_customer_managed, Variants::CustomerManaged, AWS::CredentialBrokerControl::CustomerManagedEncryption},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Encrypt this provider's cached tokens with a customer managed key of
      # its own, instead of the key the parent pool uses. Supply it again with
      # a different key to rotate.
      class CustomerManaged
        getter value : AWS::CredentialBrokerControl::CustomerManagedEncryption

        def initialize(@value : AWS::CredentialBrokerControl::CustomerManagedEncryption)
        end

        include Readers
        override_variant_reader(as_customer_managed, AWS::CredentialBrokerControl::CustomerManagedEncryption)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::CustomerManagedEncryption.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Inherit the parent pool's encryption configuration.
      class InheritFromPool
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end
    end

    alias Type = Variants::CustomerManaged | Variants::InheritFromPool | Unknown

    define_variant_factories(
      {customer_managed, CustomerManaged, AWS::CredentialBrokerControl::CustomerManagedEncryption},
      {inherit_from_pool, InheritFromPool, ::Nil},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "customerManaged" then Variants::CustomerManaged.new(pull)
                 when "inheritFromPool" then Variants::InheritFromPool.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProviderEncryptionConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProviderEncryptionConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::CustomerManaged then "customerManaged"
              in Variants::InheritFromPool then "inheritFromPool"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::ProviderEncryptionConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::ProviderEncryptionConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::ProviderEncryptionConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::ProviderEncryptionConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::ProviderEncryptionConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Lifecycle status of a credential provider. Create, update, and delete
  # are asynchronous: the operation returns immediately with a transitional
  # status, and the provider reaches `READY` or `FAILED` on its own. Poll
  # `GetCredentialProvider` to observe the transition. New values may be
  # added over time, so treat an unrecognized value as "still settling"
  # rather than an error.
  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::ProviderStatus, ProviderStatus,
    {Creating, "CREATING", "The provider is being created and cannot yet issue credentials. It becomes\n`READY` when creation finishes, or `FAILED` if it does not."},
    {Updating, "UPDATING", "An update is being applied. The provider keeps issuing credentials using\nits previous configuration until the update completes."},
    {Deleting, "DELETING", "The provider is being deleted and can no longer issue credentials.\nTerminal from the caller's perspective: the provider disappears when\ndeletion finishes, and subsequent reads return a resource-not-found error."},
    {Ready, "READY", "The provider is fully configured and can issue credentials."},
    {Failed, "FAILED", "The provider could not be created or updated and cannot issue credentials.\nCheck `statusReason` for the cause; delete the provider and create it\nagain once the cause is addressed."},
  )

  # The kind of credential a provider obtains and the configuration it
  # requires. Fixed when the provider is created and cannot be changed by a
  # later update. New values may be added over time.
  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::ProviderType, ProviderType,
    {Oauth, "OAUTH", "The provider obtains OAuth 2.0 access tokens from an authorization server,\nusing client credentials and endpoints you configure."},
    {ApiKey, "API_KEY", "The provider presents a static API key, supplied at creation or referenced\nin a secret you own."},
  )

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

  # Settings for a provider that obtains credentials from Salesforce. The
  # organization's My Domain host determines its endpoints, so `instanceUrl`
  # is required.
  class SalesforceOAuthConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Salesforce My Domain host (e.g. "mycompany.my.salesforce.com").
    member instance_url : ::String, "instanceUrl", required: true

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput, "clientAuthenticationConfiguration"

    member on_behalf_of_token_exchange_configuration : AWS::CredentialBrokerControl::OnBehalfOfTokenExchangeConfigurationInput, "onBehalfOfTokenExchangeConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_url="
      @instance_url.inspect(io)
      io << ", client_authentication_configuration="
      io << "[REDACTED]"
      io << ", on_behalf_of_token_exchange_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A Salesforce provider's stored configuration.
  class SalesforceOAuthConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput, "clientAuthenticationConfiguration"

    member on_behalf_of_token_exchange_configuration : AWS::CredentialBrokerControl::OnBehalfOfTokenExchangeConfigurationOutput, "onBehalfOfTokenExchangeConfiguration"

    define_shape_methods
  end

  # A reference to a credential held in a Secrets Manager secret that you
  # own and manage. Use this instead of supplying the credential directly,
  # so the value stays in your own secret.
  class SecretReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name or Amazon Resource Name of a secret in AWS Secrets Manager that
    # you own. The secret must be in the same Region as the resource that
    # references it, and its resource policy must allow this service to read
    # it.
    member secret_id : ::String, "secretId", required: true

    # **Required.**
    # Key to read from the secret's JSON payload. The secret value must be a
    # JSON object, and this key must be present in it; the value stored
    # under the key is used as the credential.
    member json_key : ::String, "jsonKey", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::SecretSource, SecretSource,
    {Managed, "MANAGED", ""},
    {External, "EXTERNAL", ""},
  )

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

  # Settings for a provider that obtains credentials from Slack. Slack's
  # OAuth endpoints are known to the service, so only client credentials are
  # required.
  class SlackOAuthConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput, "clientAuthenticationConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_authentication_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A Slack provider's stored configuration.
  class SlackOAuthConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member oauth_discovery : AWS::CredentialBrokerControl::OAuthDiscovery::Type, "oauthDiscovery", converter: AWS::CredentialBrokerControl::OAuthDiscovery

    member client_authentication_configuration : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput, "clientAuthenticationConfiguration"

    define_shape_methods
  end

  # Lifecycle status of a resource. Create, update, and delete are
  # asynchronous: the operation returns immediately with a transitional
  # status, and the resource reaches `READY` or `FAILED` on its own. Poll
  # with the matching `Get` operation to observe the transition. New values
  # may be added over time, so treat an unrecognized value as "still
  # settling" rather than an error.
  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::Status, Status,
    {Creating, "CREATING", "The resource is being created and is not yet usable. It becomes `READY`\nwhen creation finishes, or `FAILED` if it does not."},
    {Updating, "UPDATING", "An update is being applied. The resource remains usable with its previous\nconfiguration until the update completes."},
    {Deleting, "DELETING", "The resource is being deleted and can no longer be used. Terminal from the\ncaller's perspective: the resource disappears when deletion finishes, and\nsubsequent reads return a resource-not-found error."},
    {Ready, "READY", "The resource is fully provisioned and usable."},
    {Failed, "FAILED", "The resource could not be created or updated. Check `statusReason` for the\ncause. The resource is not usable in this state; delete it and create it\nagain once the cause is addressed."},
  )

  # Where an on-behalf-of token exchange gets the subject token. The token
  # identifying the user the exchanged token will represent. Set exactly one
  # member.
  module SubjectTokenSourceConfiguration
    module Readers
      define_variant_readers(
        {as_credential_provider, Variants::CredentialProvider, ::String},
        {as_credential_provider_self, Variants::CredentialProviderSelf, AWS::CredentialBrokerControl::CredentialBrokerSelfSubjectTokenSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Use the identity in the caller's IAM Identity Center session as the
      # subject.
      class IamIdentityCenter
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end

      # Use an end-user token stored by the credential provider named here as
      # the subject.
      class CredentialProvider
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_credential_provider, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Use this provider's own stored end-user token as the subject, so that
      # the same provider both obtains the user's token and exchanges it.
      # Requires the provider to allow the `AUTHORIZATION_CODE` grant.
      class CredentialProviderSelf
        getter value : AWS::CredentialBrokerControl::CredentialBrokerSelfSubjectTokenSource

        def initialize(@value : AWS::CredentialBrokerControl::CredentialBrokerSelfSubjectTokenSource)
        end

        include Readers
        override_variant_reader(as_credential_provider_self, AWS::CredentialBrokerControl::CredentialBrokerSelfSubjectTokenSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::CredentialBrokerSelfSubjectTokenSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IamIdentityCenter | Variants::CredentialProvider | Variants::CredentialProviderSelf | Unknown

    define_variant_factories(
      {iam_identity_center, IamIdentityCenter, ::Nil},
      {credential_provider, CredentialProvider, ::String},
      {credential_provider_self, CredentialProviderSelf, AWS::CredentialBrokerControl::CredentialBrokerSelfSubjectTokenSource},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "iamIdentityCenter"      then Variants::IamIdentityCenter.new(pull)
                 when "credentialProvider"     then Variants::CredentialProvider.new(pull)
                 when "credentialProviderSelf" then Variants::CredentialProviderSelf.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SubjectTokenSourceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SubjectTokenSourceConfiguration",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::IamIdentityCenter      then "iamIdentityCenter"
              in Variants::CredentialProvider     then "credentialProvider"
              in Variants::CredentialProviderSelf then "credentialProviderSelf"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::SubjectTokenSourceConfiguration::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::SubjectTokenSourceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::SubjectTokenSourceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::SubjectTokenSourceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::SubjectTokenSourceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name of a taggable resource, either a credential
    # provider pool or a credential provider within a pool.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # Tags attached to a resource, as key-value pairs. Keys are unique
    # within a resource and are case-sensitive. Use tags to categorize
    # resources and to control access with tag-based IAM policies.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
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

  # The actor presented alongside the subject in a token exchange, the party
  # acting on the user's behalf. Omit to send no actor token.
  class TokenExchangeActorConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # What the actor token in an on-behalf-of exchange asserts. The actor
    # token identifies the party performing the exchange, as distinct from
    # the user it acts for.
    member actor_token_content : (AWS::CredentialBrokerControl::ActorTokenContent | ::String), "actorTokenContent", converter: AWS::CredentialBrokerControl::Converters::ActorTokenContent, required: true

    # OAuth scopes to request. The authorization server decides which of
    # them it grants, so the issued token may carry fewer.
    member actor_token_scopes : ::Array(::String), "actorTokenScopes"

    define_shape_methods
  end

  # The actor configuration as stored.
  class TokenExchangeActorConfigurationOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # What the actor token in an on-behalf-of exchange asserts. The actor
    # token identifies the party performing the exchange, as distinct from
    # the user it acts for.
    member actor_token_content : (AWS::CredentialBrokerControl::ActorTokenContent | ::String), "actorTokenContent", converter: AWS::CredentialBrokerControl::Converters::ActorTokenContent, required: true

    # OAuth scopes to request. The authorization server decides which of
    # them it grants, so the issued token may carry fewer.
    member actor_token_scopes : ::Array(::String), "actorTokenScopes"

    define_shape_methods
  end

  # How the provider authenticates to the authorization server when making the
  # token exchange request. Set exactly one member. This is separate from the
  # provider's main client, so an exchange can present a different client than
  # the one used to obtain the subject token.
  module TokenExchangeRequesterConfigurationInput
    module Readers
      define_variant_readers(
        {as_requester_client_authentication_configuration, Variants::RequesterClientAuthenticationConfiguration, AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Authenticate the exchange request with these client credentials.
      class RequesterClientAuthenticationConfiguration
        getter value : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput

        def initialize(@value : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput)
        end

        include Readers
        override_variant_reader(as_requester_client_authentication_configuration, AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Send no client credentials on the exchange request. Takes no
      # parameters.
      class NoClient
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end
    end

    alias Type = Variants::RequesterClientAuthenticationConfiguration | Variants::NoClient | Unknown

    define_variant_factories(
      {requester_client_authentication_configuration, RequesterClientAuthenticationConfiguration, AWS::CredentialBrokerControl::ClientAuthenticationConfigurationInput},
      {no_client, NoClient, ::Nil},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "requesterClientAuthenticationConfiguration" then Variants::RequesterClientAuthenticationConfiguration.new(pull)
                 when "noClient"                                   then Variants::NoClient.new(pull)
                 else                                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TokenExchangeRequesterConfigurationInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TokenExchangeRequesterConfigurationInput",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::RequesterClientAuthenticationConfiguration then "requesterClientAuthenticationConfiguration"
              in Variants::NoClient                                   then "noClient"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::TokenExchangeRequesterConfigurationInput::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The exchange request's client authentication as stored, with any client
  # secret reported as a Secrets Manager ARN rather than a value.
  module TokenExchangeRequesterConfigurationOutput
    module Readers
      define_variant_readers(
        {as_requester_client_authentication_configuration, Variants::RequesterClientAuthenticationConfiguration, AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The client credentials used to authenticate the exchange request.
      class RequesterClientAuthenticationConfiguration
        getter value : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput

        def initialize(@value : AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput)
        end

        include Readers
        override_variant_reader(as_requester_client_authentication_configuration, AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # No client credentials are sent on the exchange request. Takes no
      # parameters.
      class NoClient
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end
    end

    alias Type = Variants::RequesterClientAuthenticationConfiguration | Variants::NoClient | Unknown

    define_variant_factories(
      {requester_client_authentication_configuration, RequesterClientAuthenticationConfiguration, AWS::CredentialBrokerControl::ClientAuthenticationConfigurationOutput},
      {no_client, NoClient, ::Nil},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "requesterClientAuthenticationConfiguration" then Variants::RequesterClientAuthenticationConfiguration.new(pull)
                 when "noClient"                                   then Variants::NoClient.new(pull)
                 else                                                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TokenExchangeRequesterConfigurationOutput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TokenExchangeRequesterConfigurationOutput",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::RequesterClientAuthenticationConfiguration then "requesterClientAuthenticationConfiguration"
              in Variants::NoClient                                   then "noClient"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CredentialBrokerControl::TokenExchangeRequesterConfigurationOutput::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationOutput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationOutput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationOutput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CredentialBrokerControl::TokenExchangeRequesterConfigurationOutput.to_json(__v, json) } }
        end
      end
    end
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name of a taggable resource, either a credential
    # provider pool or a credential provider within a pool.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of tag keys. Keys that are not present on the resource are
    # ignored.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateCredentialProviderPoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies a credential provider pool. Accepts either the pool's ARN
    # or its service-generated ID; both refer to the same pool.
    member credential_provider_pool_identifier : ::String, "credentialProviderPoolIdentifier", required: true

    # Rename the pool. If provided, MUST be unique within the account;
    # omitting leaves the name unchanged.
    member name : ::String, "name"

    # Changes how cached tokens are encrypted at rest for the providers in
    # this pool. Use it to move between a customer managed key and a
    # service-owned key, or to point at a different customer managed key.
    # Omit to leave the current configuration unchanged. Providers that
    # override the pool with a key of their own are unaffected.
    member encryption_configuration : AWS::CredentialBrokerControl::EncryptionConfiguration::Type, "encryptionConfiguration", converter: AWS::CredentialBrokerControl::EncryptionConfiguration

    # Identity Center update action. Omit to preserve existing binding.
    member identity_center_update : AWS::CredentialBrokerControl::IdentityCenterUpdate::Type, "identityCenterUpdate", converter: AWS::CredentialBrokerControl::IdentityCenterUpdate

    define_shape_methods
  end

  class UpdateCredentialProviderPoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of a credential provider pool. Service-generated
    # and stable for the life of the pool. Use it in IAM policies and
    # anywhere an operation accepts a pool identifier.
    member credential_provider_pool_arn : ::String, "credentialProviderPoolArn", required: true

    # **Required.**
    # Service-generated identifier of a credential provider pool. Opaque and
    # stable for the life of the pool. Accepted anywhere an operation takes
    # a pool identifier, in place of the pool's ARN.
    member credential_provider_pool_id : ::String, "credentialProviderPoolId", required: true

    # **Required.**
    # The name of a credential provider pool. Must be unique among the pools
    # that currently exist in your account, and can be changed after
    # creation with UpdateCredentialProviderPool. A deleted pool's name
    # becomes available for reuse.
    member name : ::String, "name", required: true

    # **Required.**
    # Lifecycle status of a resource. Create, update, and delete are
    # asynchronous: the operation returns immediately with a transitional
    # status, and the resource reaches `READY` or `FAILED` on its own. Poll
    # with the matching `Get` operation to observe the transition. New
    # values may be added over time, so treat an unrecognized value as
    # "still settling" rather than an error.
    member status : (AWS::CredentialBrokerControl::Status | ::String), "status", converter: AWS::CredentialBrokerControl::Converters::Status, required: true

    # How cached tokens are encrypted at rest. Set exactly one member: a
    # customer-managed configuration must name a KMS key, and a
    # service-managed configuration takes no parameters.
    member encryption_configuration : AWS::CredentialBrokerControl::EncryptionConfiguration::Type, "encryptionConfiguration", converter: AWS::CredentialBrokerControl::EncryptionConfiguration

    # Links a credential provider pool to an IAM Identity Center instance,
    # so that providers in the pool can issue credentials for the identity
    # in the caller's Identity Center session. A pool can be associated with
    # at most one instance. Associating an instance creates an Identity
    # Center application that the pool owns; every provider in the pool
    # reports that same application.
    member identity_center_configuration : AWS::CredentialBrokerControl::IdentityCenterConfiguration, "identityCenterConfiguration"

    # Amazon Resource Name of the IAM Identity Center application created
    # for a pool. Service-generated and read-only. It is created when an
    # Identity Center instance is associated with the pool and deleted when
    # the association is removed. Because the application belongs to the
    # pool, every credential provider in that pool reports the same value.
    member identity_center_application_arn : ::String, "identityCenterApplicationArn"

    # When the pool was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the pool was last modified. Equal to `createdAt` until the first
    # successful update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateCredentialProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies a credential provider pool. Accepts either the pool's ARN
    # or its service-generated ID; both refer to the same pool.
    member credential_provider_pool_identifier : ::String, "credentialProviderPoolIdentifier", required: true

    # **Required.**
    # Identifies a credential provider. Accepts either the provider's ARN or
    # its service-generated ID; both refer to the same provider.
    member credential_provider_identifier : ::String, "credentialProviderIdentifier", required: true

    # Rename the provider. If provided, MUST be unique within the pool;
    # omitting leaves the name unchanged.
    member name : ::String, "name"

    # Type-specific fields to update. Omit to change only the name; within
    # that member, omit any field to leave it unchanged. The member must
    # match the provider's existing type.
    member provider_configuration_input : AWS::CredentialBrokerControl::CredentialProviderConfigurationInput::Type, "providerConfigurationInput", converter: AWS::CredentialBrokerControl::CredentialProviderConfigurationInput

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credential_provider_pool_identifier="
      @credential_provider_pool_identifier.inspect(io)
      io << ", credential_provider_identifier="
      @credential_provider_identifier.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", provider_configuration_input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateCredentialProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of a credential provider. Service-generated and
    # stable for the life of the provider. The ARN embeds the parent pool,
    # so it identifies the provider on its own without a separate pool
    # identifier. Use it in IAM policies and anywhere an operation accepts a
    # credential provider identifier.
    member credential_provider_arn : ::String, "credentialProviderArn", required: true

    # **Required.**
    # Service-generated identifier of a credential provider. Opaque and
    # stable for the life of the provider, and unique within its parent
    # pool. Accepted anywhere an operation takes a provider identifier, in
    # place of the provider's ARN.
    member credential_provider_id : ::String, "credentialProviderId", required: true

    # **Required.**
    # Service-generated identifier of a credential provider pool. Opaque and
    # stable for the life of the pool. Accepted anywhere an operation takes
    # a pool identifier, in place of the pool's ARN.
    member credential_provider_pool_id : ::String, "credentialProviderPoolId", required: true

    # **Required.**
    # The name of a credential provider. Must be unique among the providers
    # that currently exist in the same pool, and can be changed after
    # creation with UpdateCredentialProvider. A deleted provider's name
    # becomes available for reuse.
    member name : ::String, "name", required: true

    # **Required.**
    # The kind of credential a provider obtains and the configuration it
    # requires. Fixed when the provider is created and cannot be changed by
    # a later update. New values may be added over time.
    member provider_type : (AWS::CredentialBrokerControl::ProviderType | ::String), "providerType", converter: AWS::CredentialBrokerControl::Converters::ProviderType, required: true

    # **Required.**
    # Lifecycle status of a credential provider. Create, update, and delete
    # are asynchronous: the operation returns immediately with a
    # transitional status, and the provider reaches `READY` or `FAILED` on
    # its own. Poll `GetCredentialProvider` to observe the transition. New
    # values may be added over time, so treat an unrecognized value as
    # "still settling" rather than an error.
    member status : (AWS::CredentialBrokerControl::ProviderStatus | ::String), "status", converter: AWS::CredentialBrokerControl::Converters::ProviderStatus, required: true

    member provider_configuration : AWS::CredentialBrokerControl::CredentialProviderConfigurationOutput::Type, "providerConfiguration", converter: AWS::CredentialBrokerControl::CredentialProviderConfigurationOutput

    # Explains why a resource is in a non-terminal status (e.g., FAILED,
    # DELETING).
    member status_reason : ::String, "statusReason"

    # When the credential provider was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # When the credential provider was last modified. Equal to `createdAt`
    # until the first successful update.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    member reason : (AWS::CredentialBrokerControl::ValidationExceptionReason | ::String), "reason", converter: AWS::CredentialBrokerControl::Converters::ValidationExceptionReason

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
  ::AWS::Core.define_aws_enum(::AWS::CredentialBrokerControl::ValidationExceptionReason, ValidationExceptionReason,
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
