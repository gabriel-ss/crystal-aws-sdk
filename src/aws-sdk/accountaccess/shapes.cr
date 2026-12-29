require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AccountAccess
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  struct AlreadyCreatedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource you are trying to create already exists. To retrieve the
  # existing resource, use the corresponding Get operation.
  class AlreadyCreatedException < ServiceError
    json_error AlreadyCreatedExceptionPayload, message: message, message_key: "message"
  end

  # Contains summary information about an account access manager
  # application.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application.
    member application_arn : ::String, "applicationArn", required: true

    # **Required.**
    # The date and time when the application was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the application was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The tenant identifier associated with the application.
    member tenant_id : ::String, "tenantId"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the identity source for the application. The identity source
    # defines the IAM Identity Center instance that provides principals for
    # entitlements.
    member identity_source : AWS::AccountAccess::IdentitySource::Type, "identitySource", converter: AWS::AccountAccess::IdentitySource, required: true

    # Specifies the tags to assign to the application.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created application.
    member application_arn : ::String, "applicationArn", required: true

    define_shape_methods
  end

  class CreateEntitlementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the application to create the entitlement for.
    member application_arn : ::String, "applicationArn", required: true

    # **Required.**
    # Specifies the entitlement configuration, including the principal and
    # the IAM role to grant access to.
    member entitlement : AWS::AccountAccess::Entitlement::Type, "entitlement", converter: AWS::AccountAccess::Entitlement, required: true

    define_shape_methods
  end

  class CreateEntitlementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the created entitlement.
    member entitlement_id : ::String, "entitlementId", required: true

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the application to delete.
    member application_arn : ::String, "applicationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationArn"}

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEntitlementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the application that the entitlement belongs to.
    member application_arn : ::String, "applicationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "applicationArn"}

    # **Required.**
    # Specifies the unique identifier of the entitlement to delete.
    member entitlement_id : ::String, "entitlementId", ignore_serialize: true, required: true, http: {location: :label, wire: "entitlementId"}

    define_shape_methods
  end

  class DeleteEntitlementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies the entitlement configuration for an account access manager
  # application, defining which principal can assume which IAM role.
  module Entitlement
    module Readers
      define_variant_readers(
        {as_principal_role, Variants::PrincipalRole, AWS::AccountAccess::PrincipalRoleEntitlement},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The principal-to-role mapping for the entitlement.
      class PrincipalRole
        getter value : AWS::AccountAccess::PrincipalRoleEntitlement

        def initialize(@value : AWS::AccountAccess::PrincipalRoleEntitlement)
        end

        include Readers
        override_variant_reader(as_principal_role, AWS::AccountAccess::PrincipalRoleEntitlement)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AccountAccess::PrincipalRoleEntitlement.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PrincipalRole | Unknown

    define_variant_factories(
      {principal_role, PrincipalRole, AWS::AccountAccess::PrincipalRoleEntitlement},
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
                 when "principalRole" then Variants::PrincipalRole.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Entitlement",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Entitlement",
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
              in Variants::PrincipalRole then "principalRole"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AccountAccess::Entitlement::Unknown"))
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
        pull.read_array { arr << ::AWS::AccountAccess::Entitlement.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AccountAccess::Entitlement.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AccountAccess::Entitlement.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AccountAccess::Entitlement.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains detailed information about an entitlement, including the
  # principal, IAM role, and target account.
  module EntitlementDetails
    module Readers
      define_variant_readers(
        {as_principal_role, Variants::PrincipalRole, AWS::AccountAccess::PrincipalRoleEntitlementDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The principal-to-role mapping details for the entitlement, including
      # the target account.
      class PrincipalRole
        getter value : AWS::AccountAccess::PrincipalRoleEntitlementDetails

        def initialize(@value : AWS::AccountAccess::PrincipalRoleEntitlementDetails)
        end

        include Readers
        override_variant_reader(as_principal_role, AWS::AccountAccess::PrincipalRoleEntitlementDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AccountAccess::PrincipalRoleEntitlementDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PrincipalRole | Unknown

    define_variant_factories(
      {principal_role, PrincipalRole, AWS::AccountAccess::PrincipalRoleEntitlementDetails},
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
                 when "principalRole" then Variants::PrincipalRole.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EntitlementDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EntitlementDetails",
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
              in Variants::PrincipalRole then "principalRole"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AccountAccess::EntitlementDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::AccountAccess::EntitlementDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AccountAccess::EntitlementDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AccountAccess::EntitlementDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AccountAccess::EntitlementDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies filter criteria for listing entitlements.
  class EntitlementFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The principal-to-role filter criteria for narrowing entitlement
    # results.
    member principal_role : AWS::AccountAccess::PrincipalRoleEntitlementFilter, "principalRole"

    define_shape_methods
  end

  # Contains summary information about an entitlement.
  module EntitlementSummary
    module Readers
      define_variant_readers(
        {as_principal_role, Variants::PrincipalRole, AWS::AccountAccess::PrincipalRoleEntitlementSummary},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The principal-to-role mapping summary for the entitlement.
      class PrincipalRole
        getter value : AWS::AccountAccess::PrincipalRoleEntitlementSummary

        def initialize(@value : AWS::AccountAccess::PrincipalRoleEntitlementSummary)
        end

        include Readers
        override_variant_reader(as_principal_role, AWS::AccountAccess::PrincipalRoleEntitlementSummary)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AccountAccess::PrincipalRoleEntitlementSummary.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PrincipalRole | Unknown

    define_variant_factories(
      {principal_role, PrincipalRole, AWS::AccountAccess::PrincipalRoleEntitlementSummary},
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
                 when "principalRole" then Variants::PrincipalRole.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EntitlementSummary",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EntitlementSummary",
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
              in Variants::PrincipalRole then "principalRole"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AccountAccess::EntitlementSummary::Unknown"))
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
        pull.read_array { arr << ::AWS::AccountAccess::EntitlementSummary.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AccountAccess::EntitlementSummary.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AccountAccess::EntitlementSummary.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AccountAccess::EntitlementSummary.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about an entitlement in a list result.
  class EntitlementsListMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the entitlement.
    member entitlement_id : ::String, "entitlementId", required: true

    # **Required.**
    # The summary information for the entitlement.
    member entitlement : AWS::AccountAccess::EntitlementSummary::Type, "entitlement", converter: AWS::AccountAccess::EntitlementSummary, required: true

    # **Required.**
    # The date and time when the entitlement was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AccountAccess::ErrorCode, ErrorCode,
    {AuthorizationError, "AUTHORIZATION_ERROR", ""},
    {ResourceNotFoundError, "RESOURCE_NOT_FOUND_ERROR", ""},
    {ServiceQuotaExceededError, "SERVICE_QUOTA_EXCEEDED_ERROR", ""},
    {InternalServiceError, "INTERNAL_SERVICE_ERROR", ""},
  )

  # Contains information about an error that occurred during application
  # processing.
  class ErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code that identifies the type of error.
    member code : (AWS::AccountAccess::ErrorCode | ::String), "code", converter: AWS::AccountAccess::Converters::ErrorCode, required: true

    # **Required.**
    # A human-readable message that describes the error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the application to retrieve.
    member application_arn : ::String, "applicationArn", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationArn"}

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identity source details for the application, including the IAM
    # Identity Center instance configuration.
    member identity_source : AWS::AccountAccess::IdentitySourceDetails::Type, "identitySource", converter: AWS::AccountAccess::IdentitySourceDetails, required: true

    # **Required.**
    # The current status of the application.
    member status : (AWS::AccountAccess::Status | ::String), "status", converter: AWS::AccountAccess::Converters::Status, required: true

    # **Required.**
    # The date and time when the application was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the application was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The tenant identifier associated with the application.
    member tenant_id : ::String, "tenantId"

    # The tags associated with the application.
    member tags : ::Hash(::String, ::String), "tags"

    # The error details if the application is in a failed state.
    member error : AWS::AccountAccess::ErrorDetails, "error"

    define_shape_methods
  end

  class GetEntitlementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the application that the entitlement belongs to.
    member application_arn : ::String, "applicationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "applicationArn"}

    # **Required.**
    # Specifies the unique identifier of the entitlement to retrieve.
    member entitlement_id : ::String, "entitlementId", ignore_serialize: true, required: true, http: {location: :label, wire: "entitlementId"}

    define_shape_methods
  end

  class GetEntitlementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the application that the entitlement belongs to.
    member application_arn : ::String, "applicationArn", required: true

    # **Required.**
    # The unique identifier of the entitlement.
    member entitlement_id : ::String, "entitlementId", required: true

    # **Required.**
    # The entitlement details, including the principal, IAM role, and target
    # account.
    member entitlement : AWS::AccountAccess::EntitlementDetails::Type, "entitlement", converter: AWS::AccountAccess::EntitlementDetails, required: true

    # **Required.**
    # The date and time when the entitlement was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Specifies the IAM Identity Center instance to use as the identity source
  # for an application.
  class IdentityCenter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM Identity Center instance.
    member instance_arn : ::String, "instanceArn", required: true

    define_shape_methods
  end

  # Contains detailed information about the IAM Identity Center
  # configuration for an application.
  class IdentityCenterDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance.
    member instance_arn : ::String, "instanceArn", required: true

    # The ARN of the IAM Identity Center application created for this
    # account access manager application.
    member application_arn : ::String, "applicationArn"

    define_shape_methods
  end

  # Identifies a user or group from IAM Identity Center.
  module IdentityCenterPrincipal
    module Readers
      define_variant_readers(
        {as_user_id, Variants::UserId, ::String},
        {as_group_id, Variants::GroupId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The unique identifier of a user in IAM Identity Center.
      class UserId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_user_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The unique identifier of a group in IAM Identity Center.
      class GroupId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_group_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::UserId | Variants::GroupId | Unknown

    define_variant_factories(
      {user_id, UserId, ::String},
      {group_id, GroupId, ::String},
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
                 when "userId"  then Variants::UserId.new(pull)
                 when "groupId" then Variants::GroupId.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentityCenterPrincipal",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentityCenterPrincipal",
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
              in Variants::UserId  then "userId"
              in Variants::GroupId then "groupId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AccountAccess::IdentityCenterPrincipal::Unknown"))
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
        pull.read_array { arr << ::AWS::AccountAccess::IdentityCenterPrincipal.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AccountAccess::IdentityCenterPrincipal.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AccountAccess::IdentityCenterPrincipal.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AccountAccess::IdentityCenterPrincipal.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies filter criteria for an IAM Identity Center principal.
  module IdentityCenterPrincipalFilter
    module Readers
      define_variant_readers(
        {as_user_id, Variants::UserId, ::String},
        {as_group_id, Variants::GroupId, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The unique identifier of a user in IAM Identity Center to filter by.
      class UserId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_user_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The unique identifier of a group in IAM Identity Center to filter by.
      class GroupId
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_group_id, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::UserId | Variants::GroupId | Unknown

    define_variant_factories(
      {user_id, UserId, ::String},
      {group_id, GroupId, ::String},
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
                 when "userId"  then Variants::UserId.new(pull)
                 when "groupId" then Variants::GroupId.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentityCenterPrincipalFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentityCenterPrincipalFilter",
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
              in Variants::UserId  then "userId"
              in Variants::GroupId then "groupId"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AccountAccess::IdentityCenterPrincipalFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::AccountAccess::IdentityCenterPrincipalFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AccountAccess::IdentityCenterPrincipalFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AccountAccess::IdentityCenterPrincipalFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AccountAccess::IdentityCenterPrincipalFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies the identity source for an account access manager application.
  module IdentitySource
    module Readers
      define_variant_readers(
        {as_identity_center, Variants::IdentityCenter, AWS::AccountAccess::IdentityCenter},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The IAM Identity Center instance to use as the identity source.
      class IdentityCenter
        getter value : AWS::AccountAccess::IdentityCenter

        def initialize(@value : AWS::AccountAccess::IdentityCenter)
        end

        include Readers
        override_variant_reader(as_identity_center, AWS::AccountAccess::IdentityCenter)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AccountAccess::IdentityCenter.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IdentityCenter | Unknown

    define_variant_factories(
      {identity_center, IdentityCenter, AWS::AccountAccess::IdentityCenter},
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
                 when "identityCenter" then Variants::IdentityCenter.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentitySource",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentitySource",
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
              in Variants::IdentityCenter then "identityCenter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AccountAccess::IdentitySource::Unknown"))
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
        pull.read_array { arr << ::AWS::AccountAccess::IdentitySource.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AccountAccess::IdentitySource.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AccountAccess::IdentitySource.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AccountAccess::IdentitySource.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains detailed information about the identity source for an
  # application.
  module IdentitySourceDetails
    module Readers
      define_variant_readers(
        {as_identity_center, Variants::IdentityCenter, AWS::AccountAccess::IdentityCenterDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The IAM Identity Center configuration details for the identity source.
      class IdentityCenter
        getter value : AWS::AccountAccess::IdentityCenterDetails

        def initialize(@value : AWS::AccountAccess::IdentityCenterDetails)
        end

        include Readers
        override_variant_reader(as_identity_center, AWS::AccountAccess::IdentityCenterDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AccountAccess::IdentityCenterDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IdentityCenter | Unknown

    define_variant_factories(
      {identity_center, IdentityCenter, AWS::AccountAccess::IdentityCenterDetails},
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
                 when "identityCenter" then Variants::IdentityCenter.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentitySourceDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentitySourceDetails",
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
              in Variants::IdentityCenter then "identityCenter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AccountAccess::IdentitySourceDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::AccountAccess::IdentitySourceDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AccountAccess::IdentitySourceDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AccountAccess::IdentitySourceDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AccountAccess::IdentitySourceDetails.to_json(__v, json) } }
        end
      end
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal service error occurred. Try your request again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    # Specifies the pagination token from a previous call to retrieve the
    # next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of applications.
    member applications : ::Array(AWS::AccountAccess::ApplicationSummary), "applications", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next set of results. This value is null when there are no more results
    # to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEntitlementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the application to list entitlements for.
    member application_arn : ::String, "applicationArn", required: true

    # **Required.**
    # Specifies filter criteria to narrow the entitlements returned. You can
    # filter by principal, IAM role, or account.
    member filter : AWS::AccountAccess::EntitlementFilter, "filter", required: true

    # Specifies the pagination token from a previous call to retrieve the
    # next set of results.
    member next_token : ::String, "nextToken"

    # Specifies the maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListEntitlementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of entitlements for the specified application.
    member entitlements : ::Array(AWS::AccountAccess::EntitlementsListMember), "entitlements", required: true

    # The pagination token to use in a subsequent request to retrieve the
    # next set of results. This value is null when there are no more results
    # to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the resource to list tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Identifies a principal (user or group) that can be granted entitlements.
  module Principal
    module Readers
      define_variant_readers(
        {as_identity_center, Variants::IdentityCenter, AWS::AccountAccess::IdentityCenterPrincipal::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The IAM Identity Center principal (user or group).
      class IdentityCenter
        getter value : AWS::AccountAccess::IdentityCenterPrincipal::Type

        def initialize(@value : AWS::AccountAccess::IdentityCenterPrincipal::Type)
        end

        include Readers
        override_variant_reader(as_identity_center, AWS::AccountAccess::IdentityCenterPrincipal::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AccountAccess::IdentityCenterPrincipal.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::AccountAccess::IdentityCenterPrincipal.to_json(value, json)
        end
      end
    end

    alias Type = Variants::IdentityCenter | Unknown

    define_variant_factories(
      {identity_center, IdentityCenter, AWS::AccountAccess::IdentityCenterPrincipal::Type},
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
                 when "identityCenter" then Variants::IdentityCenter.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Principal",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Principal",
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
              in Variants::IdentityCenter then "identityCenter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AccountAccess::Principal::Unknown"))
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
        pull.read_array { arr << ::AWS::AccountAccess::Principal.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AccountAccess::Principal.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AccountAccess::Principal.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AccountAccess::Principal.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies filter criteria for a principal.
  module PrincipalFilter
    module Readers
      define_variant_readers(
        {as_identity_center, Variants::IdentityCenter, AWS::AccountAccess::IdentityCenterPrincipalFilter::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The IAM Identity Center principal filter criteria.
      class IdentityCenter
        getter value : AWS::AccountAccess::IdentityCenterPrincipalFilter::Type

        def initialize(@value : AWS::AccountAccess::IdentityCenterPrincipalFilter::Type)
        end

        include Readers
        override_variant_reader(as_identity_center, AWS::AccountAccess::IdentityCenterPrincipalFilter::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AccountAccess::IdentityCenterPrincipalFilter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::AccountAccess::IdentityCenterPrincipalFilter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::IdentityCenter | Unknown

    define_variant_factories(
      {identity_center, IdentityCenter, AWS::AccountAccess::IdentityCenterPrincipalFilter::Type},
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
                 when "identityCenter" then Variants::IdentityCenter.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrincipalFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrincipalFilter",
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
              in Variants::IdentityCenter then "identityCenter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AccountAccess::PrincipalFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::AccountAccess::PrincipalFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AccountAccess::PrincipalFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AccountAccess::PrincipalFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AccountAccess::PrincipalFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies a principal-to-role entitlement that grants an IAM Identity
  # Center principal permission to assume an IAM role.
  class PrincipalRoleEntitlement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The principal (user or group) that is granted access to assume the IAM
    # role.
    member principal : AWS::AccountAccess::Principal::Type, "principal", converter: AWS::AccountAccess::Principal, required: true

    # **Required.**
    # The ARN of the IAM role that the principal can assume.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # Contains detailed information about a principal-to-role entitlement,
  # including the target account.
  class PrincipalRoleEntitlementDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The principal (user or group) that is granted access to assume the IAM
    # role.
    member principal : AWS::AccountAccess::Principal::Type, "principal", converter: AWS::AccountAccess::Principal, required: true

    # **Required.**
    # The ARN of the IAM role that the principal can assume.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The 12-digit Amazon Web Services account ID where the IAM role
    # resides.
    member account : ::String, "account", required: true

    # The friendly name of the Amazon Web Services account where the IAM
    # role resides.
    member account_name : ::String, "accountName"

    define_shape_methods
  end

  # Specifies filter criteria for principal-to-role entitlements. All
  # specified criteria must match for an entitlement to be returned.
  class PrincipalRoleEntitlementFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The principal to filter entitlements by.
    member principal : AWS::AccountAccess::PrincipalFilter::Type, "principal", converter: AWS::AccountAccess::PrincipalFilter

    # The IAM role ARN to filter entitlements by.
    member role_arn : ::String, "roleArn"

    # The 12-digit Amazon Web Services account ID to filter entitlements by.
    member account : ::String, "account"

    define_shape_methods
  end

  # Contains summary information about a principal-to-role entitlement.
  class PrincipalRoleEntitlementSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The principal (user or group) that is granted access to assume the IAM
    # role.
    member principal : AWS::AccountAccess::Principal::Type, "principal", converter: AWS::AccountAccess::Principal, required: true

    # **Required.**
    # The ARN of the IAM role that the principal can assume.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The 12-digit Amazon Web Services account ID where the IAM role
    # resides.
    member account : ::String, "account", required: true

    # The friendly name of the Amazon Web Services account where the IAM
    # role resides.
    member account_name : ::String, "accountName"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource does not exist. Verify that the resource
  # identifier is correct and that the resource exists in the current
  # Region.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeds a service quota for your account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AccountAccess::Status, Status,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the resource to add tags to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Specifies the tags to add to the resource.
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

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling. Try your request again
  # later.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the ARN of the resource to remove tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Specifies the tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The input does not satisfy the constraints specified by the service.
  # Check your request parameters and retry the request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
