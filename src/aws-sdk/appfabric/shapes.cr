require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AppFabric
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You are not authorized to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains API key credential information.
  class ApiKeyCredential
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An API key for an application.
    member api_key : ::String, "apiKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about an app authorization.
  class AppAuthorization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the app authorization.
    member app_authorization_arn : ::String, "appAuthorizationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the app bundle for the app
    # authorization.
    member app_bundle_arn : ::String, "appBundleArn", required: true

    # **Required.**
    # The name of the application.
    member app : ::String, "app", required: true

    # **Required.**
    # Contains information about an application tenant, such as the
    # application display name and identifier.
    member tenant : AWS::AppFabric::Tenant, "tenant", required: true

    # **Required.**
    # The authorization type.
    member auth_type : (AWS::AppFabric::AuthType | ::String), "authType", converter: AWS::AppFabric::Converters::AuthType, required: true

    # **Required.**
    # The state of the app authorization.
    #
    # The following states are possible:
    #
    # - `PendingConnect`: The initial state of the app authorization. The
    #   app authorization is created but not yet connected.
    # - `Connected`: The app authorization is connected to the application,
    #   and is ready to be used.
    # - `ConnectionValidationFailed`: The app authorization received a
    #   validation exception when trying to connect to the application. If
    #   the app authorization is in this state, you should verify the
    #   configured credentials and try to connect the app authorization
    #   again.
    # - `TokenAutoRotationFailed`: AppFabric failed to refresh the access
    #   token. If the app authorization is in this state, you should try to
    #   reconnect the app authorization.
    member status : (AWS::AppFabric::AppAuthorizationStatus | ::String), "status", converter: AWS::AppFabric::Converters::AppAuthorizationStatus, required: true

    # **Required.**
    # The timestamp of when the app authorization was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp of when the app authorization was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The user persona of the app authorization.
    #
    # This field should always be `admin`.
    member persona : (AWS::AppFabric::Persona | ::String), "persona", converter: AWS::AppFabric::Converters::Persona

    # The application URL for the OAuth flow.
    member auth_url : ::String, "authUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppFabric::AppAuthorizationStatus, AppAuthorizationStatus,
    {PendingConnect, "PendingConnect", ""},
    {Connected, "Connected", ""},
    {ConnectionValidationFailed, "ConnectionValidationFailed", ""},
    {TokenAutoRotationFailed, "TokenAutoRotationFailed", ""},
  )

  # Contains a summary of an app authorization.
  class AppAuthorizationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the app authorization.
    member app_authorization_arn : ::String, "appAuthorizationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the app bundle for the app
    # authorization.
    member app_bundle_arn : ::String, "appBundleArn", required: true

    # **Required.**
    # The name of the application.
    member app : ::String, "app", required: true

    # **Required.**
    # Contains information about an application tenant, such as the
    # application display name and identifier.
    member tenant : AWS::AppFabric::Tenant, "tenant", required: true

    # **Required.**
    # The state of the app authorization.
    #
    # The following states are possible:
    #
    # - `PendingConnect`: The initial state of the app authorization. The
    #   app authorization is created but not yet connected.
    # - `Connected`: The app authorization is connected to the application,
    #   and is ready to be used.
    # - `ConnectionValidationFailed`: The app authorization received a
    #   validation exception when trying to connect to the application. If
    #   the app authorization is in this state, you should verify the
    #   configured credentials and try to connect the app authorization
    #   again.
    # - `TokenAutoRotationFailed`: AppFabric failed to refresh the access
    #   token. If the app authorization is in this state, you should try to
    #   reconnect the app authorization.
    member status : (AWS::AppFabric::AppAuthorizationStatus | ::String), "status", converter: AWS::AppFabric::Converters::AppAuthorizationStatus, required: true

    # **Required.**
    # Timestamp for when the app authorization was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Contains information about an app bundle.
  class AppBundle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the app bundle.
    member arn : ::String, "arn", required: true

    # The Amazon Resource Name (ARN) of the Key Management Service (KMS) key
    # used to encrypt the application data.
    member customer_managed_key_arn : ::String, "customerManagedKeyArn"

    define_shape_methods
  end

  # Contains a summary of an app bundle.
  class AppBundleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the app bundle.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Contains information about an audit log destination configuration.
  class AuditLogDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Contains information about an audit log destination.
    member destination : AWS::AppFabric::Destination::Type, "destination", converter: AWS::AppFabric::Destination, required: true

    define_shape_methods
  end

  # Contains information about an audit log processing configuration.
  class AuditLogProcessingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The event schema in which the audit logs need to be formatted.
    member schema : (AWS::AppFabric::Schema | ::String), "schema", converter: AWS::AppFabric::Converters::Schema, required: true

    # **Required.**
    # The format in which the audit logs need to be formatted.
    member format : (AWS::AppFabric::Format | ::String), "format", converter: AWS::AppFabric::Converters::Format, required: true

    define_shape_methods
  end

  # Contains authorization request information, which is required for Amazon
  # Web Services AppFabric to get the OAuth2 access token for an
  # application.
  class AuthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The redirect URL that is specified in the AuthURL and the application
    # client.
    member redirect_uri : ::String, "redirectUri", required: true

    # **Required.**
    # The authorization code returned by the application after permission is
    # granted in the application OAuth page (after clicking on the AuthURL).
    member code : ::String, "code", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " redirect_uri="
      @redirect_uri.inspect(io)
      io << ", code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AppFabric::AuthType, AuthType,
    {Oauth2, "oauth2", ""},
    {ApiKey, "apiKey", ""},
  )

  class BatchGetUserAccessTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", required: true

    # **Required.**
    # The tasks IDs to use for the request.
    member task_id_list : ::Array(::String), "taskIdList", required: true

    define_shape_methods
  end

  class BatchGetUserAccessTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains a list of user access results.
    member user_access_results_list : ::Array(AWS::AppFabric::UserAccessResultItem), "userAccessResultsList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_access_results_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource ID.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The resource type.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request has created a conflict. Check the request parameters and try
  # again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class ConnectAppAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle that contains the app authorization to use for the
    # request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app authorization to use for the request.
    member app_authorization_identifier : ::String, "appAuthorizationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appAuthorizationIdentifier"}

    # Contains OAuth2 authorization information.
    #
    # This is required if the app authorization for the request is
    # configured with an OAuth2 (`oauth2`) authorization type.
    member auth_request : AWS::AppFabric::AuthRequest, "authRequest"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_bundle_identifier="
      @app_bundle_identifier.inspect(io)
      io << ", app_authorization_identifier="
      @app_authorization_identifier.inspect(io)
      io << ", auth_request="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ConnectAppAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a summary of the app authorization.
    member app_authorization_summary : AWS::AppFabric::AppAuthorizationSummary, "appAuthorizationSummary", required: true

    define_shape_methods
  end

  class CreateAppAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The name of the application.
    #
    # Valid values are:
    #
    # - `SLACK`
    # - `ASANA`
    # - `JIRA`
    # - `M365`
    # - `M365AUDITLOGS`
    # - `ZOOM`
    # - `ZENDESK`
    # - `OKTA`
    # - `GOOGLE`
    # - `DROPBOX`
    # - `SMARTSHEET`
    # - `CISCO`
    member app : ::String, "app", required: true

    # **Required.**
    # Contains credentials for the application, such as an API key or OAuth2
    # client ID and secret.
    #
    # Specify credentials that match the authorization type for your
    # request. For example, if the authorization type for your request is
    # OAuth2 (`oauth2`), then you should provide only the OAuth2
    # credentials.
    member credential : AWS::AppFabric::Credential::Type, "credential", converter: AWS::AppFabric::Credential, required: true

    # **Required.**
    # Contains information about an application tenant, such as the
    # application display name and identifier.
    member tenant : AWS::AppFabric::Tenant, "tenant", required: true

    # **Required.**
    # The authorization type for the app authorization.
    member auth_type : (AWS::AppFabric::AuthType | ::String), "authType", converter: AWS::AppFabric::Converters::AuthType, required: true

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Array(AWS::AppFabric::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_bundle_identifier="
      @app_bundle_identifier.inspect(io)
      io << ", app="
      @app.inspect(io)
      io << ", credential="
      io << "[REDACTED]"
      io << ", tenant="
      @tenant.inspect(io)
      io << ", auth_type="
      @auth_type.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateAppAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an app authorization.
    member app_authorization : AWS::AppFabric::AppAuthorization, "appAuthorization", required: true

    define_shape_methods
  end

  class CreateAppBundleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the Key Management Service (KMS) key
    # to use to encrypt the application data. If this is not specified, an
    # Amazon Web Services owned key is used for encryption.
    member customer_managed_key_identifier : ::String, "customerManagedKeyIdentifier"

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Array(AWS::AppFabric::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAppBundleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an app bundle.
    member app_bundle : AWS::AppFabric::AppBundle, "appBundle", required: true

    define_shape_methods
  end

  class CreateIngestionDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion to use for the request.
    member ingestion_identifier : ::String, "ingestionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionIdentifier"}

    # **Required.**
    # Contains information about how ingested data is processed.
    member processing_configuration : AWS::AppFabric::ProcessingConfiguration::Type, "processingConfiguration", converter: AWS::AppFabric::ProcessingConfiguration, required: true

    # **Required.**
    # Contains information about the destination of ingested data.
    member destination_configuration : AWS::AppFabric::DestinationConfiguration::Type, "destinationConfiguration", converter: AWS::AppFabric::DestinationConfiguration, required: true

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Array(AWS::AppFabric::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateIngestionDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an ingestion destination.
    member ingestion_destination : AWS::AppFabric::IngestionDestination, "ingestionDestination", required: true

    define_shape_methods
  end

  class CreateIngestionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The name of the application.
    #
    # Valid values are:
    #
    # - `SLACK`
    # - `ASANA`
    # - `JIRA`
    # - `M365`
    # - `M365AUDITLOGS`
    # - `ZOOM`
    # - `ZENDESK`
    # - `OKTA`
    # - `GOOGLE`
    # - `DROPBOX`
    # - `SMARTSHEET`
    # - `CISCO`
    member app : ::String, "app", required: true

    # **Required.**
    # The ID of the application tenant.
    member tenant_id : ::String, "tenantId", required: true

    # **Required.**
    # The ingestion type.
    member ingestion_type : (AWS::AppFabric::IngestionType | ::String), "ingestionType", converter: AWS::AppFabric::Converters::IngestionType, required: true

    # Specifies a unique, case-sensitive identifier that you provide to
    # ensure the idempotency of the request. This lets you safely retry the
    # request without accidentally performing the same operation a second
    # time. Passing the same value to a later call to an operation requires
    # that you also pass the same value for all other parameters. We
    # recommend that you use a [UUID type of
    # value](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an
    # `IdempotentParameterMismatch` error.
    member client_token : ::String, "clientToken"

    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Array(AWS::AppFabric::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateIngestionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an ingestion.
    member ingestion : AWS::AppFabric::Ingestion, "ingestion", required: true

    define_shape_methods
  end

  # Contains credential information for an application.
  module Credential
    module Readers
      define_variant_readers(
        {as_oauth2_credential, Variants::Oauth2Credential, AWS::AppFabric::Oauth2Credential},
        {as_api_key_credential, Variants::ApiKeyCredential, AWS::AppFabric::ApiKeyCredential},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains OAuth2 client credential information.
      class Oauth2Credential
        getter value : AWS::AppFabric::Oauth2Credential

        def initialize(@value : AWS::AppFabric::Oauth2Credential)
        end

        include Readers
        override_variant_reader(as_oauth2_credential, AWS::AppFabric::Oauth2Credential)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppFabric::Oauth2Credential.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains API key credential information.
      class ApiKeyCredential
        getter value : AWS::AppFabric::ApiKeyCredential

        def initialize(@value : AWS::AppFabric::ApiKeyCredential)
        end

        include Readers
        override_variant_reader(as_api_key_credential, AWS::AppFabric::ApiKeyCredential)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppFabric::ApiKeyCredential.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Oauth2Credential | Variants::ApiKeyCredential | Unknown

    define_variant_factories(
      {oauth2_credential, Oauth2Credential, AWS::AppFabric::Oauth2Credential},
      {api_key_credential, ApiKeyCredential, AWS::AppFabric::ApiKeyCredential},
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
                 when "oauth2Credential" then Variants::Oauth2Credential.new(pull)
                 when "apiKeyCredential" then Variants::ApiKeyCredential.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Credential",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Credential",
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
              in Variants::Oauth2Credential then "oauth2Credential"
              in Variants::ApiKeyCredential then "apiKeyCredential"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppFabric::Credential::Unknown"))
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
        pull.read_array { arr << ::AWS::AppFabric::Credential.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppFabric::Credential.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppFabric::Credential.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppFabric::Credential.to_json(__v, json) } }
        end
      end
    end
  end

  class DeleteAppAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app authorization to use for the request.
    member app_authorization_identifier : ::String, "appAuthorizationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appAuthorizationIdentifier"}

    define_shape_methods
  end

  class DeleteAppAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAppBundleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or Amazon Resource Name (ARN) of the app bundle that needs to
    # be deleted.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    define_shape_methods
  end

  class DeleteAppBundleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIngestionDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion to use for the request.
    member ingestion_identifier : ::String, "ingestionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion destination to use for the request.
    member ingestion_destination_identifier : ::String, "ingestionDestinationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionDestinationIdentifier"}

    define_shape_methods
  end

  class DeleteIngestionDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIngestionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion to use for the request.
    member ingestion_identifier : ::String, "ingestionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionIdentifier"}

    define_shape_methods
  end

  class DeleteIngestionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about an audit log destination.
  module Destination
    module Readers
      define_variant_readers(
        {as_s3_bucket, Variants::S3Bucket, AWS::AppFabric::S3Bucket},
        {as_firehose_stream, Variants::FirehoseStream, AWS::AppFabric::FirehoseStream},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about an Amazon S3 bucket.
      class S3Bucket
        getter value : AWS::AppFabric::S3Bucket

        def initialize(@value : AWS::AppFabric::S3Bucket)
        end

        include Readers
        override_variant_reader(as_s3_bucket, AWS::AppFabric::S3Bucket)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppFabric::S3Bucket.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains information about an Amazon Data Firehose delivery stream.
      class FirehoseStream
        getter value : AWS::AppFabric::FirehoseStream

        def initialize(@value : AWS::AppFabric::FirehoseStream)
        end

        include Readers
        override_variant_reader(as_firehose_stream, AWS::AppFabric::FirehoseStream)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppFabric::FirehoseStream.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3Bucket | Variants::FirehoseStream | Unknown

    define_variant_factories(
      {s3_bucket, S3Bucket, AWS::AppFabric::S3Bucket},
      {firehose_stream, FirehoseStream, AWS::AppFabric::FirehoseStream},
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
                 when "s3Bucket"       then Variants::S3Bucket.new(pull)
                 when "firehoseStream" then Variants::FirehoseStream.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Destination",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Destination",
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
              in Variants::S3Bucket       then "s3Bucket"
              in Variants::FirehoseStream then "firehoseStream"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppFabric::Destination::Unknown"))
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
        pull.read_array { arr << ::AWS::AppFabric::Destination.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppFabric::Destination.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppFabric::Destination.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppFabric::Destination.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about the destination of ingested data.
  module DestinationConfiguration
    module Readers
      define_variant_readers(
        {as_audit_log, Variants::AuditLog, AWS::AppFabric::AuditLogDestinationConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about an audit log destination configuration.
      class AuditLog
        getter value : AWS::AppFabric::AuditLogDestinationConfiguration

        def initialize(@value : AWS::AppFabric::AuditLogDestinationConfiguration)
        end

        include Readers
        override_variant_reader(as_audit_log, AWS::AppFabric::AuditLogDestinationConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppFabric::AuditLogDestinationConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AuditLog | Unknown

    define_variant_factories(
      {audit_log, AuditLog, AWS::AppFabric::AuditLogDestinationConfiguration},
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
                 when "auditLog" then Variants::AuditLog.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DestinationConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DestinationConfiguration",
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
              in Variants::AuditLog then "auditLog"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppFabric::DestinationConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::AppFabric::DestinationConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppFabric::DestinationConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppFabric::DestinationConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppFabric::DestinationConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about an Amazon Data Firehose delivery stream.
  class FirehoseStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon Data Firehose delivery stream.
    member stream_name : ::String, "streamName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppFabric::Format, Format,
    {Json, "json", ""},
    {Parquet, "parquet", ""},
  )

  class GetAppAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app authorization to use for the request.
    member app_authorization_identifier : ::String, "appAuthorizationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appAuthorizationIdentifier"}

    define_shape_methods
  end

  class GetAppAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an app authorization.
    member app_authorization : AWS::AppFabric::AppAuthorization, "appAuthorization", required: true

    define_shape_methods
  end

  class GetAppBundleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    define_shape_methods
  end

  class GetAppBundleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an app bundle.
    member app_bundle : AWS::AppFabric::AppBundle, "appBundle", required: true

    define_shape_methods
  end

  class GetIngestionDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion to use for the request.
    member ingestion_identifier : ::String, "ingestionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion destination to use for the request.
    member ingestion_destination_identifier : ::String, "ingestionDestinationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionDestinationIdentifier"}

    define_shape_methods
  end

  class GetIngestionDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an ingestion destination.
    member ingestion_destination : AWS::AppFabric::IngestionDestination, "ingestionDestination", required: true

    define_shape_methods
  end

  class GetIngestionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion to use for the request.
    member ingestion_identifier : ::String, "ingestionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionIdentifier"}

    define_shape_methods
  end

  class GetIngestionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an ingestion.
    member ingestion : AWS::AppFabric::Ingestion, "ingestion", required: true

    define_shape_methods
  end

  # Contains information about an ingestion.
  class Ingestion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ingestion.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the app bundle for the ingestion.
    member app_bundle_arn : ::String, "appBundleArn", required: true

    # **Required.**
    # The name of the application.
    member app : ::String, "app", required: true

    # **Required.**
    # The ID of the application tenant.
    member tenant_id : ::String, "tenantId", required: true

    # **Required.**
    # The timestamp of when the ingestion was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp of when the ingestion was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The status of the ingestion.
    member state : (AWS::AppFabric::IngestionState | ::String), "state", converter: AWS::AppFabric::Converters::IngestionState, required: true

    # **Required.**
    # The type of the ingestion.
    member ingestion_type : (AWS::AppFabric::IngestionType | ::String), "ingestionType", converter: AWS::AppFabric::Converters::IngestionType, required: true

    define_shape_methods
  end

  # Contains information about an ingestion destination.
  class IngestionDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ingestion destination.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the ingestion.
    member ingestion_arn : ::String, "ingestionArn", required: true

    # **Required.**
    # Contains information about how ingested data is processed.
    member processing_configuration : AWS::AppFabric::ProcessingConfiguration::Type, "processingConfiguration", converter: AWS::AppFabric::ProcessingConfiguration, required: true

    # **Required.**
    # Contains information about the destination of ingested data.
    member destination_configuration : AWS::AppFabric::DestinationConfiguration::Type, "destinationConfiguration", converter: AWS::AppFabric::DestinationConfiguration, required: true

    # The state of the ingestion destination.
    #
    # The following states are possible:
    #
    # - `Active`: The ingestion destination is active and is ready to be
    #   used.
    # - `Failed`: The ingestion destination has failed. If the ingestion
    #   destination is in this state, you should verify the ingestion
    #   destination configuration and try again.
    member status : (AWS::AppFabric::IngestionDestinationStatus | ::String), "status", converter: AWS::AppFabric::Converters::IngestionDestinationStatus

    # The reason for the current status of the ingestion destination.
    #
    # Only present when the `status` of ingestion destination is `Failed`.
    member status_reason : ::String, "statusReason"

    # The timestamp of when the ingestion destination was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of when the ingestion destination was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppFabric::IngestionDestinationStatus, IngestionDestinationStatus,
    {Active, "Active", ""},
    {Failed, "Failed", ""},
  )

  # Contains a summary of an ingestion destination.
  class IngestionDestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ingestion destination.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppFabric::IngestionState, IngestionState,
    {Enabled, "enabled", ""},
    {Disabled, "disabled", ""},
  )

  # Contains a summary of an ingestion.
  class IngestionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the ingestion.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the application.
    member app : ::String, "app", required: true

    # **Required.**
    # The ID of the application tenant.
    member tenant_id : ::String, "tenantId", required: true

    # **Required.**
    # The status of the ingestion.
    member state : (AWS::AppFabric::IngestionState | ::String), "state", converter: AWS::AppFabric::Converters::IngestionState, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppFabric::IngestionType, IngestionType,
    {AuditLog, "auditLog", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The period of time after which you should retry your request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request processing has failed because of an unknown error,
  # exception, or failure with an internal server.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  class ListAppAuthorizationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAppAuthorizationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a list of app authorization summaries.
    member app_authorization_summary_list : ::Array(AWS::AppFabric::AppAuthorizationSummary), "appAuthorizationSummaryList", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAppBundlesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAppBundlesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a list of app bundle summaries.
    member app_bundle_summary_list : ::Array(AWS::AppFabric::AppBundleSummary), "appBundleSummaryList", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIngestionDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion to use for the request.
    member ingestion_identifier : ::String, "ingestionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionIdentifier"}

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListIngestionDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a list of ingestion destination summaries.
    member ingestion_destinations : ::Array(AWS::AppFabric::IngestionDestinationSummary), "ingestionDestinations", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIngestionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # The maximum number of results that are returned per call. You can use
    # `nextToken` to obtain further pages of results.
    #
    # This is only an upper limit. The actual number of results returned per
    # call might be fewer than the specified maximum.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListIngestionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains a list of ingestion summaries.
    member ingestions : ::Array(AWS::AppFabric::IngestionSummary), "ingestions", required: true

    # If `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    # Keep all other arguments unchanged. Each pagination token expires
    # after 24 hours. Using an expired pagination token will return an *HTTP
    # 400 InvalidToken error*.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want to
    # retrieve tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of the key-value pairs for the tag or tags assigned to the
    # specified resource.
    member tags : ::Array(AWS::AppFabric::Tag), "tags"

    define_shape_methods
  end

  # Contains OAuth2 client credential information.
  class Oauth2Credential
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The client ID of the client application.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The client secret of the client application.
    member client_secret : ::String, "clientSecret", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AppFabric::Persona, Persona,
    {Admin, "admin", ""},
    {Enduser, "endUser", ""},
  )

  # Contains information about how ingested data is processed.
  module ProcessingConfiguration
    module Readers
      define_variant_readers(
        {as_audit_log, Variants::AuditLog, AWS::AppFabric::AuditLogProcessingConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains information about an audit log processing configuration.
      class AuditLog
        getter value : AWS::AppFabric::AuditLogProcessingConfiguration

        def initialize(@value : AWS::AppFabric::AuditLogProcessingConfiguration)
        end

        include Readers
        override_variant_reader(as_audit_log, AWS::AppFabric::AuditLogProcessingConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppFabric::AuditLogProcessingConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AuditLog | Unknown

    define_variant_factories(
      {audit_log, AuditLog, AWS::AppFabric::AuditLogProcessingConfiguration},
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
                 when "auditLog" then Variants::AuditLog.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ProcessingConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ProcessingConfiguration",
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
              in Variants::AuditLog then "auditLog"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppFabric::ProcessingConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::AppFabric::ProcessingConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppFabric::ProcessingConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppFabric::ProcessingConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppFabric::ProcessingConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource ID.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The resource type.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AppFabric::ResultStatus, ResultStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Expired, "EXPIRED", ""},
  )

  # Contains information about an Amazon S3 bucket.
  class S3Bucket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket.
    member bucket_name : ::String, "bucketName", required: true

    # The object key to use.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppFabric::Schema, Schema,
    {Ocsf, "ocsf", ""},
    {Raw, "raw", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource ID.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The resource type.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The code of the service.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The code for the quota exceeded.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request exceeds a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class StartIngestionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion to use for the request.
    member ingestion_identifier : ::String, "ingestionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    define_shape_methods
  end

  class StartIngestionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class StartUserAccessTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", required: true

    # **Required.**
    # The email address of the target user.
    member email : ::String, "email", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_bundle_identifier="
      @app_bundle_identifier.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartUserAccessTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains a list of user access task information.
    member user_access_tasks_list : ::Array(AWS::AppFabric::UserAccessTaskItem), "userAccessTasksList"

    define_shape_methods
  end

  class StopIngestionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion to use for the request.
    member ingestion_identifier : ::String, "ingestionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    define_shape_methods
  end

  class StopIngestionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The key or keys of the key-value pairs for the tag or tags assigned to a
  # resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Tag key.
    member key : ::String, "key", required: true

    # **Required.**
    # Tag value.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A map of the key-value pairs of the tag or tags to assign to the
    # resource.
    member tags : ::Array(AWS::AppFabric::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about an error returned from a user access task.
  class TaskError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code of the error.
    member error_code : ::String, "errorCode"

    # The message of the error.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  # Contains information about an application tenant.
  class Tenant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application tenant.
    member tenant_identifier : ::String, "tenantIdentifier", required: true

    # **Required.**
    # The display name of the tenant.
    member tenant_display_name : ::String, "tenantDisplayName", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "message"

    # The code of the service.
    member service_code : ::String, "serviceCode"

    # The code for the quota exceeded.
    member quota_code : ::String, "quotaCode"

    # The period of time after which you should retry your request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request rate exceeds the limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the key-value pairs for the tag or tags you want to remove
    # from the specified resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAppAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app authorization to use for the request.
    member app_authorization_identifier : ::String, "appAuthorizationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appAuthorizationIdentifier"}

    # Contains credentials for the application, such as an API key or OAuth2
    # client ID and secret.
    #
    # Specify credentials that match the authorization type of the app
    # authorization to update. For example, if the authorization type of the
    # app authorization is OAuth2 (`oauth2`), then you should provide only
    # the OAuth2 credentials.
    member credential : AWS::AppFabric::Credential::Type, "credential", converter: AWS::AppFabric::Credential

    # Contains information about an application tenant, such as the
    # application display name and identifier.
    member tenant : AWS::AppFabric::Tenant, "tenant"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_bundle_identifier="
      @app_bundle_identifier.inspect(io)
      io << ", app_authorization_identifier="
      @app_authorization_identifier.inspect(io)
      io << ", credential="
      io << "[REDACTED]"
      io << ", tenant="
      @tenant.inspect(io)
      io << ">"
    end
  end

  class UpdateAppAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an app authorization.
    member app_authorization : AWS::AppFabric::AppAuthorization, "appAuthorization", required: true

    define_shape_methods
  end

  class UpdateIngestionDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the app bundle to use for the request.
    member app_bundle_identifier : ::String, "appBundleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "appBundleIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion to use for the request.
    member ingestion_identifier : ::String, "ingestionIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionIdentifier"}

    # **Required.**
    # The Amazon Resource Name (ARN) or Universal Unique Identifier (UUID)
    # of the ingestion destination to use for the request.
    member ingestion_destination_identifier : ::String, "ingestionDestinationIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ingestionDestinationIdentifier"}

    # **Required.**
    # Contains information about the destination of ingested data.
    member destination_configuration : AWS::AppFabric::DestinationConfiguration::Type, "destinationConfiguration", converter: AWS::AppFabric::DestinationConfiguration, required: true

    define_shape_methods
  end

  class UpdateIngestionDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an ingestion destination.
    member ingestion_destination : AWS::AppFabric::IngestionDestination, "ingestionDestination", required: true

    define_shape_methods
  end

  # Contains information about a user's access to an application.
  class UserAccessResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the application.
    member app : ::String, "app"

    # The ID of the application tenant.
    member tenant_id : ::String, "tenantId"

    # The display name of the tenant.
    member tenant_display_name : ::String, "tenantDisplayName"

    # The unique ID of the task.
    member task_id : ::String, "taskId"

    # The status of the user access result item.
    #
    # The following states are possible:
    #
    # - `IN_PROGRESS`: The user access task is in progress.
    # - `COMPLETED`: The user access task completed successfully.
    # - `FAILED`: The user access task failed.
    # - `EXPIRED`: The user access task expired.
    member result_status : (AWS::AppFabric::ResultStatus | ::String), "resultStatus", converter: AWS::AppFabric::Converters::ResultStatus

    # The email address of the target user.
    member email : ::String, "email"

    # The unique ID of user.
    member user_id : ::String, "userId"

    # The full name of the user.
    member user_full_name : ::String, "userFullName"

    # The first name of the user.
    member user_first_name : ::String, "userFirstName"

    # The last name of the user.
    member user_last_name : ::String, "userLastName"

    # The status of the user returned by the application.
    member user_status : ::String, "userStatus"

    # Contains information about an error returned from a user access task.
    member task_error : AWS::AppFabric::TaskError, "taskError"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app="
      @app.inspect(io)
      io << ", tenant_id="
      @tenant_id.inspect(io)
      io << ", tenant_display_name="
      @tenant_display_name.inspect(io)
      io << ", task_id="
      @task_id.inspect(io)
      io << ", result_status="
      @result_status.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", user_id="
      io << "[REDACTED]"
      io << ", user_full_name="
      io << "[REDACTED]"
      io << ", user_first_name="
      io << "[REDACTED]"
      io << ", user_last_name="
      io << "[REDACTED]"
      io << ", user_status="
      @user_status.inspect(io)
      io << ", task_error="
      @task_error.inspect(io)
      io << ">"
    end
  end

  # Contains information about a user access task.
  class UserAccessTaskItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the application.
    member app : ::String, "app", required: true

    # **Required.**
    # The ID of the application tenant.
    member tenant_id : ::String, "tenantId", required: true

    # The unique ID of the task.
    member task_id : ::String, "taskId"

    # Error from the task, if any.
    member error : AWS::AppFabric::TaskError, "error"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason for the exception.
    member reason : (AWS::AppFabric::ValidationExceptionReason | ::String), "reason", converter: AWS::AppFabric::Converters::ValidationExceptionReason

    # The field list.
    member field_list : ::Array(AWS::AppFabric::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request has invalid or missing parameters.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The input failed to meet the constraints specified by the Amazon Web
  # Services service in a specified field.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name where the invalid entry was detected.
    member name : ::String, "name", required: true

    # **Required.**
    # A message about the validation exception.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AppFabric::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )
end
