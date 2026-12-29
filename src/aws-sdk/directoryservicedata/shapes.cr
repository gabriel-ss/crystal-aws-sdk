require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DirectoryServiceData
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # Reason the request was unauthorized.
    member reason : (AWS::DirectoryServiceData::AccessDeniedReason | ::String), "Reason", converter: AWS::DirectoryServiceData::Converters::AccessDeniedReason

    define_shape_methods
  end

  # You don't have permission to perform the request or access the
  # directory. It can also occur when the `DirectoryId` doesn't exist or the
  # user, member, or group might be outside of your organizational unit
  # (OU).
  #
  # Make sure that you have the authentication and authorization to perform
  # the action. Review the directory information in the request, and make
  # sure that the object isn't outside of your OU.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryServiceData::AccessDeniedReason, AccessDeniedReason,
    {IamAuth, "IAM_AUTH", ""},
    {DirectoryAuth, "DIRECTORY_AUTH", ""},
    {DataDisabled, "DATA_DISABLED", ""},
  )

  class AddGroupMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The name of the group.
    member group_name : ::String, "GroupName", required: true

    # **Required.**
    # The `SAMAccountName` of the user, group, or computer to add as a group
    # member.
    member member_name : ::String, "MemberName", required: true

    # The domain name that's associated with the group member. This
    # parameter is required only when adding a member outside of your
    # Managed Microsoft AD domain to a group inside of your Managed
    # Microsoft AD domain. This parameter defaults to the Managed Microsoft
    # AD domain.
    #
    # **Note:**
    #
    # This parameter is case insensitive.
    member member_realm : ::String, "MemberRealm"

    # A unique and case-sensitive identifier that you provide to make sure
    # the idempotency of the request, so multiple identical calls have the
    # same effect as one single call.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it completes. After 8 hours, any request with the same client token is
    # treated as a new request. If the request succeeds, any future uses of
    # that token will be idempotent for another 8 hours.
    #
    # If you submit a request with the same client token but change one of
    # the other parameters within the 8-hour idempotency window, Directory
    # Service Data returns an `ConflictException`.
    #
    # **Note:**
    #
    # This parameter is optional when using the CLI or SDK.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AddGroupMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The data type for an attribute. Each attribute value is described as a
  # name-value pair. The name is the AD schema name, and the value is the data
  # itself. For a list of supported attributes, see [Directory Service Data
  # Attributes](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/ad_data_attributes.html).
  module AttributeValue
    module Readers
      define_variant_readers(
        {as_s, Variants::S, ::String},
        {as_n, Variants::N, ::Int64},
        {as_bool, Variants::BOOL, ::Bool},
        {as_ss, Variants::SS, ::Array(::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Indicates that the attribute type value is a string. For example:
      #
      # `"S": "S Group"`
      class S
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates that the attribute type value is a number. For example:
      #
      # `"N": "16"`
      class N
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_n, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates that the attribute type value is a boolean. For example:
      #
      # `"BOOL": true`
      class BOOL
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_bool, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Indicates that the attribute type value is a string set. For example:
      #
      # `"SS":
      # ["sample_service_class/host.sample.com:1234/sample_service_name_1",
      # "sample_service_class/host.sample.com:1234/sample_service_name_2"]`
      class SS
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_ss, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S | Variants::N | Variants::BOOL | Variants::SS | Unknown

    define_variant_factories(
      {s, S, ::String},
      {n, N, ::Int64},
      {bool, BOOL, ::Bool},
      {ss, SS, ::Array(::String)},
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
                 when "S"    then Variants::S.new(pull)
                 when "N"    then Variants::N.new(pull)
                 when "BOOL" then Variants::BOOL.new(pull)
                 when "SS"   then Variants::SS.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AttributeValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AttributeValue",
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
              in Variants::S    then "S"
              in Variants::N    then "N"
              in Variants::BOOL then "BOOL"
              in Variants::SS   then "SS"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DirectoryServiceData::AttributeValue::Unknown"))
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
        pull.read_array { arr << ::AWS::DirectoryServiceData::AttributeValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DirectoryServiceData::AttributeValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DirectoryServiceData::AttributeValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DirectoryServiceData::AttributeValue.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # This error will occur when you try to create a resource that conflicts
  # with an existing object. It can also occur when adding a member to a
  # group that the member is already in.
  #
  # This error can be caused by a request sent within the 8-hour idempotency
  # window with the same client token but different input parameters. Client
  # tokens should not be re-used across different requests. After 8 hours,
  # any request with the same client token is treated as a new request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The name of the group.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # The AD group type. For details, see [Active Directory security group
    # type](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#how-active-directory-security-groups-work).
    member group_type : (AWS::DirectoryServiceData::GroupType | ::String), "GroupType", converter: AWS::DirectoryServiceData::Converters::GroupType

    # The scope of the AD group. For details, see [Active Directory security
    # group
    # scope](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#group-scope).
    member group_scope : (AWS::DirectoryServiceData::GroupScope | ::String), "GroupScope", converter: AWS::DirectoryServiceData::Converters::GroupScope

    # An expression that defines one or more attributes with the data type
    # and value of each attribute.
    member other_attributes : ::Hash(::String, AWS::DirectoryServiceData::AttributeValue::Type), "OtherAttributes", converter: AWS::DirectoryServiceData::AttributeValue::JSONHashValueConverter

    # A unique and case-sensitive identifier that you provide to make sure
    # the idempotency of the request, so multiple identical calls have the
    # same effect as one single call.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it completes. After 8 hours, any request with the same client token is
    # treated as a new request. If the request succeeds, any future uses of
    # that token will be idempotent for another 8 hours.
    #
    # If you submit a request with the same client token but change one of
    # the other parameters within the 8-hour idempotency window, Directory
    # Service Data returns an `ConflictException`.
    #
    # **Note:**
    #
    # This parameter is optional when using the CLI or SDK.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", sam_account_name="
      @sam_account_name.inspect(io)
      io << ", group_type="
      @group_type.inspect(io)
      io << ", group_scope="
      @group_scope.inspect(io)
      io << ", other_attributes="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId"

    # The name of the group.
    member sam_account_name : ::String, "SAMAccountName"

    # The unique security identifier (SID) of the group.
    member sid : ::String, "SID"

    define_shape_methods
  end

  class CreateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that’s associated with the
    # user.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The name of the user.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # The email address of the user.
    member email_address : ::String, "EmailAddress"

    # The first name of the user.
    member given_name : ::String, "GivenName"

    # The last name of the user.
    member surname : ::String, "Surname"

    # An expression that defines one or more attribute names with the data
    # type and value of each attribute. A key is an attribute name, and the
    # value is a list of maps. For a list of supported attributes, see
    # [Directory Service Data
    # Attributes](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/ad_data_attributes.html).
    #
    # **Note:**
    #
    # Attribute names are case insensitive.
    member other_attributes : ::Hash(::String, AWS::DirectoryServiceData::AttributeValue::Type), "OtherAttributes", converter: AWS::DirectoryServiceData::AttributeValue::JSONHashValueConverter

    # A unique and case-sensitive identifier that you provide to make sure
    # the idempotency of the request, so multiple identical calls have the
    # same effect as one single call.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it completes. After 8 hours, any request with the same client token is
    # treated as a new request. If the request succeeds, any future uses of
    # that token will be idempotent for another 8 hours.
    #
    # If you submit a request with the same client token but change one of
    # the other parameters within the 8-hour idempotency window, Directory
    # Service Data returns an `ConflictException`.
    #
    # **Note:**
    #
    # This parameter is optional when using the CLI or SDK.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", sam_account_name="
      @sam_account_name.inspect(io)
      io << ", email_address="
      io << "[REDACTED]"
      io << ", given_name="
      io << "[REDACTED]"
      io << ", surname="
      io << "[REDACTED]"
      io << ", other_attributes="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier (ID) of the directory where the address block is added.
    member directory_id : ::String, "DirectoryId"

    # The unique security identifier (SID) of the user.
    member sid : ::String, "SID"

    # The name of the user.
    member sam_account_name : ::String, "SAMAccountName"

    define_shape_methods
  end

  class DeleteGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The name of the group.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # A unique and case-sensitive identifier that you provide to make sure
    # the idempotency of the request, so multiple identical calls have the
    # same effect as one single call.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it completes. After 8 hours, any request with the same client token is
    # treated as a new request. If the request succeeds, any future uses of
    # that token will be idempotent for another 8 hours.
    #
    # If you submit a request with the same client token but change one of
    # the other parameters within the 8-hour idempotency window, Directory
    # Service Data returns an `ConflictException`.
    #
    # **Note:**
    #
    # This parameter is optional when using the CLI or SDK.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the user.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The name of the user.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # A unique and case-sensitive identifier that you provide to make sure
    # the idempotency of the request, so multiple identical calls have the
    # same effect as one single call.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it completes. After 8 hours, any request with the same client token is
    # treated as a new request. If the request succeeds, any future uses of
    # that token will be idempotent for another 8 hours.
    #
    # If you submit a request with the same client token but change one of
    # the other parameters within the 8-hour idempotency window, Directory
    # Service Data returns an `ConflictException`.
    #
    # **Note:**
    #
    # This parameter is optional when using the CLI or SDK.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Identifier (ID) of the directory associated with the group.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # The domain name that's associated with the group.
    #
    # **Note:**
    #
    # This parameter is optional, so you can return groups outside of your
    # Managed Microsoft AD domain. When no value is defined, only your
    # Managed Microsoft AD groups are returned.
    #
    # This value is case insensitive.
    member realm : ::String, "Realm"

    # **Required.**
    # The name of the group.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # One or more attributes to be returned for the group. For a list of
    # supported attributes, see [Directory Service Data
    # Attributes](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/ad_data_attributes.html).
    member other_attributes : ::Array(::String), "OtherAttributes"

    define_shape_methods
  end

  class DescribeGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId"

    # The domain name that's associated with the group.
    member realm : ::String, "Realm"

    # The unique security identifier (SID) of the group.
    member sid : ::String, "SID"

    # The name of the group.
    member sam_account_name : ::String, "SAMAccountName"

    # The [distinguished
    # name](https://learn.microsoft.com/en-us/windows/win32/ad/object-names-and-identities#distinguished-name)
    # of the object.
    member distinguished_name : ::String, "DistinguishedName"

    # The AD group type. For details, see [Active Directory security group
    # type](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#how-active-directory-security-groups-work).
    member group_type : (AWS::DirectoryServiceData::GroupType | ::String), "GroupType", converter: AWS::DirectoryServiceData::Converters::GroupType

    # The scope of the AD group. For details, see [Active Directory security
    # groups](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#group-scope).
    member group_scope : (AWS::DirectoryServiceData::GroupScope | ::String), "GroupScope", converter: AWS::DirectoryServiceData::Converters::GroupScope

    # The attribute values that are returned for the attribute names that
    # are included in the request.
    member other_attributes : ::Hash(::String, AWS::DirectoryServiceData::AttributeValue::Type), "OtherAttributes", converter: AWS::DirectoryServiceData::AttributeValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", sid="
      @sid.inspect(io)
      io << ", sam_account_name="
      @sam_account_name.inspect(io)
      io << ", distinguished_name="
      io << "[REDACTED]"
      io << ", group_type="
      @group_type.inspect(io)
      io << ", group_scope="
      @group_scope.inspect(io)
      io << ", other_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DescribeUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the user.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The name of the user.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # One or more attribute names to be returned for the user. A key is an
    # attribute name, and the value is a list of maps. For a list of
    # supported attributes, see [Directory Service Data
    # Attributes](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/ad_data_attributes.html).
    member other_attributes : ::Array(::String), "OtherAttributes"

    # The domain name that's associated with the user.
    #
    # **Note:**
    #
    # This parameter is optional, so you can return users outside your
    # Managed Microsoft AD domain. When no value is defined, only your
    # Managed Microsoft AD users are returned.
    #
    # This value is case insensitive.
    member realm : ::String, "Realm"

    define_shape_methods
  end

  class DescribeUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier (ID) of the directory that's associated with the user.
    member directory_id : ::String, "DirectoryId"

    # The domain name that's associated with the user.
    member realm : ::String, "Realm"

    # The unique security identifier (SID) of the user.
    member sid : ::String, "SID"

    # The name of the user.
    member sam_account_name : ::String, "SAMAccountName"

    # The [distinguished
    # name](https://learn.microsoft.com/en-us/windows/win32/ad/object-names-and-identities#distinguished-name)
    # of the object.
    member distinguished_name : ::String, "DistinguishedName"

    # The UPN that is an Internet-style login name for a user and is based
    # on the Internet standard [RFC
    # 822](https://datatracker.ietf.org/doc/html/rfc822). The UPN is shorter
    # than the distinguished name and easier to remember.
    member user_principal_name : ::String, "UserPrincipalName"

    # The email address of the user.
    member email_address : ::String, "EmailAddress"

    # The first name of the user.
    member given_name : ::String, "GivenName"

    # The last name of the user.
    member surname : ::String, "Surname"

    # Indicates whether the user account is active.
    member enabled : ::Bool, "Enabled"

    # The attribute values that are returned for the attribute names that
    # are included in the request.
    #
    # **Note:**
    #
    # Attribute names are case insensitive.
    member other_attributes : ::Hash(::String, AWS::DirectoryServiceData::AttributeValue::Type), "OtherAttributes", converter: AWS::DirectoryServiceData::AttributeValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", sid="
      @sid.inspect(io)
      io << ", sam_account_name="
      @sam_account_name.inspect(io)
      io << ", distinguished_name="
      io << "[REDACTED]"
      io << ", user_principal_name="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", given_name="
      io << "[REDACTED]"
      io << ", surname="
      io << "[REDACTED]"
      io << ", enabled="
      @enabled.inspect(io)
      io << ", other_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct DirectoryUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # Reason the request failed for the specified directory.
    member reason : (AWS::DirectoryServiceData::DirectoryUnavailableReason | ::String), "Reason", converter: AWS::DirectoryServiceData::Converters::DirectoryUnavailableReason

    define_shape_methods
  end

  # The request could not be completed due to a problem in the configuration
  # or current state of the specified directory.
  class DirectoryUnavailableException < ServiceError
    json_error DirectoryUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryServiceData::DirectoryUnavailableReason, DirectoryUnavailableReason,
    {InvalidDirectoryState, "INVALID_DIRECTORY_STATE", ""},
    {DirectoryTimeout, "DIRECTORY_TIMEOUT", ""},
    {DirectoryResourcesExceeded, "DIRECTORY_RESOURCES_EXCEEDED", ""},
    {NoDiskSpace, "NO_DISK_SPACE", ""},
    {TrustAuthFailure, "TRUST_AUTH_FAILURE", ""},
  )

  class DisableUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the user.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The name of the user.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # A unique and case-sensitive identifier that you provide to make sure
    # the idempotency of the request, so multiple identical calls have the
    # same effect as one single call.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it completes. After 8 hours, any request with the same client token is
    # treated as a new request. If the request succeeds, any future uses of
    # that token will be idempotent for another 8 hours.
    #
    # If you submit a request with the same client token but change one of
    # the other parameters within the 8-hour idempotency window, Directory
    # Service Data returns an `ConflictException`.
    #
    # **Note:**
    #
    # This parameter is optional when using the CLI or SDK.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisableUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A group object that contains identifying information and attributes for
  # a specified group.
  class Group
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the group.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # The unique security identifier (SID) of the group.
    member sid : ::String, "SID"

    # The [distinguished
    # name](https://learn.microsoft.com/en-us/windows/win32/ad/object-names-and-identities#distinguished-name)
    # of the object.
    member distinguished_name : ::String, "DistinguishedName"

    # The AD group type. For details, see [Active Directory security group
    # type](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#how-active-directory-security-groups-work).
    member group_type : (AWS::DirectoryServiceData::GroupType | ::String), "GroupType", converter: AWS::DirectoryServiceData::Converters::GroupType

    # The scope of the AD group. For details, see [Active Directory security
    # groups](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#group-scope)
    member group_scope : (AWS::DirectoryServiceData::GroupScope | ::String), "GroupScope", converter: AWS::DirectoryServiceData::Converters::GroupScope

    # An expression of one or more attributes, data types, and the values of
    # a group.
    member other_attributes : ::Hash(::String, AWS::DirectoryServiceData::AttributeValue::Type), "OtherAttributes", converter: AWS::DirectoryServiceData::AttributeValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sam_account_name="
      @sam_account_name.inspect(io)
      io << ", sid="
      @sid.inspect(io)
      io << ", distinguished_name="
      io << "[REDACTED]"
      io << ", group_type="
      @group_type.inspect(io)
      io << ", group_scope="
      @group_scope.inspect(io)
      io << ", other_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryServiceData::GroupScope, GroupScope,
    {DomainLocal, "DomainLocal", ""},
    {Global, "Global", ""},
    {Universal, "Universal", ""},
    {BuiltinLocal, "BuiltinLocal", ""},
  )

  # A structure containing a subset of fields of a group object from a
  # directory.
  class GroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique security identifier (SID) of the group.
    member sid : ::String, "SID", required: true

    # **Required.**
    # The name of the group.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # **Required.**
    # The AD group type. For details, see [Active Directory security group
    # type](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#how-active-directory-security-groups-work).
    member group_type : (AWS::DirectoryServiceData::GroupType | ::String), "GroupType", converter: AWS::DirectoryServiceData::Converters::GroupType, required: true

    # **Required.**
    # The scope of the AD group. For details, see [Active Directory security
    # groups](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#group-scope).
    member group_scope : (AWS::DirectoryServiceData::GroupScope | ::String), "GroupScope", converter: AWS::DirectoryServiceData::Converters::GroupScope, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryServiceData::GroupType, GroupType,
    {Distribution, "Distribution", ""},
    {Security, "Security", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation didn't succeed because an internal error occurred. Try
  # again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListGroupMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # The domain name that's associated with the group.
    #
    # **Note:**
    #
    # This parameter is optional, so you can return members from a group
    # outside of your Managed Microsoft AD domain. When no value is defined,
    # only members of your Managed Microsoft AD groups are returned.
    #
    # This value is case insensitive.
    member realm : ::String, "Realm"

    # The domain name that's associated with the group member. This
    # parameter defaults to the Managed Microsoft AD domain.
    #
    # **Note:**
    #
    # This parameter is optional and case insensitive.
    member member_realm : ::String, "MemberRealm"

    # **Required.**
    # The name of the group.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    # The maximum number of results to be returned per request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", member_realm="
      @member_realm.inspect(io)
      io << ", sam_account_name="
      @sam_account_name.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ListGroupMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier (ID) of the directory associated with the group.
    member directory_id : ::String, "DirectoryId"

    # The domain name that's associated with the group.
    member realm : ::String, "Realm"

    # The domain name that's associated with the member.
    member member_realm : ::String, "MemberRealm"

    # The member information that the request returns.
    member members : ::Array(AWS::DirectoryServiceData::Member), "Members"

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", member_realm="
      @member_realm.inspect(io)
      io << ", members="
      @members.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListGroupsForMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the
    # member.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # The domain name that's associated with the group.
    #
    # **Note:**
    #
    # This parameter is optional, so you can return groups outside of your
    # Managed Microsoft AD domain. When no value is defined, only your
    # Managed Microsoft AD groups are returned.
    #
    # This value is case insensitive and defaults to your Managed Microsoft
    # AD domain.
    member realm : ::String, "Realm"

    # The domain name that's associated with the group member.
    #
    # **Note:**
    #
    # This parameter is optional, so you can limit your results to the group
    # members in a specific domain.
    #
    # This parameter is case insensitive and defaults to `Realm`
    member member_realm : ::String, "MemberRealm"

    # **Required.**
    # The `SAMAccountName` of the user, group, or computer that's a member
    # of the group.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    # The maximum number of results to be returned per request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", member_realm="
      @member_realm.inspect(io)
      io << ", sam_account_name="
      @sam_account_name.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ListGroupsForMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier (ID) of the directory that's associated with the
    # member.
    member directory_id : ::String, "DirectoryId"

    # The domain that's associated with the group.
    member realm : ::String, "Realm"

    # The domain that's associated with the member.
    member member_realm : ::String, "MemberRealm"

    # The group information that the request returns.
    member groups : ::Array(AWS::DirectoryServiceData::GroupSummary), "Groups"

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", member_realm="
      @member_realm.inspect(io)
      io << ", groups="
      @groups.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # The domain name associated with the directory.
    #
    # **Note:**
    #
    # This parameter is optional, so you can return groups outside of your
    # Managed Microsoft AD domain. When no value is defined, only your
    # Managed Microsoft AD groups are returned.
    #
    # This value is case insensitive.
    member realm : ::String, "Realm"

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    # The maximum number of results to be returned per request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ListGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId"

    # The domain name associated with the group.
    member realm : ::String, "Realm"

    # The group information that the request returns.
    member groups : ::Array(AWS::DirectoryServiceData::GroupSummary), "Groups"

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", groups="
      @groups.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the user.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # The domain name that's associated with the user.
    #
    # **Note:**
    #
    # This parameter is optional, so you can return users outside of your
    # Managed Microsoft AD domain. When no value is defined, only your
    # Managed Microsoft AD users are returned.
    #
    # This value is case insensitive.
    member realm : ::String, "Realm"

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    # The maximum number of results to be returned per request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class ListUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier (ID) of the directory that's associated with the user.
    member directory_id : ::String, "DirectoryId"

    # The domain that's associated with the user.
    member realm : ::String, "Realm"

    # The user information that the request returns.
    member users : ::Array(AWS::DirectoryServiceData::UserSummary), "Users"

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", users="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A member object that contains identifying information for a specified
  # member.
  class Member
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique security identifier (SID) of the group member.
    member sid : ::String, "SID", required: true

    # **Required.**
    # The name of the group member.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # **Required.**
    # The AD type of the member object.
    member member_type : (AWS::DirectoryServiceData::MemberType | ::String), "MemberType", converter: AWS::DirectoryServiceData::Converters::MemberType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryServiceData::MemberType, MemberType,
    {User, "USER", ""},
    {Group, "GROUP", ""},
    {Computer, "COMPUTER", ""},
  )

  class RemoveGroupMemberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the
    # member.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The name of the group.
    member group_name : ::String, "GroupName", required: true

    # **Required.**
    # The `SAMAccountName` of the user, group, or computer to remove from
    # the group.
    member member_name : ::String, "MemberName", required: true

    # The domain name that's associated with the group member. This
    # parameter defaults to the Managed Microsoft AD domain.
    #
    # **Note:**
    #
    # This parameter is optional and case insensitive.
    member member_realm : ::String, "MemberRealm"

    # A unique and case-sensitive identifier that you provide to make sure
    # the idempotency of the request, so multiple identical calls have the
    # same effect as one single call.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it completes. After 8 hours, any request with the same client token is
    # treated as a new request. If the request succeeds, any future uses of
    # that token will be idempotent for another 8 hours.
    #
    # If you submit a request with the same client token but change one of
    # the other parameters within the 8-hour idempotency window, Directory
    # Service Data returns an `ConflictException`.
    #
    # **Note:**
    #
    # This parameter is optional when using the CLI or SDK.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RemoveGroupMemberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource couldn't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class SearchGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The attribute value that you want to search for.
    #
    # **Note:**
    #
    # Wildcard `(*)` searches aren't supported. For a list of supported
    # attributes, see [Directory Service Data
    # Attributes](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/ad_data_attributes.html).
    member search_string : ::String, "SearchString", required: true

    # **Required.**
    # One or more data attributes that are used to search for a group. For a
    # list of supported attributes, see [Directory Service Data
    # Attributes](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/ad_data_attributes.html).
    member search_attributes : ::Array(::String), "SearchAttributes", required: true

    # The domain name that's associated with the group.
    #
    # **Note:**
    #
    # This parameter is optional, so you can return groups outside of your
    # Managed Microsoft AD domain. When no value is defined, only your
    # Managed Microsoft AD groups are returned.
    #
    # This value is case insensitive.
    member realm : ::String, "Realm"

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    # The maximum number of results to be returned per request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", search_string="
      io << "[REDACTED]"
      io << ", search_attributes="
      @search_attributes.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class SearchGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId"

    # The domain that's associated with the group.
    member realm : ::String, "Realm"

    # The group information that the request returns.
    member groups : ::Array(AWS::DirectoryServiceData::Group), "Groups"

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", groups="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchUsersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the user.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # The domain name that's associated with the user.
    #
    # **Note:**
    #
    # This parameter is optional, so you can return users outside of your
    # Managed Microsoft AD domain. When no value is defined, only your
    # Managed Microsoft AD users are returned.
    #
    # This value is case insensitive.
    member realm : ::String, "Realm"

    # **Required.**
    # The attribute value that you want to search for.
    #
    # **Note:**
    #
    # Wildcard `(*)` searches aren't supported. For a list of supported
    # attributes, see [Directory Service Data
    # Attributes](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/ad_data_attributes.html).
    member search_string : ::String, "SearchString", required: true

    # **Required.**
    # One or more data attributes that are used to search for a user. For a
    # list of supported attributes, see [Directory Service Data
    # Attributes](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/ad_data_attributes.html).
    member search_attributes : ::Array(::String), "SearchAttributes", required: true

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    # The maximum number of results to be returned per request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", search_string="
      io << "[REDACTED]"
      io << ", search_attributes="
      @search_attributes.inspect(io)
      io << ", next_token="
      io << "[REDACTED]"
      io << ", max_results="
      @max_results.inspect(io)
      io << ">"
    end
  end

  class SearchUsersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier (ID) of the directory where the address block is added.
    member directory_id : ::String, "DirectoryId"

    # The domain that's associated with the user.
    member realm : ::String, "Realm"

    # The user information that the request returns.
    member users : ::Array(AWS::DirectoryServiceData::User), "Users"

    # An encoded paging token for paginated calls that can be passed back to
    # retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", realm="
      @realm.inspect(io)
      io << ", users="
      io << "[REDACTED]"
      io << ", next_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message : ::String, "Message"

    # The recommended amount of seconds to retry after a throttling
    # exception.
    member retry_after_seconds : ::Int32, "RetryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The limit on the number of requests per second has been exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message", http: true
  end

  class UpdateGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the group.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The name of the group.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # The AD group type. For details, see [Active Directory security group
    # type](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#how-active-directory-security-groups-work).
    member group_type : (AWS::DirectoryServiceData::GroupType | ::String), "GroupType", converter: AWS::DirectoryServiceData::Converters::GroupType

    # The scope of the AD group. For details, see [Active Directory security
    # groups](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/understand-security-groups#group-scope).
    member group_scope : (AWS::DirectoryServiceData::GroupScope | ::String), "GroupScope", converter: AWS::DirectoryServiceData::Converters::GroupScope

    # An expression that defines one or more attributes with the data type
    # and the value of each attribute.
    member other_attributes : ::Hash(::String, AWS::DirectoryServiceData::AttributeValue::Type), "OtherAttributes", converter: AWS::DirectoryServiceData::AttributeValue::JSONHashValueConverter

    # The type of update to be performed. If no value exists for the
    # attribute, use `ADD`. Otherwise, use `REPLACE` to change an attribute
    # value or `REMOVE` to clear the attribute value.
    member update_type : (AWS::DirectoryServiceData::UpdateType | ::String), "UpdateType", converter: AWS::DirectoryServiceData::Converters::UpdateType

    # A unique and case-sensitive identifier that you provide to make sure
    # the idempotency of the request, so multiple identical calls have the
    # same effect as one single call.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it completes. After 8 hours, any request with the same client token is
    # treated as a new request. If the request succeeds, any future uses of
    # that token will be idempotent for another 8 hours.
    #
    # If you submit a request with the same client token but change one of
    # the other parameters within the 8-hour idempotency window, Directory
    # Service Data returns an `ConflictException`.
    #
    # **Note:**
    #
    # This parameter is optional when using the CLI or SDK.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", sam_account_name="
      @sam_account_name.inspect(io)
      io << ", group_type="
      @group_type.inspect(io)
      io << ", group_scope="
      @group_scope.inspect(io)
      io << ", other_attributes="
      io << "[REDACTED]"
      io << ", update_type="
      @update_type.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdateGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryServiceData::UpdateType, UpdateType,
    {Add, "ADD", ""},
    {Replace, "REPLACE", ""},
    {Remove, "REMOVE", ""},
  )

  class UpdateUserRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier (ID) of the directory that's associated with the user.
    member directory_id : ::String, "DirectoryId", ignore_serialize: true, required: true, http: {location: :query, wire: "DirectoryId"}

    # **Required.**
    # The name of the user.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # The email address of the user.
    member email_address : ::String, "EmailAddress"

    # The first name of the user.
    member given_name : ::String, "GivenName"

    # The last name of the user.
    member surname : ::String, "Surname"

    # An expression that defines one or more attribute names with the data
    # type and value of each attribute. A key is an attribute name, and the
    # value is a list of maps. For a list of supported attributes, see
    # [Directory Service Data
    # Attributes](https://docs.aws.amazon.com/directoryservice/latest/admin-guide/ad_data_attributes.html).
    #
    # **Note:**
    #
    # Attribute names are case insensitive.
    member other_attributes : ::Hash(::String, AWS::DirectoryServiceData::AttributeValue::Type), "OtherAttributes", converter: AWS::DirectoryServiceData::AttributeValue::JSONHashValueConverter

    # The type of update to be performed. If no value exists for the
    # attribute, use `ADD`. Otherwise, use `REPLACE` to change an attribute
    # value or `REMOVE` to clear the attribute value.
    member update_type : (AWS::DirectoryServiceData::UpdateType | ::String), "UpdateType", converter: AWS::DirectoryServiceData::Converters::UpdateType

    # A unique and case-sensitive identifier that you provide to make sure
    # the idempotency of the request, so multiple identical calls have the
    # same effect as one single call.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it completes. After 8 hours, any request with the same client token is
    # treated as a new request. If the request succeeds, any future uses of
    # that token will be idempotent for another 8 hours.
    #
    # If you submit a request with the same client token but change one of
    # the other parameters within the 8-hour idempotency window, Directory
    # Service Data returns an `ConflictException`.
    #
    # **Note:**
    #
    # This parameter is optional when using the CLI or SDK.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " directory_id="
      @directory_id.inspect(io)
      io << ", sam_account_name="
      @sam_account_name.inspect(io)
      io << ", email_address="
      io << "[REDACTED]"
      io << ", given_name="
      io << "[REDACTED]"
      io << ", surname="
      io << "[REDACTED]"
      io << ", other_attributes="
      io << "[REDACTED]"
      io << ", update_type="
      @update_type.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdateUserResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A user object that contains identifying information and attributes for a
  # specified user.
  class User
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the user.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # The unique security identifier (SID) of the user.
    member sid : ::String, "SID"

    # The [distinguished
    # name](https://learn.microsoft.com/en-us/windows/win32/ad/object-names-and-identities#distinguished-name)
    # of the object.
    member distinguished_name : ::String, "DistinguishedName"

    # The UPN that is an internet-style login name for a user and based on
    # the internet standard [RFC
    # 822](https://datatracker.ietf.org/doc/html/rfc822). The UPN is shorter
    # than the distinguished name and easier to remember.
    member user_principal_name : ::String, "UserPrincipalName"

    # The email address of the user.
    member email_address : ::String, "EmailAddress"

    # The first name of the user.
    member given_name : ::String, "GivenName"

    # The last name of the user.
    member surname : ::String, "Surname"

    # Indicates whether the user account is active.
    member enabled : ::Bool, "Enabled"

    # An expression that includes one or more attributes, data types, and
    # values of a user.
    member other_attributes : ::Hash(::String, AWS::DirectoryServiceData::AttributeValue::Type), "OtherAttributes", converter: AWS::DirectoryServiceData::AttributeValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sam_account_name="
      @sam_account_name.inspect(io)
      io << ", sid="
      @sid.inspect(io)
      io << ", distinguished_name="
      io << "[REDACTED]"
      io << ", user_principal_name="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", given_name="
      io << "[REDACTED]"
      io << ", surname="
      io << "[REDACTED]"
      io << ", enabled="
      @enabled.inspect(io)
      io << ", other_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure containing a subset of the fields of a user object from a
  # directory.
  class UserSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique security identifier (SID) of the user.
    member sid : ::String, "SID", required: true

    # **Required.**
    # The name of the user.
    member sam_account_name : ::String, "SAMAccountName", required: true

    # **Required.**
    # Indicates whether the user account is active.
    member enabled : ::Bool, "Enabled", required: true

    # The first name of the user.
    member given_name : ::String, "GivenName"

    # The last name of the user.
    member surname : ::String, "Surname"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sid="
      @sid.inspect(io)
      io << ", sam_account_name="
      @sam_account_name.inspect(io)
      io << ", enabled="
      @enabled.inspect(io)
      io << ", given_name="
      io << "[REDACTED]"
      io << ", surname="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # Reason the request failed validation.
    member reason : (AWS::DirectoryServiceData::ValidationExceptionReason | ::String), "Reason", converter: AWS::DirectoryServiceData::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The request isn't valid. Review the details in the error message to
  # update the invalid parameters or values in your request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DirectoryServiceData::ValidationExceptionReason, ValidationExceptionReason,
    {InvalidRealm, "INVALID_REALM", ""},
    {InvalidDirectoryType, "INVALID_DIRECTORY_TYPE", ""},
    {InvalidSecondaryRegion, "INVALID_SECONDARY_REGION", ""},
    {InvalidNextToken, "INVALID_NEXT_TOKEN", ""},
    {InvalidAttributeValue, "INVALID_ATTRIBUTE_VALUE", ""},
    {InvalidAttributeName, "INVALID_ATTRIBUTE_NAME", ""},
    {InvalidAttributeForUser, "INVALID_ATTRIBUTE_FOR_USER", ""},
    {InvalidAttributeForGroup, "INVALID_ATTRIBUTE_FOR_GROUP", ""},
    {InvalidAttributeForSearch, "INVALID_ATTRIBUTE_FOR_SEARCH", ""},
    {InvalidAttributeForModify, "INVALID_ATTRIBUTE_FOR_MODIFY", ""},
    {DuplicateAttribute, "DUPLICATE_ATTRIBUTE", ""},
    {MissingAttribute, "MISSING_ATTRIBUTE", ""},
    {AttributeExists, "ATTRIBUTE_EXISTS", ""},
    {LdapSizeLimitExceeded, "LDAP_SIZE_LIMIT_EXCEEDED", ""},
    {LdapUnsupportedOperation, "LDAP_UNSUPPORTED_OPERATION", ""},
  )
end
