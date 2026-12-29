require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AccountAccessRuntime
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You are authenticated but not authorized to perform the requested
  # action, such as assuming a role that you aren't entitled to. This error
  # returns an HTTP 403 status code.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Describes a role that you can access, including the Amazon Web Services
  # account that contains the role and the role's ARN.
  class AccessDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The 12-digit identifier of the Amazon Web Services account that
    # contains the role.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the role that you can access.
    member role_arn : ::String, "roleArn", required: true

    # The display name of the Amazon Web Services account, if available.
    # This value can be absent when the account name can't be resolved.
    member account_name : ::String, "accountName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AccountAccessRuntime::AccessType, AccessType,
    {ProgrammaticAccess, "PROGRAMMATIC_ACCESS", ""},
  )

  # The temporary credentials returned for a role. Only one member is set,
  # depending on the type of access that you requested.
  module CredentialsDetails
    module Readers
      define_variant_readers(
        {as_programmatic_access, Variants::ProgrammaticAccess, AWS::AccountAccessRuntime::ProgrammaticAccessDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The access key credentials returned for programmatic access with the
      # CLI or an Amazon Web Services SDK.
      class ProgrammaticAccess
        getter value : AWS::AccountAccessRuntime::ProgrammaticAccessDetails

        def initialize(@value : AWS::AccountAccessRuntime::ProgrammaticAccessDetails)
        end

        include Readers
        override_variant_reader(as_programmatic_access, AWS::AccountAccessRuntime::ProgrammaticAccessDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AccountAccessRuntime::ProgrammaticAccessDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ProgrammaticAccess | Unknown

    define_variant_factories(
      {programmatic_access, ProgrammaticAccess, AWS::AccountAccessRuntime::ProgrammaticAccessDetails},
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
                 when "programmaticAccess" then Variants::ProgrammaticAccess.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CredentialsDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CredentialsDetails",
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
              in Variants::ProgrammaticAccess then "programmaticAccess"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AccountAccessRuntime::CredentialsDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::AccountAccessRuntime::CredentialsDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AccountAccessRuntime::CredentialsDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AccountAccessRuntime::CredentialsDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AccountAccessRuntime::CredentialsDetails.to_json(__v, json) } }
        end
      end
    end
  end

  class GetRoleCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the tenant that the request applies to. A tenant ID
    # begins with `aa-` and is 3 to 24 characters long. It can contain
    # lowercase letters, numbers, and hyphens.
    member tenant_id : ::String, "tenantId", ignore_serialize: true, required: true, http: {location: :query, wire: "tenantId"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the role to retrieve credentials
    # for. You must be entitled to assume this role.
    member role_arn : ::String, "roleArn", ignore_serialize: true, required: true, http: {location: :query, wire: "roleArn"}

    # **Required.**
    # The type of access to request for the role. Specify
    # `PROGRAMMATIC_ACCESS` to receive access key credentials for use with
    # the CLI or an Amazon Web Services SDK.
    member access_type : (AWS::AccountAccessRuntime::AccessType | ::String), "accessType", converter: AWS::AccountAccessRuntime::Converters::AccessType, ignore_serialize: true, required: true, http: {location: :query, wire: "accessType"}

    # An optional name for the role session. The name can be 2 to 64
    # characters and can contain alphanumeric characters and the following
    # symbols: plus (+), equal (=), comma (,), period (.), at (@), and
    # hyphen (-). The session name appears in CloudTrail logs for the
    # assumed role session.
    member session_name : ::String, "sessionName", ignore_serialize: true, http: {location: :query, wire: "sessionName"}

    # The duration, in seconds, that the returned credentials remain valid.
    # If you don't specify a value, the service uses the default session
    # duration. The maximum value can't exceed the maximum session duration
    # configured for the role.
    member session_duration : ::Int32, "sessionDuration", ignore_serialize: true, http: {location: :query, wire: "sessionDuration"}

    define_shape_methods
  end

  class GetRoleCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The temporary credentials that the service returns for the requested
    # role.
    member credentials_details : AWS::AccountAccessRuntime::CredentialsDetails::Type, "credentialsDetails", converter: AWS::AccountAccessRuntime::CredentialsDetails

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " credentials_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred. Retry the request. If the problem
  # persists, contact Amazon Web Services Support. This error returns an
  # HTTP 500 status code.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListRolesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the tenant whose roles you want to list. A tenant ID
    # begins with `aa-` and is 3 to 24 characters long. It can contain
    # lowercase letters, numbers, and hyphens.
    member tenant_id : ::String, "tenantId", ignore_serialize: true, required: true, http: {location: :query, wire: "tenantId"}

    # The maximum number of roles to return in a single response. If more
    # roles are available than the specified value, the response includes a
    # `nextToken` value that you can use to retrieve the next page of
    # results. If you don't specify a value, the service uses a default page
    # size.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from a previous `ListRoles` response. Use it to
    # retrieve the next page of results. Omit this parameter on the first
    # call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRolesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of roles that you can access in the tenant. Each entry
    # describes an Amazon Web Services account and a role.
    member roles : ::Array(AWS::AccountAccessRuntime::AccessDetails), "roles", required: true

    # The pagination token to include in a subsequent `ListRoles` request to
    # retrieve the next page of results. This value is absent when there are
    # no more results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A set of temporary Amazon Web Services credentials for programmatic
  # access. Treat these values as sensitive.
  class ProgrammaticAccessDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access key ID for the temporary credentials.
    member access_key_id : ::String, "accessKeyId", required: true

    # **Required.**
    # The secret access key for the temporary credentials. Treat this value
    # as a secret.
    member secret_access_key : ::String, "secretAccessKey", required: true

    # **Required.**
    # The session token that you must include along with the access key ID
    # and secret access key when you make requests with the temporary
    # credentials.
    member session_token : ::String, "sessionToken", required: true

    # **Required.**
    # The date and time when the temporary credentials expire, after which
    # they can no longer be used.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " access_key_id="
      io << "[REDACTED]"
      io << ", secret_access_key="
      io << "[REDACTED]"
      io << ", session_token="
      io << "[REDACTED]"
      io << ", expires_at="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request rate exceeded the allowed limit. Reduce your request rate,
  # and then retry the request. This error returns an HTTP 429 status code.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The bearer token is missing, invalid, or expired. Obtain a new token,
  # and then retry the request. This error returns an HTTP 401 status code.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is missing a required parameter, or a parameter value
  # doesn't satisfy its constraints, such as its length or pattern. Correct
  # the input, and then retry the request. This error returns an HTTP 400
  # status code.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
