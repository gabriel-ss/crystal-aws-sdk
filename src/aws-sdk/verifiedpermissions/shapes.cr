require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::VerifiedPermissions
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about an action for a request for which an
  # authorization decision is made.
  #
  # This data type is used as a request parameter to the
  # [IsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorized.html),
  # [BatchIsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_BatchIsAuthorized.html),
  # and
  # [IsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html)
  # operations.
  #
  # Example: `{ "actionId": "", "actionType": "Action" }`
  class ActionIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of an action.
    member action_type : ::String, "actionType", required: true

    # **Required.**
    # The ID of an action.
    member action_id : ::String, "actionId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action_type="
      io << "[REDACTED]"
      io << ", action_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::AliasState, AliasState,
    {Active, "Active", ""},
    {PendingDeletion, "PendingDeletion", ""},
  )

  # The value of an attribute.
  #
  # Contains information about the runtime context for a request for which an
  # authorization decision is made.
  #
  # This data type is used as a member of the
  # [ContextDefinition](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ContextDefinition.html)
  # structure which is used as a request parameter for the
  # [IsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorized.html),
  # [BatchIsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_BatchIsAuthorized.html),
  # and
  # [IsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html)
  # operations.
  module AttributeValue
    module Readers
      define_variant_readers(
        {as_boolean, Variants::Boolean, ::Bool},
        {as_entity_identifier, Variants::EntityIdentifier, AWS::VerifiedPermissions::EntityIdentifier},
        {as_long, Variants::Long, ::Int64},
        {as_string, Variants::String_, ::String},
        {as_set, Variants::Set_, ::Array(AWS::VerifiedPermissions::AttributeValue::Type)},
        {as_record, Variants::Record, ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type)},
        {as_ipaddr, Variants::Ipaddr, ::String},
        {as_decimal, Variants::Decimal, ::String},
        {as_datetime, Variants::Datetime, ::String},
        {as_duration, Variants::Duration, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An attribute value of
      # [Boolean](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-bool)
      # type.
      #
      # Example: `{"boolean": true}`
      class Boolean
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute value of type
      # [EntityIdentifier](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_EntityIdentifier.html).
      #
      # Example: `{"entityIdentifier": { "entityId": "alice", "entityType":
      # "User"} }`
      class EntityIdentifier
        getter value : AWS::VerifiedPermissions::EntityIdentifier

        def initialize(@value : AWS::VerifiedPermissions::EntityIdentifier)
        end

        include Readers
        override_variant_reader(as_entity_identifier, AWS::VerifiedPermissions::EntityIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::EntityIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute value of
      # [Long](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-long)
      # type.
      #
      # Example: `{"long": 0}`
      class Long
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute value of
      # [String](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-string)
      # type.
      #
      # Example: `{"string": "abc"}`
      class String_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute value of
      # [Set](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-set)
      # type.
      #
      # Example: `{"set": [ {} ] }`
      class Set_
        getter value : ::Array(AWS::VerifiedPermissions::AttributeValue::Type)

        def initialize(@value : ::Array(AWS::VerifiedPermissions::AttributeValue::Type))
        end

        include Readers
        override_variant_reader(as_set, ::Array(AWS::VerifiedPermissions::AttributeValue::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::VerifiedPermissions::AttributeValue::Type
          pull.read_array { arr << AWS::VerifiedPermissions::AttributeValue.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::VerifiedPermissions::AttributeValue::JSONArrayConverter.to_json(value, json)
        end
      end

      # An attribute value of
      # [Record](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-record)
      # type.
      #
      # Example: `{"record": { "keyName": {} } }`
      class Record
        getter value : ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type)

        def initialize(@value : ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type))
        end

        include Readers
        override_variant_reader(as_record, ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => AWS::VerifiedPermissions::AttributeValue::Type
          pull.read_object do |__key|
            h[__key] = AWS::VerifiedPermissions::AttributeValue.from_json(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          AWS::VerifiedPermissions::AttributeValue::JSONHashValueConverter.to_json(value, json)
        end
      end

      # An attribute value of
      # [ipaddr](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-ipaddr)
      # type.
      #
      # Example: `{"ip": "192.168.1.100"}`
      class Ipaddr
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_ipaddr, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute value of
      # [decimal](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-decimal)
      # type.
      #
      # Example: `{"decimal": "1.1"}`
      class Decimal
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_decimal, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute value of
      # [datetime](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-datetime)
      # type.
      #
      # Example: `{"datetime": "2024-10-15T11:35:00Z"}`
      class Datetime
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_datetime, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute value of
      # [duration](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-duration)
      # type.
      #
      # Example: `{"duration": "1h30m"}`
      class Duration
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_duration, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Boolean | Variants::EntityIdentifier | Variants::Long | Variants::String_ | Variants::Set_ | Variants::Record | Variants::Ipaddr | Variants::Decimal | Variants::Datetime | Variants::Duration | Unknown

    define_variant_factories(
      {boolean, Boolean, ::Bool},
      {entity_identifier, EntityIdentifier, AWS::VerifiedPermissions::EntityIdentifier},
      {long, Long, ::Int64},
      {string, String_, ::String},
      {set, Set_, ::Array(AWS::VerifiedPermissions::AttributeValue::Type)},
      {record, Record, ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type)},
      {ipaddr, Ipaddr, ::String},
      {decimal, Decimal, ::String},
      {datetime, Datetime, ::String},
      {duration, Duration, ::String},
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
                 when "boolean"          then Variants::Boolean.new(pull)
                 when "entityIdentifier" then Variants::EntityIdentifier.new(pull)
                 when "long"             then Variants::Long.new(pull)
                 when "string"           then Variants::String_.new(pull)
                 when "set"              then Variants::Set_.new(pull)
                 when "record"           then Variants::Record.new(pull)
                 when "ipaddr"           then Variants::Ipaddr.new(pull)
                 when "decimal"          then Variants::Decimal.new(pull)
                 when "datetime"         then Variants::Datetime.new(pull)
                 when "duration"         then Variants::Duration.new(pull)
                 else                         Unknown.new(pull)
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
              in Variants::Boolean          then "boolean"
              in Variants::EntityIdentifier then "entityIdentifier"
              in Variants::Long             then "long"
              in Variants::String_          then "string"
              in Variants::Set_             then "set"
              in Variants::Record           then "record"
              in Variants::Ipaddr           then "ipaddr"
              in Variants::Decimal          then "decimal"
              in Variants::Datetime         then "datetime"
              in Variants::Duration         then "duration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::AttributeValue::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::AttributeValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::AttributeValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::AttributeValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::AttributeValue.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::BatchGetPolicyErrorCode, BatchGetPolicyErrorCode,
    {PolicyStoreNotFound, "POLICY_STORE_NOT_FOUND", ""},
    {PolicyNotFound, "POLICY_NOT_FOUND", ""},
    {PolicyStoreAliasNotFound, "POLICY_STORE_ALIAS_NOT_FOUND", ""},
  )

  # Contains the information about an error resulting from a
  # `BatchGetPolicy` API call.
  class BatchGetPolicyErrorItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code that was returned.
    member code : (AWS::VerifiedPermissions::BatchGetPolicyErrorCode | ::String), "code", converter: AWS::VerifiedPermissions::Converters::BatchGetPolicyErrorCode, required: true

    # **Required.**
    # The identifier of the policy store associated with the failed request.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The identifier of the policy associated with the failed request.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # A detailed error message.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  class BatchGetPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of up to 100 policies you want information about.
    member requests : ::Array(AWS::VerifiedPermissions::BatchGetPolicyInputItem), "requests", required: true

    define_shape_methods
  end

  # Information about a policy that you include in a `BatchGetPolicy` API
  # request.
  class BatchGetPolicyInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the policy store where the policy you want
    # information about is stored.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The identifier of the policy you want information about.
    #
    # You can use the policy name in place of the policy ID. When using a
    # name, prefix it with `name/`. For example:
    #
    # - ID: `SPEXAMPLEabcdefg111111`
    # - Name: `name/example-policy`
    member policy_id : ::String, "policyId", required: true

    define_shape_methods
  end

  class BatchGetPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the policies listed in the request that were
    # successfully returned. These results are returned in the order they
    # were requested.
    member results : ::Array(AWS::VerifiedPermissions::BatchGetPolicyOutputItem), "results", required: true

    # **Required.**
    # Information about the policies from the request that resulted in an
    # error. These results are returned in the order they were requested.
    member errors : ::Array(AWS::VerifiedPermissions::BatchGetPolicyErrorItem), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      io << "[REDACTED]"
      io << ", errors="
      @errors.inspect(io)
      io << ">"
    end
  end

  # Contains information about a policy returned from a `BatchGetPolicy` API
  # request.
  class BatchGetPolicyOutputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the policy store where the policy you want
    # information about is stored.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The identifier of the policy you want information about.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The type of the policy. This is one of the following values:
    #
    # - `STATIC`
    # - `TEMPLATE_LINKED`
    member policy_type : (AWS::VerifiedPermissions::PolicyType | ::String), "policyType", converter: AWS::VerifiedPermissions::Converters::PolicyType, required: true

    # **Required.**
    # The policy definition of an item in the list of policies returned.
    member definition : AWS::VerifiedPermissions::PolicyDefinitionDetail::Type, "definition", converter: AWS::VerifiedPermissions::PolicyDefinitionDetail, required: true

    # **Required.**
    # The date and time the policy was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the policy was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the policy, if one was assigned when the policy was
    # created or last updated.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", policy_id="
      @policy_id.inspect(io)
      io << ", policy_type="
      @policy_type.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class BatchIsAuthorizedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store. Policies in this policy store
    # will be used to make the authorization decisions for the input.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # (Optional) Specifies the list of resources and principals and their
    # associated attributes that Verified Permissions can examine when
    # evaluating the policies. These additional entities and their
    # attributes can be referenced and checked by conditional elements in
    # the policies in the specified policy store.
    #
    # **Note:**
    #
    # You can include only principal and resource entities in this
    # parameter; you can't include actions. You must specify actions in the
    # schema.
    member entities : AWS::VerifiedPermissions::EntitiesDefinition::Type, "entities", converter: AWS::VerifiedPermissions::EntitiesDefinition

    # **Required.**
    # An array of up to 30 requests that you want Verified Permissions to
    # evaluate.
    member requests : ::Array(AWS::VerifiedPermissions::BatchIsAuthorizedInputItem), "requests", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", entities="
      io << "[REDACTED]"
      io << ", requests="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An authorization request that you include in a `BatchIsAuthorized` API
  # request.
  class BatchIsAuthorizedInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the principal for which the authorization decision is to be
    # made.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    # Specifies the requested action to be authorized. For example,
    # `PhotoFlash::ReadPhoto`.
    member action : AWS::VerifiedPermissions::ActionIdentifier, "action"

    # Specifies the resource that you want an authorization decision for.
    # For example, `PhotoFlash::Photo`.
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    # Specifies additional context that can be used to make more granular
    # authorization decisions.
    member context : AWS::VerifiedPermissions::ContextDefinition::Type, "context", converter: AWS::VerifiedPermissions::ContextDefinition

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ", context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchIsAuthorizedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A series of `Allow` or `Deny` decisions for each request, and the
    # policies that produced them. These results are returned in the order
    # they were requested.
    member results : ::Array(AWS::VerifiedPermissions::BatchIsAuthorizedOutputItem), "results", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The decision, based on policy evaluation, from an individual
  # authorization request in a `BatchIsAuthorized` API request.
  class BatchIsAuthorizedOutputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The authorization request that initiated the decision.
    member request : AWS::VerifiedPermissions::BatchIsAuthorizedInputItem, "request", required: true

    # **Required.**
    # An authorization decision that indicates if the authorization request
    # should be allowed or denied.
    member decision : (AWS::VerifiedPermissions::Decision | ::String), "decision", converter: AWS::VerifiedPermissions::Converters::Decision, required: true

    # **Required.**
    # The list of determining policies used to make the authorization
    # decision. For example, if there are two matching policies, where one
    # is a forbid and the other is a permit, then the forbid policy will be
    # the determining policy. In the case of multiple matching permit
    # policies then there would be multiple determining policies. In the
    # case that no policies match, and hence the response is DENY, there
    # would be no determining policies.
    member determining_policies : ::Array(AWS::VerifiedPermissions::DeterminingPolicyItem), "determiningPolicies", required: true

    # **Required.**
    # Errors that occurred while making an authorization decision. For
    # example, a policy might reference an entity or attribute that doesn't
    # exist in the request.
    member errors : ::Array(AWS::VerifiedPermissions::EvaluationErrorItem), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " request="
      io << "[REDACTED]"
      io << ", decision="
      @decision.inspect(io)
      io << ", determining_policies="
      @determining_policies.inspect(io)
      io << ", errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchIsAuthorizedWithTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store. Policies in this policy store
    # will be used to make an authorization decision for the input.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # Specifies an identity (ID) token for the principal that you want to
    # authorize in each request. This token is provided to you by the
    # identity provider (IdP) associated with the specified identity source.
    # You must specify either an `accessToken`, an `identityToken`, or both.
    #
    # Must be an ID token. Verified Permissions returns an error if the
    # `token_use` claim in the submitted token isn't `id`.
    member identity_token : ::String, "identityToken"

    # Specifies an access token for the principal that you want to authorize
    # in each request. This token is provided to you by the identity
    # provider (IdP) associated with the specified identity source. You must
    # specify either an `accessToken`, an `identityToken`, or both.
    #
    # Must be an access token. Verified Permissions returns an error if the
    # `token_use` claim in the submitted token isn't `access`.
    member access_token : ::String, "accessToken"

    # (Optional) Specifies the list of resources and their associated
    # attributes that Verified Permissions can examine when evaluating the
    # policies. These additional entities and their attributes can be
    # referenced and checked by conditional elements in the policies in the
    # specified policy store.
    #
    # **Important:**
    #
    # You can't include principals in this parameter, only resource and
    # action entities. This parameter can't include any entities of a type
    # that matches the user or group entity types that you defined in your
    # identity source.
    #
    # - The `BatchIsAuthorizedWithToken` operation takes principal
    #   attributes from **only** the `identityToken` or `accessToken` passed
    #   to the operation.
    # - For action entities, you can include only their `Identifier` and
    #   `EntityType`.
    member entities : AWS::VerifiedPermissions::EntitiesDefinition::Type, "entities", converter: AWS::VerifiedPermissions::EntitiesDefinition

    # **Required.**
    # An array of up to 30 requests that you want Verified Permissions to
    # evaluate.
    member requests : ::Array(AWS::VerifiedPermissions::BatchIsAuthorizedWithTokenInputItem), "requests", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", identity_token="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", entities="
      io << "[REDACTED]"
      io << ", requests="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An authorization request that you include in a
  # `BatchIsAuthorizedWithToken` API request.
  class BatchIsAuthorizedWithTokenInputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the requested action to be authorized. For example,
    # `PhotoFlash::ReadPhoto`.
    member action : AWS::VerifiedPermissions::ActionIdentifier, "action"

    # Specifies the resource that you want an authorization decision for.
    # For example, `PhotoFlash::Photo`.
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    # Specifies additional context that can be used to make more granular
    # authorization decisions.
    member context : AWS::VerifiedPermissions::ContextDefinition::Type, "context", converter: AWS::VerifiedPermissions::ContextDefinition

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " action="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ", context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchIsAuthorizedWithTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A series of `Allow` or `Deny` decisions for each request, and the
    # policies that produced them. These results are returned in the order
    # they were requested.
    member results : ::Array(AWS::VerifiedPermissions::BatchIsAuthorizedWithTokenOutputItem), "results", required: true

    # The identifier of the principal in the ID or access token.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      io << "[REDACTED]"
      io << ", principal="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The decision, based on policy evaluation, from an individual
  # authorization request in a `BatchIsAuthorizedWithToken` API request.
  class BatchIsAuthorizedWithTokenOutputItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The authorization request that initiated the decision.
    member request : AWS::VerifiedPermissions::BatchIsAuthorizedWithTokenInputItem, "request", required: true

    # **Required.**
    # An authorization decision that indicates if the authorization request
    # should be allowed or denied.
    member decision : (AWS::VerifiedPermissions::Decision | ::String), "decision", converter: AWS::VerifiedPermissions::Converters::Decision, required: true

    # **Required.**
    # The list of determining policies used to make the authorization
    # decision. For example, if there are two matching policies, where one
    # is a forbid and the other is a permit, then the forbid policy will be
    # the determining policy. In the case of multiple matching permit
    # policies then there would be multiple determining policies. In the
    # case that no policies match, and hence the response is DENY, there
    # would be no determining policies.
    member determining_policies : ::Array(AWS::VerifiedPermissions::DeterminingPolicyItem), "determiningPolicies", required: true

    # **Required.**
    # Errors that occurred while making an authorization decision. For
    # example, a policy might reference an entity or attribute that doesn't
    # exist in the request.
    member errors : ::Array(AWS::VerifiedPermissions::EvaluationErrorItem), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " request="
      io << "[REDACTED]"
      io << ", decision="
      @decision.inspect(io)
      io << ", determining_policies="
      @determining_policies.inspect(io)
      io << ", errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The value of an entity's Cedar tag.
  #
  # This data type is used as a member of the
  # [EntityItem](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_EntityItem.html)
  # structure that forms the body of the `Entities` request parameter for the
  # [IsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorized.html),
  # [BatchIsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_BatchIsAuthorized.html),
  # [IsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html),
  # and
  # [BatchIsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_BatchIsAuthorizedWithToken.html)
  # operations.
  module CedarTagValue
    module Readers
      define_variant_readers(
        {as_boolean, Variants::Boolean, ::Bool},
        {as_entity_identifier, Variants::EntityIdentifier, AWS::VerifiedPermissions::EntityIdentifier},
        {as_long, Variants::Long, ::Int64},
        {as_string, Variants::String_, ::String},
        {as_set, Variants::Set_, ::Array(AWS::VerifiedPermissions::CedarTagValue::Type)},
        {as_record, Variants::Record, ::Hash(::String, AWS::VerifiedPermissions::CedarTagValue::Type)},
        {as_ipaddr, Variants::Ipaddr, ::String},
        {as_decimal, Variants::Decimal, ::String},
        {as_datetime, Variants::Datetime, ::String},
        {as_duration, Variants::Duration, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A Cedar tag value of
      # [Boolean](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-bool)
      # type.
      #
      # Example: `{"boolean": false}`
      class Boolean
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_boolean, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Cedar tag value of type
      # [EntityIdentifier](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_EntityIdentifier.html).
      #
      # Example: `{"entityIdentifier": { "entityId": "alice", "entityType":
      # "User"} }`
      class EntityIdentifier
        getter value : AWS::VerifiedPermissions::EntityIdentifier

        def initialize(@value : AWS::VerifiedPermissions::EntityIdentifier)
        end

        include Readers
        override_variant_reader(as_entity_identifier, AWS::VerifiedPermissions::EntityIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::EntityIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Cedar tag value of
      # [Long](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-long)
      # type.
      #
      # Example: `{"long": 0}`
      class Long
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Cedar tag value of
      # [String](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-string)
      # type.
      #
      # Example: `{"string": "abc"}`
      class String_
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Cedar tag value of
      # [Set](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-set)
      # type.
      #
      # Example: `{"set": [ { "string": "abc" } ] }`
      class Set_
        getter value : ::Array(AWS::VerifiedPermissions::CedarTagValue::Type)

        def initialize(@value : ::Array(AWS::VerifiedPermissions::CedarTagValue::Type))
        end

        include Readers
        override_variant_reader(as_set, ::Array(AWS::VerifiedPermissions::CedarTagValue::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::VerifiedPermissions::CedarTagValue::Type
          pull.read_array { arr << AWS::VerifiedPermissions::CedarTagValue.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::VerifiedPermissions::CedarTagValue::JSONArrayConverter.to_json(value, json)
        end
      end

      # A Cedar tag value of
      # [Record](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-record)
      # type.
      #
      # Example: `{"record": { "keyName": {} } }`
      class Record
        getter value : ::Hash(::String, AWS::VerifiedPermissions::CedarTagValue::Type)

        def initialize(@value : ::Hash(::String, AWS::VerifiedPermissions::CedarTagValue::Type))
        end

        include Readers
        override_variant_reader(as_record, ::Hash(::String, AWS::VerifiedPermissions::CedarTagValue::Type))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => AWS::VerifiedPermissions::CedarTagValue::Type
          pull.read_object do |__key|
            h[__key] = AWS::VerifiedPermissions::CedarTagValue.from_json(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          AWS::VerifiedPermissions::CedarTagValue::JSONHashValueConverter.to_json(value, json)
        end
      end

      # A Cedar tag value of
      # [ipaddr](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-ipaddr)
      # type.
      #
      # Example: `{"ip": "10.50.0.0/24"}`
      class Ipaddr
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_ipaddr, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Cedar tag value of
      # [decimal](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-decimal)
      # type.
      #
      # Example: `{"decimal": "-2.0"}`
      class Decimal
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_decimal, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Cedar tag value of
      # [datetime](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-datetime)
      # type.
      #
      # Example: `{"datetime": "2025-11-04T11:35:00.000+0100"}`
      class Datetime
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_datetime, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Cedar tag value of
      # [duration](https://docs.cedarpolicy.com/policies/syntax-datatypes.html#datatype-duration)
      # type.
      #
      # Example: `{"duration": "-1d12h"}`
      class Duration
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_duration, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Boolean | Variants::EntityIdentifier | Variants::Long | Variants::String_ | Variants::Set_ | Variants::Record | Variants::Ipaddr | Variants::Decimal | Variants::Datetime | Variants::Duration | Unknown

    define_variant_factories(
      {boolean, Boolean, ::Bool},
      {entity_identifier, EntityIdentifier, AWS::VerifiedPermissions::EntityIdentifier},
      {long, Long, ::Int64},
      {string, String_, ::String},
      {set, Set_, ::Array(AWS::VerifiedPermissions::CedarTagValue::Type)},
      {record, Record, ::Hash(::String, AWS::VerifiedPermissions::CedarTagValue::Type)},
      {ipaddr, Ipaddr, ::String},
      {decimal, Decimal, ::String},
      {datetime, Datetime, ::String},
      {duration, Duration, ::String},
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
                 when "boolean"          then Variants::Boolean.new(pull)
                 when "entityIdentifier" then Variants::EntityIdentifier.new(pull)
                 when "long"             then Variants::Long.new(pull)
                 when "string"           then Variants::String_.new(pull)
                 when "set"              then Variants::Set_.new(pull)
                 when "record"           then Variants::Record.new(pull)
                 when "ipaddr"           then Variants::Ipaddr.new(pull)
                 when "decimal"          then Variants::Decimal.new(pull)
                 when "datetime"         then Variants::Datetime.new(pull)
                 when "duration"         then Variants::Duration.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CedarTagValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CedarTagValue",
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
              in Variants::Boolean          then "boolean"
              in Variants::EntityIdentifier then "entityIdentifier"
              in Variants::Long             then "long"
              in Variants::String_          then "string"
              in Variants::Set_             then "set"
              in Variants::Record           then "record"
              in Variants::Ipaddr           then "ipaddr"
              in Variants::Decimal          then "decimal"
              in Variants::Datetime         then "datetime"
              in Variants::Duration         then "duration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::CedarTagValue::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::CedarTagValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::CedarTagValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::CedarTagValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::CedarTagValue.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::CedarVersion, CedarVersion,
    {Cedar2, "CEDAR_2", ""},
    {Cedar4, "CEDAR_4", ""},
  )

  # The type of entity that a policy store maps to groups from an Amazon
  # Cognito user pool identity source.
  #
  # This data type is part of a
  # [CognitoUserPoolConfiguration](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CognitoUserPoolConfiguration.html)
  # structure and is a request parameter in
  # [CreateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreateIdentitySource.html).
  class CognitoGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schema entity type that's mapped to the user pool
    # group. Defaults to `AWS::CognitoGroup`.
    member group_entity_type : ::String, "groupEntityType", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " group_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The type of entity that a policy store maps to groups from an Amazon
  # Cognito user pool identity source.
  #
  # This data type is part of an
  # [CognitoUserPoolConfigurationDetail](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CognitoUserPoolConfigurationItem.html)
  # structure and is a response parameter to
  # [GetIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetIdentitySource.html).
  class CognitoGroupConfigurationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the schema entity type that's mapped to the user pool
    # group. Defaults to `AWS::CognitoGroup`.
    member group_entity_type : ::String, "groupEntityType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " group_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The type of entity that a policy store maps to groups from an Amazon
  # Cognito user pool identity source.
  #
  # This data type is part of an
  # [CognitoUserPoolConfigurationItem](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CognitoUserPoolConfigurationDetail.html)
  # structure and is a response parameter to
  # [ListIdentitySources](http://forums.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentitySources.html).
  class CognitoGroupConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the schema entity type that's mapped to the user pool
    # group. Defaults to `AWS::CognitoGroup`.
    member group_entity_type : ::String, "groupEntityType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " group_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration for an identity source that represents a connection to
  # an Amazon Cognito user pool used as an identity provider for Verified
  # Permissions.
  #
  # This data type part of a
  # [Configuration](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_Configuration.html)
  # structure that is used as a parameter to
  # [CreateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreateIdentitySource.html).
  #
  # Example:`"CognitoUserPoolConfiguration":{"UserPoolArn":"arn:aws:cognito-idp:us-east-1:123456789012:userpool/us-east-1_1a2b3c4d5","ClientIds":
  # ["a1b2c3d4e5f6g7h8i9j0kalbmc"],"groupConfiguration": {"groupEntityType":
  # "MyCorp::Group"}}`
  class CognitoUserPoolConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the Amazon Cognito user pool that contains the identities to be
    # authorized.
    #
    # Example: `"UserPoolArn":
    # "arn:aws:cognito-idp:us-east-1:123456789012:userpool/us-east-1_1a2b3c4d5"`
    member user_pool_arn : ::String, "userPoolArn", required: true

    # The unique application client IDs that are associated with the
    # specified Amazon Cognito user pool.
    #
    # Example: `"ClientIds": ["&ExampleCogClientId;"]`
    member client_ids : ::Array(::String), "clientIds"

    # The type of entity that a policy store maps to groups from an Amazon
    # Cognito user pool identity source.
    member group_configuration : AWS::VerifiedPermissions::CognitoGroupConfiguration, "groupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_arn="
      @user_pool_arn.inspect(io)
      io << ", client_ids="
      io << "[REDACTED]"
      io << ", group_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration for an identity source that represents a connection to
  # an Amazon Cognito user pool used as an identity provider for Verified
  # Permissions.
  #
  # This data type is used as a field that is part of an
  # [ConfigurationDetail](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ConfigurationDetail.html)
  # structure that is part of the response to
  # [GetIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetIdentitySource.html).
  #
  # Example:`"CognitoUserPoolConfiguration":{"UserPoolArn":"arn:aws:cognito-idp:us-east-1:123456789012:userpool/us-east-1_1a2b3c4d5","ClientIds":
  # ["a1b2c3d4e5f6g7h8i9j0kalbmc"],"groupConfiguration": {"groupEntityType":
  # "MyCorp::Group"}}`
  class CognitoUserPoolConfigurationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the Amazon Cognito user pool that contains the identities to be
    # authorized.
    #
    # Example: `"userPoolArn":
    # "arn:aws:cognito-idp:us-east-1:123456789012:userpool/us-east-1_1a2b3c4d5"`
    member user_pool_arn : ::String, "userPoolArn", required: true

    # **Required.**
    # The unique application client IDs that are associated with the
    # specified Amazon Cognito user pool.
    #
    # Example: `"clientIds": ["&ExampleCogClientId;"]`
    member client_ids : ::Array(::String), "clientIds", required: true

    # **Required.**
    # The OpenID Connect (OIDC) `issuer` ID of the Amazon Cognito user pool
    # that contains the identities to be authorized.
    #
    # Example: `"issuer":
    # "https://cognito-idp.us-east-1.amazonaws.com/us-east-1_1a2b3c4d5"`
    member issuer : ::String, "issuer", required: true

    # The type of entity that a policy store maps to groups from an Amazon
    # Cognito user pool identity source.
    member group_configuration : AWS::VerifiedPermissions::CognitoGroupConfigurationDetail, "groupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_arn="
      @user_pool_arn.inspect(io)
      io << ", client_ids="
      io << "[REDACTED]"
      io << ", issuer="
      @issuer.inspect(io)
      io << ", group_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration for an identity source that represents a connection to
  # an Amazon Cognito user pool used as an identity provider for Verified
  # Permissions.
  #
  # This data type is used as a field that is part of the
  # [ConfigurationItem](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ConfigurationItem.html)
  # structure that is part of the response to
  # [ListIdentitySources](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentitySources.html).
  #
  # Example:`"CognitoUserPoolConfiguration":{"UserPoolArn":"arn:aws:cognito-idp:us-east-1:123456789012:userpool/us-east-1_1a2b3c4d5","ClientIds":
  # ["a1b2c3d4e5f6g7h8i9j0kalbmc"],"groupConfiguration": {"groupEntityType":
  # "MyCorp::Group"}}`
  class CognitoUserPoolConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the Amazon Cognito user pool that contains the identities to be
    # authorized.
    #
    # Example: `"userPoolArn":
    # "arn:aws:cognito-idp:us-east-1:123456789012:userpool/us-east-1_1a2b3c4d5"`
    member user_pool_arn : ::String, "userPoolArn", required: true

    # **Required.**
    # The unique application client IDs that are associated with the
    # specified Amazon Cognito user pool.
    #
    # Example: `"clientIds": ["&ExampleCogClientId;"]`
    member client_ids : ::Array(::String), "clientIds", required: true

    # **Required.**
    # The OpenID Connect (OIDC) `issuer` ID of the Amazon Cognito user pool
    # that contains the identities to be authorized.
    #
    # Example: `"issuer":
    # "https://cognito-idp.us-east-1.amazonaws.com/us-east-1_1a2b3c4d5"`
    member issuer : ::String, "issuer", required: true

    # The type of entity that a policy store maps to groups from an Amazon
    # Cognito user pool identity source.
    member group_configuration : AWS::VerifiedPermissions::CognitoGroupConfigurationItem, "groupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_arn="
      @user_pool_arn.inspect(io)
      io << ", client_ids="
      io << "[REDACTED]"
      io << ", issuer="
      @issuer.inspect(io)
      io << ", group_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configuration information used when creating a new identity
  # source.
  #
  # This data type is used as a request parameter for the
  # [CreateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreateIdentitySource.html)
  # operation.
  module Configuration
    module Readers
      define_variant_readers(
        {as_cognito_user_pool_configuration, Variants::CognitoUserPoolConfiguration, AWS::VerifiedPermissions::CognitoUserPoolConfiguration},
        {as_open_id_connect_configuration, Variants::OpenIdConnectConfiguration, AWS::VerifiedPermissions::OpenIdConnectConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configuration details of a Amazon Cognito user pool that
      # Verified Permissions can use as a source of authenticated identities
      # as entities. It specifies the [Amazon Resource Name
      # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
      # of a Amazon Cognito user pool and one or more application client IDs.
      #
      # Example:
      # `"configuration":{"cognitoUserPoolConfiguration":{"userPoolArn":"arn:aws:cognito-idp:us-east-1:123456789012:userpool/us-east-1_1a2b3c4d5","clientIds":
      # ["a1b2c3d4e5f6g7h8i9j0kalbmc"],"groupConfiguration":
      # {"groupEntityType": "MyCorp::Group"}}}`
      class CognitoUserPoolConfiguration
        getter value : AWS::VerifiedPermissions::CognitoUserPoolConfiguration

        def initialize(@value : AWS::VerifiedPermissions::CognitoUserPoolConfiguration)
        end

        include Readers
        override_variant_reader(as_cognito_user_pool_configuration, AWS::VerifiedPermissions::CognitoUserPoolConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::CognitoUserPoolConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configuration details of an OpenID Connect (OIDC) identity
      # provider, or identity source, that Verified Permissions can use to
      # generate entities from authenticated identities. It specifies the
      # issuer URL, token type that you want to use, and policy store entity
      # details.
      #
      # Example:`"configuration":{"openIdConnectConfiguration":{"issuer":"https://auth.example.com","tokenSelection":{"accessTokenOnly":{"audiences":["https://myapp.example.com","https://myapp2.example.com"],"principalIdClaim":"sub"}},"entityIdPrefix":"MyOIDCProvider","groupConfiguration":{"groupClaim":"groups","groupEntityType":"MyCorp::UserGroup"}}}`
      class OpenIdConnectConfiguration
        getter value : AWS::VerifiedPermissions::OpenIdConnectConfiguration

        def initialize(@value : AWS::VerifiedPermissions::OpenIdConnectConfiguration)
        end

        include Readers
        override_variant_reader(as_open_id_connect_configuration, AWS::VerifiedPermissions::OpenIdConnectConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::OpenIdConnectConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CognitoUserPoolConfiguration | Variants::OpenIdConnectConfiguration | Unknown

    define_variant_factories(
      {cognito_user_pool_configuration, CognitoUserPoolConfiguration, AWS::VerifiedPermissions::CognitoUserPoolConfiguration},
      {open_id_connect_configuration, OpenIdConnectConfiguration, AWS::VerifiedPermissions::OpenIdConnectConfiguration},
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
                 when "cognitoUserPoolConfiguration" then Variants::CognitoUserPoolConfiguration.new(pull)
                 when "openIdConnectConfiguration"   then Variants::OpenIdConnectConfiguration.new(pull)
                 else                                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Configuration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Configuration",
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
              in Variants::CognitoUserPoolConfiguration then "cognitoUserPoolConfiguration"
              in Variants::OpenIdConnectConfiguration   then "openIdConnectConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::Configuration::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::Configuration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::Configuration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::Configuration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::Configuration.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains configuration information about an identity source.
  #
  # This data type is a response parameter to the
  # [GetIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetIdentitySource.html)
  # operation.
  module ConfigurationDetail
    module Readers
      define_variant_readers(
        {as_cognito_user_pool_configuration, Variants::CognitoUserPoolConfiguration, AWS::VerifiedPermissions::CognitoUserPoolConfigurationDetail},
        {as_open_id_connect_configuration, Variants::OpenIdConnectConfiguration, AWS::VerifiedPermissions::OpenIdConnectConfigurationDetail},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configuration details of a Amazon Cognito user pool that
      # Verified Permissions can use as a source of authenticated identities
      # as entities. It specifies the [Amazon Resource Name
      # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
      # of a Amazon Cognito user pool, the policy store entity that you want
      # to assign to user groups, and one or more application client IDs.
      #
      # Example:
      # `"configuration":{"cognitoUserPoolConfiguration":{"userPoolArn":"arn:aws:cognito-idp:us-east-1:123456789012:userpool/us-east-1_1a2b3c4d5","clientIds":
      # ["a1b2c3d4e5f6g7h8i9j0kalbmc"],"groupConfiguration":
      # {"groupEntityType": "MyCorp::Group"}}}`
      class CognitoUserPoolConfiguration
        getter value : AWS::VerifiedPermissions::CognitoUserPoolConfigurationDetail

        def initialize(@value : AWS::VerifiedPermissions::CognitoUserPoolConfigurationDetail)
        end

        include Readers
        override_variant_reader(as_cognito_user_pool_configuration, AWS::VerifiedPermissions::CognitoUserPoolConfigurationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::CognitoUserPoolConfigurationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configuration details of an OpenID Connect (OIDC) identity
      # provider, or identity source, that Verified Permissions can use to
      # generate entities from authenticated identities. It specifies the
      # issuer URL, token type that you want to use, and policy store entity
      # details.
      #
      # Example:`"configuration":{"openIdConnectConfiguration":{"issuer":"https://auth.example.com","tokenSelection":{"accessTokenOnly":{"audiences":["https://myapp.example.com","https://myapp2.example.com"],"principalIdClaim":"sub"}},"entityIdPrefix":"MyOIDCProvider","groupConfiguration":{"groupClaim":"groups","groupEntityType":"MyCorp::UserGroup"}}}`
      class OpenIdConnectConfiguration
        getter value : AWS::VerifiedPermissions::OpenIdConnectConfigurationDetail

        def initialize(@value : AWS::VerifiedPermissions::OpenIdConnectConfigurationDetail)
        end

        include Readers
        override_variant_reader(as_open_id_connect_configuration, AWS::VerifiedPermissions::OpenIdConnectConfigurationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::OpenIdConnectConfigurationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CognitoUserPoolConfiguration | Variants::OpenIdConnectConfiguration | Unknown

    define_variant_factories(
      {cognito_user_pool_configuration, CognitoUserPoolConfiguration, AWS::VerifiedPermissions::CognitoUserPoolConfigurationDetail},
      {open_id_connect_configuration, OpenIdConnectConfiguration, AWS::VerifiedPermissions::OpenIdConnectConfigurationDetail},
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
                 when "cognitoUserPoolConfiguration" then Variants::CognitoUserPoolConfiguration.new(pull)
                 when "openIdConnectConfiguration"   then Variants::OpenIdConnectConfiguration.new(pull)
                 else                                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConfigurationDetail",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConfigurationDetail",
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
              in Variants::CognitoUserPoolConfiguration then "cognitoUserPoolConfiguration"
              in Variants::OpenIdConnectConfiguration   then "openIdConnectConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::ConfigurationDetail::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::ConfigurationDetail.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::ConfigurationDetail.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::ConfigurationDetail.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::ConfigurationDetail.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains configuration information about an identity source.
  #
  # This data type is a response parameter to the
  # [ListIdentitySources](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentitySources.html)
  # operation.
  module ConfigurationItem
    module Readers
      define_variant_readers(
        {as_cognito_user_pool_configuration, Variants::CognitoUserPoolConfiguration, AWS::VerifiedPermissions::CognitoUserPoolConfigurationItem},
        {as_open_id_connect_configuration, Variants::OpenIdConnectConfiguration, AWS::VerifiedPermissions::OpenIdConnectConfigurationItem},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configuration details of a Amazon Cognito user pool that
      # Verified Permissions can use as a source of authenticated identities
      # as entities. It specifies the [Amazon Resource Name
      # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
      # of a Amazon Cognito user pool, the policy store entity that you want
      # to assign to user groups, and one or more application client IDs.
      #
      # Example:
      # `"configuration":{"cognitoUserPoolConfiguration":{"userPoolArn":"arn:aws:cognito-idp:us-east-1:123456789012:userpool/us-east-1_1a2b3c4d5","clientIds":
      # ["a1b2c3d4e5f6g7h8i9j0kalbmc"],"groupConfiguration":
      # {"groupEntityType": "MyCorp::Group"}}}`
      class CognitoUserPoolConfiguration
        getter value : AWS::VerifiedPermissions::CognitoUserPoolConfigurationItem

        def initialize(@value : AWS::VerifiedPermissions::CognitoUserPoolConfigurationItem)
        end

        include Readers
        override_variant_reader(as_cognito_user_pool_configuration, AWS::VerifiedPermissions::CognitoUserPoolConfigurationItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::CognitoUserPoolConfigurationItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configuration details of an OpenID Connect (OIDC) identity
      # provider, or identity source, that Verified Permissions can use to
      # generate entities from authenticated identities. It specifies the
      # issuer URL, token type that you want to use, and policy store entity
      # details.
      #
      # Example:`"configuration":{"openIdConnectConfiguration":{"issuer":"https://auth.example.com","tokenSelection":{"accessTokenOnly":{"audiences":["https://myapp.example.com","https://myapp2.example.com"],"principalIdClaim":"sub"}},"entityIdPrefix":"MyOIDCProvider","groupConfiguration":{"groupClaim":"groups","groupEntityType":"MyCorp::UserGroup"}}}`
      class OpenIdConnectConfiguration
        getter value : AWS::VerifiedPermissions::OpenIdConnectConfigurationItem

        def initialize(@value : AWS::VerifiedPermissions::OpenIdConnectConfigurationItem)
        end

        include Readers
        override_variant_reader(as_open_id_connect_configuration, AWS::VerifiedPermissions::OpenIdConnectConfigurationItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::OpenIdConnectConfigurationItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CognitoUserPoolConfiguration | Variants::OpenIdConnectConfiguration | Unknown

    define_variant_factories(
      {cognito_user_pool_configuration, CognitoUserPoolConfiguration, AWS::VerifiedPermissions::CognitoUserPoolConfigurationItem},
      {open_id_connect_configuration, OpenIdConnectConfiguration, AWS::VerifiedPermissions::OpenIdConnectConfigurationItem},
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
                 when "cognitoUserPoolConfiguration" then Variants::CognitoUserPoolConfiguration.new(pull)
                 when "openIdConnectConfiguration"   then Variants::OpenIdConnectConfiguration.new(pull)
                 else                                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ConfigurationItem",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ConfigurationItem",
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
              in Variants::CognitoUserPoolConfiguration then "cognitoUserPoolConfiguration"
              in Variants::OpenIdConnectConfiguration   then "openIdConnectConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::ConfigurationItem::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::ConfigurationItem.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::ConfigurationItem.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::ConfigurationItem.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::ConfigurationItem.to_json(__v, json) } }
        end
      end
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The list of resources referenced with this failed request.
    member resources : ::Array(AWS::VerifiedPermissions::ResourceConflict), "resources"

    define_shape_methods
  end

  # The request failed because another request to modify a resource occurred
  # at the same time.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Contains additional details about the context of the request. Verified
  # Permissions evaluates this information in an authorization request as part
  # of the `when` and `unless` clauses in a policy.
  #
  # This data type is used as a request parameter for the
  # [IsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorized.html),
  # [BatchIsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_BatchIsAuthorized.html),
  # and
  # [IsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html)
  # operations.
  #
  # If you're passing context as part of the request, exactly one instance of
  # `context` must be passed. If you don't want to pass context, omit the
  # `context` parameter from your request rather than sending `context {}`.
  #
  # Example: `"context":{"contextMap":{"":{"boolean":true},"":{"long":1234}}}`
  module ContextDefinition
    module Readers
      define_variant_readers(
        {as_context_map, Variants::ContextMap, ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type)},
        {as_cedar_json, Variants::CedarJson, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An list of attributes that are needed to successfully evaluate an
      # authorization request. Each attribute in this array must include a map
      # of a data type and its value.
      #
      # Example: `"contextMap":{"":{"boolean":true},"":{"long":1234}}`
      class ContextMap
        getter value : ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type)

        def initialize(@value : ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type))
        end

        include Readers
        override_variant_reader(as_context_map, ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => AWS::VerifiedPermissions::AttributeValue::Type
          pull.read_object do |__key|
            h[__key] = AWS::VerifiedPermissions::AttributeValue.from_json(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          AWS::VerifiedPermissions::AttributeValue::JSONHashValueConverter.to_json(value, json)
        end
      end

      # A Cedar JSON string representation of the context needed to
      # successfully evaluate an authorization request.
      #
      # Example: `{"cedarJson":"{\"\": true, \"\": 1234}" }`
      class CedarJson
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_cedar_json, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ContextMap | Variants::CedarJson | Unknown

    define_variant_factories(
      {context_map, ContextMap, ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type)},
      {cedar_json, CedarJson, ::String},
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
                 when "contextMap" then Variants::ContextMap.new(pull)
                 when "cedarJson"  then Variants::CedarJson.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContextDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContextDefinition",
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
              in Variants::ContextMap then "contextMap"
              in Variants::CedarJson  then "cedarJson"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::ContextDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::ContextDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::ContextDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::ContextDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::ContextDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  class CreateIdentitySourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a unique, case-sensitive ID that you provide to ensure the
    # idempotency of the request. This lets you safely retry the request
    # without accidentally performing the same operation a second time.
    # Passing the same value to a later call to an operation requires that
    # you also pass the same value for all other parameters. We recommend
    # that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an `ConflictException`
    # error.
    #
    # Verified Permissions recognizes a `ClientToken` for eight hours. After
    # eight hours, the next request with the same parameters performs the
    # operation again regardless of the value of `ClientToken`.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Specifies the ID of the policy store in which you want to store this
    # identity source. Only policies and requests made using this policy
    # store can reference identities from the identity provider configured
    # in the new identity source.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the details required to communicate with the identity
    # provider (IdP) associated with this identity source.
    member configuration : AWS::VerifiedPermissions::Configuration::Type, "configuration", converter: AWS::VerifiedPermissions::Configuration, required: true

    # Specifies the namespace and data type of the principals generated for
    # identities authenticated by the new identity source.
    member principal_entity_type : ::String, "principalEntityType"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", policy_store_id="
      @policy_store_id.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", principal_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateIdentitySourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time the identity source was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique ID of the new identity source.
    member identity_source_id : ::String, "identitySourceId", required: true

    # **Required.**
    # The date and time the identity source was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the policy store that contains the identity source.
    member policy_store_id : ::String, "policyStoreId", required: true

    define_shape_methods
  end

  class CreatePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a unique, case-sensitive ID that you provide to ensure the
    # idempotency of the request. This lets you safely retry the request
    # without accidentally performing the same operation a second time.
    # Passing the same value to a later call to an operation requires that
    # you also pass the same value for all other parameters. We recommend
    # that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an `ConflictException`
    # error.
    #
    # Verified Permissions recognizes a `ClientToken` for eight hours. After
    # eight hours, the next request with the same parameters performs the
    # operation again regardless of the value of `ClientToken`.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Specifies the `PolicyStoreId` of the policy store you want to store
    # the policy in.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # A structure that specifies the policy type and content to use for the
    # new policy. You must include either a static or a templateLinked
    # element. The policy content must be written in the Cedar policy
    # language.
    member definition : AWS::VerifiedPermissions::PolicyDefinition::Type, "definition", converter: AWS::VerifiedPermissions::PolicyDefinition, required: true

    # Specifies a name for the policy that is unique among all policies
    # within the policy store. You can use the name in place of the policy
    # ID in API operations that reference the policy. The name must be
    # prefixed with `name/`.
    #
    # If you specify a name that is already associated with another policy
    # in the policy store, you receive a `ConflictException` error.
    member name : ::String, "name"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", policy_store_id="
      @policy_store_id.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class CreatePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy store that contains the new policy.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The unique ID of the new policy.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The policy type of the new policy.
    member policy_type : (AWS::VerifiedPermissions::PolicyType | ::String), "policyType", converter: AWS::VerifiedPermissions::Converters::PolicyType, required: true

    # **Required.**
    # The date and time the policy was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the policy was last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The principal specified in the new policy's scope. This response
    # element isn't present when `principal` isn't specified in the policy
    # content.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    # The resource specified in the new policy's scope. This response
    # element isn't present when the `resource` isn't specified in the
    # policy content.
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    # The action that a policy permits or forbids. For example, `{"actions":
    # [{"actionId": "ViewPhoto", "actionType": "PhotoFlash::Action"},
    # {"entityID": "SharePhoto", "entityType": "PhotoFlash::Action"}]}`.
    member actions : ::Array(AWS::VerifiedPermissions::ActionIdentifier), "actions"

    # The effect of the decision that a policy returns to an authorization
    # request. For example, `"effect": "Permit"`.
    member effect : (AWS::VerifiedPermissions::PolicyEffect | ::String), "effect", converter: AWS::VerifiedPermissions::Converters::PolicyEffect

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", policy_id="
      @policy_id.inspect(io)
      io << ", policy_type="
      @policy_type.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", principal="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ", actions="
      io << "[REDACTED]"
      io << ", effect="
      @effect.inspect(io)
      io << ">"
    end
  end

  class CreatePolicyStoreAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the policy store alias to create. The name must
    # be unique within your Amazon Web Services account and Amazon Web
    # Services Region.
    #
    # **Note:**
    #
    # The alias name must always be prefixed with `policy-store-alias/`.
    member alias_name : ::String, "aliasName", required: true

    # **Required.**
    # Specifies the ID of the policy store to associate with the alias.
    #
    # **Note:**
    #
    # The associated policy store must be specified using its ID. The alias
    # name cannot be used.
    member policy_store_id : ::String, "policyStoreId", required: true

    define_shape_methods
  end

  class CreatePolicyStoreAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the policy store alias.
    member alias_name : ::String, "aliasName", required: true

    # **Required.**
    # The ID of the policy store associated with the alias.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy store alias.
    member alias_arn : ::String, "aliasArn", required: true

    # **Required.**
    # The date and time the policy store alias was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class CreatePolicyStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a unique, case-sensitive ID that you provide to ensure the
    # idempotency of the request. This lets you safely retry the request
    # without accidentally performing the same operation a second time.
    # Passing the same value to a later call to an operation requires that
    # you also pass the same value for all other parameters. We recommend
    # that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an `ConflictException`
    # error.
    #
    # Verified Permissions recognizes a `ClientToken` for eight hours. After
    # eight hours, the next request with the same parameters performs the
    # operation again regardless of the value of `ClientToken`.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Specifies the validation setting for this policy store.
    #
    # Currently, the only valid and required value is `Mode`.
    #
    # **Important:**
    #
    # We recommend that you turn on `STRICT` mode only after you define a
    # schema. If a schema doesn't exist, then `STRICT` mode causes any
    # policy to fail validation, and Verified Permissions rejects the
    # policy. You can turn off validation by using the
    # [UpdatePolicyStore](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicyStore).
    # Then, when you have a schema defined, use
    # [UpdatePolicyStore](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicyStore)
    # again to turn validation back on.
    member validation_settings : AWS::VerifiedPermissions::ValidationSettings, "validationSettings", required: true

    # Descriptive text that you can provide to help with identification of
    # the current policy store.
    member description : ::String, "description"

    # Specifies whether the policy store can be deleted. If enabled, the
    # policy store can't be deleted.
    #
    # The default state is `DISABLED`.
    member deletion_protection : (AWS::VerifiedPermissions::DeletionProtection | ::String), "deletionProtection", converter: AWS::VerifiedPermissions::Converters::DeletionProtection

    # Specifies the encryption settings used to encrypt the policy store and
    # their child resources. Allows for the ability to use a customer owned
    # KMS key for encryption of data.
    #
    # This is an optional field to be used when providing a customer-managed
    # KMS key for encryption.
    member encryption_settings : AWS::VerifiedPermissions::EncryptionSettings::Type, "encryptionSettings", converter: AWS::VerifiedPermissions::EncryptionSettings

    # The list of key-value pairs to associate with the policy store.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", validation_settings="
      @validation_settings.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", encryption_settings="
      @encryption_settings.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreatePolicyStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the new policy store.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the new policy store.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time the policy store was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the policy store was last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class CreatePolicyTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies a unique, case-sensitive ID that you provide to ensure the
    # idempotency of the request. This lets you safely retry the request
    # without accidentally performing the same operation a second time.
    # Passing the same value to a later call to an operation requires that
    # you also pass the same value for all other parameters. We recommend
    # that you use a [UUID type of
    # value.](https://wikipedia.org/wiki/Universally_unique_identifier).
    #
    # If you don't provide this value, then Amazon Web Services generates a
    # random one for you.
    #
    # If you retry the operation with the same `ClientToken`, but with
    # different parameters, the retry fails with an `ConflictException`
    # error.
    #
    # Verified Permissions recognizes a `ClientToken` for eight hours. After
    # eight hours, the next request with the same parameters performs the
    # operation again regardless of the value of `ClientToken`.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The ID of the policy store in which to create the policy template.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # Specifies a description for the policy template.
    member description : ::String, "description"

    # **Required.**
    # Specifies the content that you want to use for the new policy
    # template, written in the Cedar policy language.
    member statement : ::String, "statement", required: true

    # Specifies a name for the policy template that is unique among all
    # policy templates within the policy store. You can use the name in
    # place of the policy template ID in API operations that reference the
    # policy template. The name must be prefixed with `name/`.
    #
    # If you specify a name that is already associated with another policy
    # template in the policy store, you receive a `ConflictException` error.
    member name : ::String, "name"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", policy_store_id="
      @policy_store_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", statement="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class CreatePolicyTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy store that contains the policy template.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The unique ID of the new policy template.
    member policy_template_id : ::String, "policyTemplateId", required: true

    # **Required.**
    # The date and time the policy template was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the policy template was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::Decision, Decision,
    {Allow, "ALLOW", ""},
    {Deny, "DENY", ""},
  )

  class DeleteIdentitySourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the identity source
    # that you want to delete.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the ID of the identity source that you want to delete.
    member identity_source_id : ::String, "identitySourceId", required: true

    define_shape_methods
  end

  class DeleteIdentitySourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the policy that you
    # want to delete.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the ID of the policy that you want to delete.
    #
    # You can use the policy name in place of the policy ID. When using a
    # name, prefix it with `name/`. For example:
    #
    # - ID: `SPEXAMPLEabcdefg111111`
    # - Name: `name/example-policy`
    member policy_id : ::String, "policyId", required: true

    define_shape_methods
  end

  class DeletePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePolicyStoreAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the policy store alias that you want to delete.
    #
    # **Note:**
    #
    # The alias name must always be prefixed with `policy-store-alias/`.
    member alias_name : ::String, "aliasName", required: true

    # Specifies the deletion mode for the policy store alias. The valid
    # values are:
    #
    # - **SoftDelete** – The policy store alias enters the
    #   `PendingDeletion` state. This is the default behavior when no
    #   `deletionMode` is specified.
    # - **HardDelete** – The policy store alias is immediately deleted,
    #   bypassing the `PendingDeletion` state.
    member deletion_mode : (AWS::VerifiedPermissions::DeletionMode | ::String), "deletionMode", converter: AWS::VerifiedPermissions::Converters::DeletionMode

    define_shape_methods
  end

  class DeletePolicyStoreAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePolicyStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that you want to delete.
    #
    # **Note:**
    #
    # To specify a policy store, the alias name cannot be used. Only the ID
    # can be used.
    member policy_store_id : ::String, "policyStoreId", required: true

    define_shape_methods
  end

  class DeletePolicyStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePolicyTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the policy template
    # that you want to delete.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the ID of the policy template that you want to delete.
    #
    # You can use the policy template name in place of the policy template
    # ID. When using a name, prefix it with `name/`. For example:
    #
    # - ID: `PTEXAMPLEabcdefg111111`
    # - Name: `name/example-policy-template`
    member policy_template_id : ::String, "policyTemplateId", required: true

    define_shape_methods
  end

  class DeletePolicyTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The deletion mode for a resource. The valid values are:
  #
  # - **SoftDelete** – The resource enters the `PendingDeletion` state.
  #   This is the default behavior.
  # - **HardDelete** – The resource is immediately deleted, bypassing the
  #   `PendingDeletion` state.
  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::DeletionMode, DeletionMode,
    {SoftDelete, "SoftDelete", ""},
    {HardDelete, "HardDelete", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::DeletionProtection, DeletionProtection,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Contains information about one of the policies that determined an
  # authorization decision.
  #
  # This data type is used as an element in a response parameter for the
  # [IsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorized.html),
  # [BatchIsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_BatchIsAuthorized.html),
  # and
  # [IsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html)
  # operations.
  #
  # Example: `"determiningPolicies":[{"policyId":"SPEXAMPLEabcdefg111111"}]`
  class DeterminingPolicyItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Id of a policy that determined to an authorization decision.
    #
    # Example: `"policyId":"SPEXAMPLEabcdefg111111"`
    member policy_id : ::String, "policyId", required: true

    define_shape_methods
  end

  # A structure that contains the encryption configuration for the policy
  # store and child resources.
  #
  # This data type is used as a request parameter in the
  # [CreatePolicyStore](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreatePolicyStore.html)
  # operation.
  module EncryptionSettings
    module Readers
      define_variant_readers(
        {as_kms_encryption_settings, Variants::KmsEncryptionSettings, AWS::VerifiedPermissions::KmsEncryptionSettings},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The KMS encryption settings for this policy store to encrypt data
      # with. It will contain the customer-managed KMS key, and a user-defined
      # encryption context.
      class KmsEncryptionSettings
        getter value : AWS::VerifiedPermissions::KmsEncryptionSettings

        def initialize(@value : AWS::VerifiedPermissions::KmsEncryptionSettings)
        end

        include Readers
        override_variant_reader(as_kms_encryption_settings, AWS::VerifiedPermissions::KmsEncryptionSettings)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::KmsEncryptionSettings.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # This is the default encryption setting. The policy store uses an
      # Amazon Web Services owned key for encrypting data.
      class Default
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

    alias Type = Variants::KmsEncryptionSettings | Variants::Default | Unknown

    define_variant_factories(
      {kms_encryption_settings, KmsEncryptionSettings, AWS::VerifiedPermissions::KmsEncryptionSettings},
      {default, Default, ::Nil},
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
                 when "kmsEncryptionSettings" then Variants::KmsEncryptionSettings.new(pull)
                 when "default"               then Variants::Default.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EncryptionSettings",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EncryptionSettings",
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
              in Variants::KmsEncryptionSettings then "kmsEncryptionSettings"
              in Variants::Default               then "default"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::EncryptionSettings::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::EncryptionSettings.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::EncryptionSettings.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::EncryptionSettings.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::EncryptionSettings.to_json(__v, json) } }
        end
      end
    end
  end

  # A structure that contains the encryption configuration for the policy
  # store and child resources.
  #
  # This data type is used as a response parameter field for the
  # [GetPolicyStore](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetPolicyStore.html)
  # operation.
  module EncryptionState
    module Readers
      define_variant_readers(
        {as_kms_encryption_state, Variants::KmsEncryptionState, AWS::VerifiedPermissions::KmsEncryptionState},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The KMS encryption settings currently configured for this policy store
      # to encrypt data with. It contains the customer-managed KMS key, and a
      # user-defined encryption context.
      class KmsEncryptionState
        getter value : AWS::VerifiedPermissions::KmsEncryptionState

        def initialize(@value : AWS::VerifiedPermissions::KmsEncryptionState)
        end

        include Readers
        override_variant_reader(as_kms_encryption_state, AWS::VerifiedPermissions::KmsEncryptionState)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::KmsEncryptionState.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # This is the default encryption state. The policy store is encrypted
      # using an Amazon Web Services owned key.
      class Default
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

    alias Type = Variants::KmsEncryptionState | Variants::Default | Unknown

    define_variant_factories(
      {kms_encryption_state, KmsEncryptionState, AWS::VerifiedPermissions::KmsEncryptionState},
      {default, Default, ::Nil},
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
                 when "kmsEncryptionState" then Variants::KmsEncryptionState.new(pull)
                 when "default"            then Variants::Default.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EncryptionState",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EncryptionState",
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
              in Variants::KmsEncryptionState then "kmsEncryptionState"
              in Variants::Default            then "default"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::EncryptionState::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::EncryptionState.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::EncryptionState.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::EncryptionState.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::EncryptionState.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the list of entities to be considered during an authorization
  # request. This includes all principals, resources, and actions required to
  # successfully evaluate the request.
  #
  # This data type is used as a field in the response parameter for the
  # [IsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorized.html)
  # and
  # [IsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html)
  # operations.
  module EntitiesDefinition
    module Readers
      define_variant_readers(
        {as_entity_list, Variants::EntityList, ::Array(AWS::VerifiedPermissions::EntityItem)},
        {as_cedar_json, Variants::CedarJson, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An array of entities that are needed to successfully evaluate an
      # authorization request. Each entity in this array must include an
      # identifier for the entity, the attributes of the entity, and a list of
      # any parent entities.
      #
      # **Note:**
      #
      # If you include multiple entities with the same `identifier`, only the
      # last one is processed in the request.
      class EntityList
        getter value : ::Array(AWS::VerifiedPermissions::EntityItem)

        def initialize(@value : ::Array(AWS::VerifiedPermissions::EntityItem))
        end

        include Readers
        override_variant_reader(as_entity_list, ::Array(AWS::VerifiedPermissions::EntityItem))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::VerifiedPermissions::EntityItem
          pull.read_array { arr << AWS::VerifiedPermissions::EntityItem.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A Cedar JSON string representation of the entities needed to
      # successfully evaluate an authorization request.
      #
      # Example: `{"cedarJson":
      # "[{\"uid\":{\"type\":\"Photo\",\"id\":\"VacationPhoto94.jpg\"},\"attrs\":{\"accessLevel\":\"public\"},\"parents\":[]}]"}`
      class CedarJson
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_cedar_json, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EntityList | Variants::CedarJson | Unknown

    define_variant_factories(
      {entity_list, EntityList, ::Array(AWS::VerifiedPermissions::EntityItem)},
      {cedar_json, CedarJson, ::String},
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
                 when "entityList" then Variants::EntityList.new(pull)
                 when "cedarJson"  then Variants::CedarJson.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EntitiesDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EntitiesDefinition",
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
              in Variants::EntityList then "entityList"
              in Variants::CedarJson  then "cedarJson"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::EntitiesDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::EntitiesDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::EntitiesDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::EntitiesDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::EntitiesDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the identifier of an entity, including its ID and type.
  #
  # This data type is used as a request parameter for
  # [IsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorized.html)
  # operation, and as a response parameter for the
  # [CreatePolicy](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreatePolicy.html),
  # [GetPolicy](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetPolicy.html),
  # and
  # [UpdatePolicy](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicy.html)
  # operations.
  #
  # Example: `{"entityId":"string","entityType":"string"}`
  class EntityIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of an entity.
    #
    # Example: `"entityType":"typeName"`
    member entity_type : ::String, "entityType", required: true

    # **Required.**
    # The identifier of an entity.
    #
    # `"entityId":"identifier"`
    member entity_id : ::String, "entityId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " entity_type="
      io << "[REDACTED]"
      io << ", entity_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about an entity that can be referenced in a Cedar
  # policy.
  #
  # This data type is used as one of the fields in the
  # [EntitiesDefinition](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_EntitiesDefinition.html)
  # structure.
  #
  # `{ "identifier": { "entityType": "Photo", "entityId":
  # "VacationPhoto94.jpg" }, "attributes": {}, "parents": [ { "entityType":
  # "Album", "entityId": "alice_folder" } ] }`
  class EntityItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the entity.
    member identifier : AWS::VerifiedPermissions::EntityIdentifier, "identifier", required: true

    # A list of attributes for the entity.
    member attributes : ::Hash(::String, AWS::VerifiedPermissions::AttributeValue::Type), "attributes", converter: AWS::VerifiedPermissions::AttributeValue::JSONHashValueConverter

    # The parent entities in the hierarchy that contains the entity. A
    # principal or resource entity can be defined with at most 99
    # *transitive parents* per authorization request.
    #
    # A transitive parent is an entity in the hierarchy of entities
    # including all direct parents, and parents of parents. For example, a
    # user can be a member of 91 groups if one of those groups is a member
    # of eight groups, for a total of 100: one entity, 91 entity parents,
    # and eight parents of parents.
    member parents : ::Array(AWS::VerifiedPermissions::EntityIdentifier), "parents"

    # A list of cedar tags for the entity.
    member tags : ::Hash(::String, AWS::VerifiedPermissions::CedarTagValue::Type), "tags", converter: AWS::VerifiedPermissions::CedarTagValue::JSONHashValueConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identifier="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", parents="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a principal or resource that can be referenced
  # in a Cedar policy.
  #
  # This data type is used as part of the
  # [PolicyFilter](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_PolicyFilter.html)
  # structure that is used as a request parameter for the
  # [ListPolicies](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicies.html)
  # operation..
  module EntityReference
    module Readers
      define_variant_readers(
        {as_unspecified, Variants::Unspecified, ::Bool},
        {as_identifier, Variants::Identifier, AWS::VerifiedPermissions::EntityIdentifier},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Used to indicate that a principal or resource is not specified. This
      # can be used to search for policies that are not associated with a
      # specific principal or resource.
      class Unspecified
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_unspecified, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The identifier of the entity. It can consist of either an EntityType
      # and EntityId, a principal, or a resource.
      class Identifier
        getter value : AWS::VerifiedPermissions::EntityIdentifier

        def initialize(@value : AWS::VerifiedPermissions::EntityIdentifier)
        end

        include Readers
        override_variant_reader(as_identifier, AWS::VerifiedPermissions::EntityIdentifier)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::EntityIdentifier.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Unspecified | Variants::Identifier | Unknown

    define_variant_factories(
      {unspecified, Unspecified, ::Bool},
      {identifier, Identifier, AWS::VerifiedPermissions::EntityIdentifier},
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
                 when "unspecified" then Variants::Unspecified.new(pull)
                 when "identifier"  then Variants::Identifier.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EntityReference",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EntityReference",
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
              in Variants::Unspecified then "unspecified"
              in Variants::Identifier  then "identifier"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::EntityReference::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::EntityReference.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::EntityReference.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::EntityReference.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::EntityReference.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains a description of an evaluation error.
  #
  # This data type is a response parameter of the
  # [IsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorized.html),
  # [BatchIsAuthorized](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_BatchIsAuthorized.html),
  # and
  # [IsAuthorizedWithToken](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_IsAuthorizedWithToken.html)
  # operations.
  class EvaluationErrorItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error description.
    member error_description : ::String, "errorDescription", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " error_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetIdentitySourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the identity source
    # you want information about.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the ID of the identity source you want information about.
    member identity_source_id : ::String, "identitySourceId", required: true

    define_shape_methods
  end

  class GetIdentitySourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time that the identity source was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the identity source.
    member identity_source_id : ::String, "identitySourceId", required: true

    # **Required.**
    # The date and time that the identity source was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the policy store that contains the identity source.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The data type of principals generated for identities authenticated by
    # this identity source.
    member principal_entity_type : ::String, "principalEntityType", required: true

    # **Deprecated.** This attribute has been replaced by
    # configuration.cognitoUserPoolConfiguration
    #
    # A structure that describes the configuration of the identity source.
    member details : AWS::VerifiedPermissions::IdentitySourceDetails, "details"

    # Contains configuration information about an identity source.
    member configuration : AWS::VerifiedPermissions::ConfigurationDetail::Type, "configuration", converter: AWS::VerifiedPermissions::ConfigurationDetail

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " created_date="
      @created_date.inspect(io)
      io << ", identity_source_id="
      @identity_source_id.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", policy_store_id="
      @policy_store_id.inspect(io)
      io << ", principal_entity_type="
      io << "[REDACTED]"
      io << ", details="
      io << "[REDACTED]"
      io << ", configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the policy that you
    # want information about.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the ID of the policy you want information about.
    #
    # You can use the policy name in place of the policy ID. When using a
    # name, prefix it with `name/`. For example:
    #
    # - ID: `SPEXAMPLEabcdefg111111`
    # - Name: `name/example-policy`
    member policy_id : ::String, "policyId", required: true

    define_shape_methods
  end

  class GetPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy store that contains the policy that you want
    # information about.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The unique ID of the policy that you want information about.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The type of the policy.
    member policy_type : (AWS::VerifiedPermissions::PolicyType | ::String), "policyType", converter: AWS::VerifiedPermissions::Converters::PolicyType, required: true

    # **Required.**
    # The definition of the requested policy.
    member definition : AWS::VerifiedPermissions::PolicyDefinitionDetail::Type, "definition", converter: AWS::VerifiedPermissions::PolicyDefinitionDetail, required: true

    # **Required.**
    # The date and time that the policy was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the policy was last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The principal specified in the policy's scope. This element isn't
    # included in the response when `Principal` isn't present in the policy
    # content.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    # The resource specified in the policy's scope. This element isn't
    # included in the response when `Resource` isn't present in the policy
    # content.
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    # The action that a policy permits or forbids. For example, `{"actions":
    # [{"actionId": "ViewPhoto", "actionType": "PhotoFlash::Action"},
    # {"entityID": "SharePhoto", "entityType": "PhotoFlash::Action"}]}`.
    member actions : ::Array(AWS::VerifiedPermissions::ActionIdentifier), "actions"

    # The effect of the decision that a policy returns to an authorization
    # request. For example, `"effect": "Permit"`.
    member effect : (AWS::VerifiedPermissions::PolicyEffect | ::String), "effect", converter: AWS::VerifiedPermissions::Converters::PolicyEffect

    # The name of the policy, if one was assigned when the policy was
    # created or last updated.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", policy_id="
      @policy_id.inspect(io)
      io << ", policy_type="
      @policy_type.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", principal="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ", actions="
      io << "[REDACTED]"
      io << ", effect="
      @effect.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class GetPolicyStoreAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the name of the policy store alias that you want information
    # about.
    #
    # **Note:**
    #
    # The alias name must always be prefixed with `policy-store-alias/`.
    member alias_name : ::String, "aliasName", required: true

    define_shape_methods
  end

  class GetPolicyStoreAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the policy store alias.
    member alias_name : ::String, "aliasName", required: true

    # **Required.**
    # The ID of the policy store associated with the alias.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy store alias.
    member alias_arn : ::String, "aliasArn", required: true

    # **Required.**
    # The date and time the policy store alias was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The state of the policy store alias. Policy Store Aliases in the
    # Active state can be used normally. When a policy store alias is
    # deleted, it enters the PendingDeletion state. Policy Store Aliases in
    # the PendingDeletion cannot be used, and creating a policy store alias
    # with the same alias name will fail.
    member state : (AWS::VerifiedPermissions::AliasState | ::String), "state", converter: AWS::VerifiedPermissions::Converters::AliasState, required: true

    define_shape_methods
  end

  class GetPolicyStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the policy store that you want information about.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # Specifies whether to return the tags that are attached to the policy
    # store. If this parameter is included in the API call, the tags are
    # returned, otherwise they are not returned.
    #
    # **Note:**
    #
    # If this parameter is included in the API call but there are no tags
    # attached to the policy store, the `tags` response parameter is omitted
    # from the response.
    member tags : ::Bool, "tags"

    define_shape_methods
  end

  class GetPolicyStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy store;
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy store.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The current validation settings for the policy store.
    member validation_settings : AWS::VerifiedPermissions::ValidationSettings, "validationSettings", required: true

    # **Required.**
    # The date and time that the policy store was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the policy store was last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Descriptive text that you can provide to help with identification of
    # the current policy store.
    member description : ::String, "description"

    # Specifies whether the policy store can be deleted. If enabled, the
    # policy store can't be deleted.
    #
    # The default state is `DISABLED`.
    member deletion_protection : (AWS::VerifiedPermissions::DeletionProtection | ::String), "deletionProtection", converter: AWS::VerifiedPermissions::Converters::DeletionProtection

    # A structure that contains the encryption configuration for the policy
    # store.
    member encryption_state : AWS::VerifiedPermissions::EncryptionState::Type, "encryptionState", converter: AWS::VerifiedPermissions::EncryptionState

    # The version of the Cedar language used with policies, policy
    # templates, and schemas in this policy store. For more information, see
    # [Amazon Verified Permissions upgrade to Cedar v4
    # FAQ](https://docs.aws.amazon.com/verifiedpermissions/latest/userguide/cedar4-faq.html).
    member cedar_version : (AWS::VerifiedPermissions::CedarVersion | ::String), "cedarVersion", converter: AWS::VerifiedPermissions::Converters::CedarVersion

    # The list of tags associated with the policy store.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", validation_settings="
      @validation_settings.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", encryption_state="
      @encryption_state.inspect(io)
      io << ", cedar_version="
      @cedar_version.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetPolicyTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the policy template
    # that you want information about.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the ID of the policy template that you want information
    # about.
    #
    # You can use the policy template name in place of the policy template
    # ID. When using a name, prefix it with `name/`. For example:
    #
    # - ID: `PTEXAMPLEabcdefg111111`
    # - Name: `name/example-policy-template`
    member policy_template_id : ::String, "policyTemplateId", required: true

    define_shape_methods
  end

  class GetPolicyTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy store that contains the policy template.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The ID of the policy template.
    member policy_template_id : ::String, "policyTemplateId", required: true

    # **Required.**
    # The content of the body of the policy template written in the Cedar
    # policy language.
    member statement : ::String, "statement", required: true

    # **Required.**
    # The date and time that the policy template was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the policy template was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the policy template.
    member description : ::String, "description"

    # The name of the policy template, if one was assigned when the policy
    # template was created or last updated.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", policy_template_id="
      @policy_template_id.inspect(io)
      io << ", statement="
      io << "[REDACTED]"
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class GetSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the schema.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    define_shape_methods
  end

  class GetSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy store that contains the schema.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The body of the schema, written in Cedar schema JSON.
    member schema : ::String, "schema", required: true

    # **Required.**
    # The date and time that the schema was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the schema was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The namespaces of the entities referenced by this schema.
    member namespaces : ::Array(::String), "namespaces"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", schema="
      io << "[REDACTED]"
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", namespaces="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # **Deprecated.** This shape has been replaced by ConfigurationDetail
  #
  # A structure that contains configuration of the identity source.
  #
  # This data type was a response parameter for the
  # [GetIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetIdentitySource.html)
  # operation. Replaced by
  # [ConfigurationDetail](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ConfigurationDetail.html).
  class IdentitySourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** This attribute has been replaced by
    # configuration.cognitoUserPoolConfiguration.clientIds
    #
    # The application client IDs associated with the specified Amazon
    # Cognito user pool that are enabled for this identity source.
    member client_ids : ::Array(::String), "clientIds"

    # **Deprecated.** This attribute has been replaced by
    # configuration.cognitoUserPoolConfiguration.userPoolArn
    #
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the Amazon Cognito user pool whose identities are accessible to
    # this Verified Permissions policy store.
    member user_pool_arn : ::String, "userPoolArn"

    # **Deprecated.** This attribute has been replaced by
    # configuration.cognitoUserPoolConfiguration.issuer
    #
    # The well-known URL that points to this user pool's OIDC discovery
    # endpoint. This is a URL string in the following format. This URL
    # replaces the placeholders for both the Amazon Web Services Region and
    # the user pool identifier with those appropriate for this user pool.
    #
    # `https://cognito-idp..amazonaws.com//.well-known/openid-configuration`
    member discovery_url : ::String, "discoveryUrl"

    # **Deprecated.** This attribute has been replaced by configuration
    #
    # A string that identifies the type of OIDC service represented by this
    # identity source.
    #
    # At this time, the only valid value is `cognito`.
    member open_id_issuer : (AWS::VerifiedPermissions::OpenIdIssuer | ::String), "openIdIssuer", converter: AWS::VerifiedPermissions::Converters::OpenIdIssuer

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_ids="
      io << "[REDACTED]"
      io << ", user_pool_arn="
      @user_pool_arn.inspect(io)
      io << ", discovery_url="
      @discovery_url.inspect(io)
      io << ", open_id_issuer="
      @open_id_issuer.inspect(io)
      io << ">"
    end
  end

  # A structure that defines characteristics of an identity source that you
  # can use to filter.
  #
  # This data type is a request parameter for the
  # [ListIdentityStores](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentityStores.html)
  # operation.
  class IdentitySourceFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Cedar entity type of the principals returned by the identity
    # provider (IdP) associated with this identity source.
    member principal_entity_type : ::String, "principalEntityType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure that defines an identity source.
  #
  # This data type is a response parameter to the
  # [ListIdentitySources](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentitySources.html)
  # operation.
  class IdentitySourceItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time the identity source was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the identity source.
    member identity_source_id : ::String, "identitySourceId", required: true

    # **Required.**
    # The date and time the identity source was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The identifier of the policy store that contains the identity source.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The Cedar entity type of the principals returned from the IdP
    # associated with this identity source.
    member principal_entity_type : ::String, "principalEntityType", required: true

    # **Deprecated.** This attribute has been replaced by
    # configuration.cognitoUserPoolConfiguration
    #
    # A structure that contains the details of the associated identity
    # provider (IdP).
    member details : AWS::VerifiedPermissions::IdentitySourceItemDetails, "details"

    # Contains configuration information about an identity source.
    member configuration : AWS::VerifiedPermissions::ConfigurationItem::Type, "configuration", converter: AWS::VerifiedPermissions::ConfigurationItem

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " created_date="
      @created_date.inspect(io)
      io << ", identity_source_id="
      @identity_source_id.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", policy_store_id="
      @policy_store_id.inspect(io)
      io << ", principal_entity_type="
      io << "[REDACTED]"
      io << ", details="
      io << "[REDACTED]"
      io << ", configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # **Deprecated.** This shape has been replaced by ConfigurationItem
  #
  # A structure that contains configuration of the identity source.
  #
  # This data type was a response parameter for the
  # [ListIdentitySources](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentitySources.html)
  # operation. Replaced by
  # [ConfigurationItem](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ConfigurationItem.html).
  class IdentitySourceItemDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Deprecated.** This attribute has been replaced by
    # configuration.cognitoUserPoolConfiguration.clientIds
    #
    # The application client IDs associated with the specified Amazon
    # Cognito user pool that are enabled for this identity source.
    member client_ids : ::Array(::String), "clientIds"

    # **Deprecated.** This attribute has been replaced by
    # configuration.cognitoUserPoolConfiguration.userPoolArn
    #
    # The Amazon Cognito user pool whose identities are accessible to this
    # Verified Permissions policy store.
    member user_pool_arn : ::String, "userPoolArn"

    # **Deprecated.** This attribute has been replaced by
    # configuration.cognitoUserPoolConfiguration.issuer
    #
    # The well-known URL that points to this user pool's OIDC discovery
    # endpoint. This is a URL string in the following format. This URL
    # replaces the placeholders for both the Amazon Web Services Region and
    # the user pool identifier with those appropriate for this user pool.
    #
    # `https://cognito-idp..amazonaws.com//.well-known/openid-configuration`
    member discovery_url : ::String, "discoveryUrl"

    # **Deprecated.** This attribute has been replaced by configuration
    #
    # A string that identifies the type of OIDC service represented by this
    # identity source.
    #
    # At this time, the only valid value is `cognito`.
    member open_id_issuer : (AWS::VerifiedPermissions::OpenIdIssuer | ::String), "openIdIssuer", converter: AWS::VerifiedPermissions::Converters::OpenIdIssuer

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_ids="
      io << "[REDACTED]"
      io << ", user_pool_arn="
      @user_pool_arn.inspect(io)
      io << ", discovery_url="
      @discovery_url.inspect(io)
      io << ", open_id_issuer="
      @open_id_issuer.inspect(io)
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

  # The request failed because of an internal error. Try your request again
  # later
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The policy store can't be deleted because deletion protection is
  # enabled. To delete this policy store, disable deletion protection.
  class InvalidStateException < ServiceError
    json_error InvalidStateExceptionPayload, message: message, message_key: "message"
  end

  class IsAuthorizedRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store. Policies in this policy store
    # will be used to make an authorization decision for the input.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # Specifies the principal for which the authorization decision is to be
    # made.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    # Specifies the requested action to be authorized. For example, is the
    # principal authorized to perform this action on the resource?
    member action : AWS::VerifiedPermissions::ActionIdentifier, "action"

    # Specifies the resource for which the authorization decision is to be
    # made.
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    # Specifies additional context that can be used to make more granular
    # authorization decisions.
    member context : AWS::VerifiedPermissions::ContextDefinition::Type, "context", converter: AWS::VerifiedPermissions::ContextDefinition

    # (Optional) Specifies the list of resources and principals and their
    # associated attributes that Verified Permissions can examine when
    # evaluating the policies. These additional entities and their
    # attributes can be referenced and checked by conditional elements in
    # the policies in the specified policy store.
    #
    # **Note:**
    #
    # You can include only principal and resource entities in this
    # parameter; you can't include actions. You must specify actions in the
    # schema.
    member entities : AWS::VerifiedPermissions::EntitiesDefinition::Type, "entities", converter: AWS::VerifiedPermissions::EntitiesDefinition

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", principal="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ", context="
      io << "[REDACTED]"
      io << ", entities="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class IsAuthorizedResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An authorization decision that indicates if the authorization request
    # should be allowed or denied.
    member decision : (AWS::VerifiedPermissions::Decision | ::String), "decision", converter: AWS::VerifiedPermissions::Converters::Decision, required: true

    # **Required.**
    # The list of determining policies used to make the authorization
    # decision. For example, if there are two matching policies, where one
    # is a forbid and the other is a permit, then the forbid policy will be
    # the determining policy. In the case of multiple matching permit
    # policies then there would be multiple determining policies. In the
    # case that no policies match, and hence the response is DENY, there
    # would be no determining policies.
    member determining_policies : ::Array(AWS::VerifiedPermissions::DeterminingPolicyItem), "determiningPolicies", required: true

    # **Required.**
    # Errors that occurred while making an authorization decision, for
    # example, a policy references an Entity or entity Attribute that does
    # not exist in the slice.
    member errors : ::Array(AWS::VerifiedPermissions::EvaluationErrorItem), "errors", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " decision="
      @decision.inspect(io)
      io << ", determining_policies="
      @determining_policies.inspect(io)
      io << ", errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class IsAuthorizedWithTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store. Policies in this policy store
    # will be used to make an authorization decision for the input.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # Specifies an identity token for the principal to be authorized. This
    # token is provided to you by the identity provider (IdP) associated
    # with the specified identity source. You must specify either an
    # `accessToken`, an `identityToken`, or both.
    #
    # Must be an ID token. Verified Permissions returns an error if the
    # `token_use` claim in the submitted token isn't `id`.
    member identity_token : ::String, "identityToken"

    # Specifies an access token for the principal to be authorized. This
    # token is provided to you by the identity provider (IdP) associated
    # with the specified identity source. You must specify either an
    # `accessToken`, an `identityToken`, or both.
    #
    # Must be an access token. Verified Permissions returns an error if the
    # `token_use` claim in the submitted token isn't `access`.
    member access_token : ::String, "accessToken"

    # Specifies the requested action to be authorized. Is the specified
    # principal authorized to perform this action on the specified resource.
    member action : AWS::VerifiedPermissions::ActionIdentifier, "action"

    # Specifies the resource for which the authorization decision is made.
    # For example, is the principal allowed to perform the action on the
    # resource?
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    # Specifies additional context that can be used to make more granular
    # authorization decisions.
    member context : AWS::VerifiedPermissions::ContextDefinition::Type, "context", converter: AWS::VerifiedPermissions::ContextDefinition

    # (Optional) Specifies the list of resources and their associated
    # attributes that Verified Permissions can examine when evaluating the
    # policies. These additional entities and their attributes can be
    # referenced and checked by conditional elements in the policies in the
    # specified policy store.
    #
    # **Important:**
    #
    # You can't include principals in this parameter, only resource and
    # action entities. This parameter can't include any entities of a type
    # that matches the user or group entity types that you defined in your
    # identity source.
    #
    # - The `IsAuthorizedWithToken` operation takes principal attributes
    #   from **only** the `identityToken` or `accessToken` passed to the
    #   operation.
    # - For action entities, you can include only their `Identifier` and
    #   `EntityType`.
    member entities : AWS::VerifiedPermissions::EntitiesDefinition::Type, "entities", converter: AWS::VerifiedPermissions::EntitiesDefinition

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", identity_token="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", action="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ", context="
      io << "[REDACTED]"
      io << ", entities="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class IsAuthorizedWithTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An authorization decision that indicates if the authorization request
    # should be allowed or denied.
    member decision : (AWS::VerifiedPermissions::Decision | ::String), "decision", converter: AWS::VerifiedPermissions::Converters::Decision, required: true

    # **Required.**
    # The list of determining policies used to make the authorization
    # decision. For example, if there are multiple matching policies, where
    # at least one is a forbid policy, then because forbid always overrides
    # permit the forbid policies are the determining policies. If all
    # matching policies are permit policies, then those policies are the
    # determining policies. When no policies match and the response is the
    # default DENY, there are no determining policies.
    member determining_policies : ::Array(AWS::VerifiedPermissions::DeterminingPolicyItem), "determiningPolicies", required: true

    # **Required.**
    # Errors that occurred while making an authorization decision. For
    # example, a policy references an entity or entity attribute that does
    # not exist in the slice.
    member errors : ::Array(AWS::VerifiedPermissions::EvaluationErrorItem), "errors", required: true

    # The identifier of the principal in the ID or access token.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " decision="
      @decision.inspect(io)
      io << ", determining_policies="
      @determining_policies.inspect(io)
      io << ", errors="
      io << "[REDACTED]"
      io << ", principal="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure that contains the KMS encryption configuration for the
  # policy store. The encryption settings determine what customer-managed
  # KMS key will be used to encrypt all resources within the policy store,
  # and any user-defined context key-value pairs to append during encryption
  # processes.
  #
  # This data type is used as a field that is part of the
  # [EncryptionSettings](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_EncryptionSettings.html)
  # type.
  class KmsEncryptionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The customer-managed KMS key [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html),
    # alias or ID to be used for encryption processes.
    #
    # Users can provide the full KMS key ARN, a KMS key alias, or a KMS key
    # ID, but it will be mapped to the full KMS key ARN after policy store
    # creation, and referenced when encrypting child resources.
    member key : ::String, "key", required: true

    # User-defined, additional context to be added to encryption processes.
    member encryption_context : ::Hash(::String, ::String), "encryptionContext"

    define_shape_methods
  end

  # A structure that contains the KMS encryption configuration for the
  # policy store. The encryption state shows what customer-managed KMS key
  # is being used to encrypt all resources within the policy store, and any
  # user-defined context key-value pairs added during encryption processes.
  #
  # This data type is used as a field that is part of the
  # [EncryptionState](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_EncryptionState.html)
  # type.
  class KmsEncryptionState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The customer-managed KMS key [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # being used for encryption processes.
    member key : ::String, "key", required: true

    # **Required.**
    # User-defined, additional context added to encryption processes.
    member encryption_context : ::Hash(::String, ::String), "encryptionContext", required: true

    define_shape_methods
  end

  class ListIdentitySourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the identity
    # sources that you want to list.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    #
    # If you do not specify this parameter, the operation defaults to 10
    # identity sources per response. You can specify a maximum of 50
    # identity sources per response.
    member max_results : ::Int32, "maxResults"

    # Specifies characteristics of an identity source that you can use to
    # limit the output to matching identity sources.
    member filters : ::Array(AWS::VerifiedPermissions::IdentitySourceFilter), "filters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", filters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListIdentitySourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of identity sources stored in the specified policy store.
    member identity_sources : ::Array(AWS::VerifiedPermissions::IdentitySourceItem), "identitySources", required: true

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_sources="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store you want to list policies from.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    #
    # If you do not specify this parameter, the operation defaults to 10
    # policies per response. You can specify a maximum of 50 policies per
    # response.
    member max_results : ::Int32, "maxResults"

    # Specifies a filter that limits the response to only policies that
    # match the specified criteria. For example, you list only the policies
    # that reference a specified principal.
    member filter : AWS::VerifiedPermissions::PolicyFilter, "filter"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", filter="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Lists all policies that are available in the specified policy store.
    member policies : ::Array(AWS::VerifiedPermissions::PolicyItem), "policies", required: true

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policies="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPolicyStoreAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    #
    # If you do not specify this parameter, the operation defaults to 5
    # policy store aliases per response. You can specify a maximum of 50
    # policy store aliases per response.
    member max_results : ::Int32, "maxResults"

    # Specifies a filter to narrow the results. You can filter by
    # `policyStoreId` to list only the policy store aliases associated with
    # a specific policy store.
    member filter : AWS::VerifiedPermissions::PolicyStoreAliasFilter, "filter"

    define_shape_methods
  end

  class ListPolicyStoreAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of policy store aliases in the account.
    member policy_store_aliases : ::Array(AWS::VerifiedPermissions::PolicyStoreAliasItem), "policyStoreAliases", required: true

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPolicyStoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    #
    # If you do not specify this parameter, the operation defaults to 10
    # policy stores per response. You can specify a maximum of 50 policy
    # stores per response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPolicyStoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of policy stores in the account.
    member policy_stores : ::Array(AWS::VerifiedPermissions::PolicyStoreItem), "policyStores", required: true

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_stores="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPolicyTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the policy
    # templates you want to list.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # Specifies that you want to receive the next page of results. Valid
    # only if you received a `NextToken` response in the previous request.
    # If you did, it indicates that more output is available. Set this
    # parameter to the value provided by the previous call's `NextToken`
    # response to request the next page of results.
    member next_token : ::String, "nextToken"

    # Specifies the total number of results that you want included in each
    # response. If additional items exist beyond the number you specify, the
    # `NextToken` response element is returned with a value (not null).
    # Include the specified value as the `NextToken` request parameter in
    # the next call to the operation to get the next set of results. Note
    # that the service might return fewer results than the maximum even when
    # there are more results available. You should check `NextToken` after
    # every operation to ensure that you receive all of the results.
    #
    # If you do not specify this parameter, the operation defaults to 10
    # policy templates per response. You can specify a maximum of 50 policy
    # templates per response.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPolicyTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of the policy templates in the specified policy store.
    member policy_templates : ::Array(AWS::VerifiedPermissions::PolicyTemplateItem), "policyTemplates", required: true

    # If present, this value indicates that more output is available than is
    # included in the current response. Use this value in the `NextToken`
    # request parameter in a subsequent call to the operation to get the
    # next part of the output. You should repeat this until the `NextToken`
    # response element comes back as `null`. This indicates that this is the
    # last page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_templates="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource for which you want to view tags.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The configuration of an OpenID Connect (OIDC) identity source for
  # handling access token claims. Contains the claim that you want to
  # identify as the principal in an authorization request, and the values of
  # the `aud` claim, or audiences, that you want to accept.
  #
  # This data type is part of a
  # [OpenIdConnectTokenSelection](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectTokenSelection.html)
  # structure, which is a parameter of
  # [CreateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreateIdentitySource.html).
  class OpenIdConnectAccessTokenConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The claim that determines the principal in OIDC access tokens. For
    # example, `sub`.
    member principal_id_claim : ::String, "principalIdClaim", default: "sub"

    # The access token `aud` claim values that you want to accept in your
    # policy store. For example, `https://myapp.example.com,
    # https://myapp2.example.com`.
    member audiences : ::Array(::String), "audiences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal_id_claim="
      io << "[REDACTED]"
      io << ", audiences="
      @audiences.inspect(io)
      io << ">"
    end
  end

  # The configuration of an OpenID Connect (OIDC) identity source for
  # handling access token claims. Contains the claim that you want to
  # identify as the principal in an authorization request, and the values of
  # the `aud` claim, or audiences, that you want to accept.
  #
  # This data type is part of a
  # [OpenIdConnectTokenSelectionDetail](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectTokenSelectionDetail.html)
  # structure, which is a parameter of
  # [GetIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetIdentitySource.html).
  class OpenIdConnectAccessTokenConfigurationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The claim that determines the principal in OIDC access tokens. For
    # example, `sub`.
    member principal_id_claim : ::String, "principalIdClaim", default: "sub"

    # The access token `aud` claim values that you want to accept in your
    # policy store. For example, `https://myapp.example.com,
    # https://myapp2.example.com`.
    member audiences : ::Array(::String), "audiences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal_id_claim="
      io << "[REDACTED]"
      io << ", audiences="
      @audiences.inspect(io)
      io << ">"
    end
  end

  # The configuration of an OpenID Connect (OIDC) identity source for
  # handling access token claims. Contains the claim that you want to
  # identify as the principal in an authorization request, and the values of
  # the `aud` claim, or audiences, that you want to accept.
  #
  # This data type is part of a
  # [OpenIdConnectTokenSelectionItem](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectTokenSelectionItem.html)
  # structure, which is a parameter of
  # [ListIdentitySources](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentitySources.html).
  class OpenIdConnectAccessTokenConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The claim that determines the principal in OIDC access tokens. For
    # example, `sub`.
    member principal_id_claim : ::String, "principalIdClaim", default: "sub"

    # The access token `aud` claim values that you want to accept in your
    # policy store. For example, `https://myapp.example.com,
    # https://myapp2.example.com`.
    member audiences : ::Array(::String), "audiences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal_id_claim="
      io << "[REDACTED]"
      io << ", audiences="
      @audiences.inspect(io)
      io << ">"
    end
  end

  # Contains configuration details of an OpenID Connect (OIDC) identity
  # provider, or identity source, that Verified Permissions can use to
  # generate entities from authenticated identities. It specifies the issuer
  # URL, token type that you want to use, and policy store entity details.
  #
  # This data type is part of a
  # [Configuration](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_Configuration.html)
  # structure, which is a parameter to
  # [CreateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreateIdentitySource.html).
  class OpenIdConnectConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The issuer URL of an OIDC identity provider. This URL must have an
    # OIDC discovery endpoint at the path
    # `.well-known/openid-configuration`.
    member issuer : ::String, "issuer", required: true

    # **Required.**
    # The token type that you want to process from your OIDC identity
    # provider. Your policy store can process either identity (ID) or access
    # tokens from a given OIDC identity source.
    member token_selection : AWS::VerifiedPermissions::OpenIdConnectTokenSelection::Type, "tokenSelection", converter: AWS::VerifiedPermissions::OpenIdConnectTokenSelection, required: true

    # A descriptive string that you want to prefix to user entities from
    # your OIDC identity provider. For example, if you set an
    # `entityIdPrefix` of `MyOIDCProvider`, you can reference principals in
    # your policies in the format `MyCorp::User::MyOIDCProvider|Carlos`.
    member entity_id_prefix : ::String, "entityIdPrefix"

    # The claim in OIDC identity provider tokens that indicates a user's
    # group membership, and the entity type that you want to map it to. For
    # example, this object can map the contents of a `groups` claim to
    # `MyCorp::UserGroup`.
    member group_configuration : AWS::VerifiedPermissions::OpenIdConnectGroupConfiguration, "groupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " issuer="
      @issuer.inspect(io)
      io << ", token_selection="
      io << "[REDACTED]"
      io << ", entity_id_prefix="
      io << "[REDACTED]"
      io << ", group_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configuration details of an OpenID Connect (OIDC) identity
  # provider, or identity source, that Verified Permissions can use to
  # generate entities from authenticated identities. It specifies the issuer
  # URL, token type that you want to use, and policy store entity details.
  #
  # This data type is part of a
  # [ConfigurationDetail](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ConfigurationDetail.html)
  # structure, which is a parameter to
  # [GetIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetIdentitySource.html).
  class OpenIdConnectConfigurationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The issuer URL of an OIDC identity provider. This URL must have an
    # OIDC discovery endpoint at the path
    # `.well-known/openid-configuration`.
    member issuer : ::String, "issuer", required: true

    # **Required.**
    # The token type that you want to process from your OIDC identity
    # provider. Your policy store can process either identity (ID) or access
    # tokens from a given OIDC identity source.
    member token_selection : AWS::VerifiedPermissions::OpenIdConnectTokenSelectionDetail::Type, "tokenSelection", converter: AWS::VerifiedPermissions::OpenIdConnectTokenSelectionDetail, required: true

    # A descriptive string that you want to prefix to user entities from
    # your OIDC identity provider. For example, if you set an
    # `entityIdPrefix` of `MyOIDCProvider`, you can reference principals in
    # your policies in the format `MyCorp::User::MyOIDCProvider|Carlos`.
    member entity_id_prefix : ::String, "entityIdPrefix"

    # The claim in OIDC identity provider tokens that indicates a user's
    # group membership, and the entity type that you want to map it to. For
    # example, this object can map the contents of a `groups` claim to
    # `MyCorp::UserGroup`.
    member group_configuration : AWS::VerifiedPermissions::OpenIdConnectGroupConfigurationDetail, "groupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " issuer="
      @issuer.inspect(io)
      io << ", token_selection="
      io << "[REDACTED]"
      io << ", entity_id_prefix="
      io << "[REDACTED]"
      io << ", group_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configuration details of an OpenID Connect (OIDC) identity
  # provider, or identity source, that Verified Permissions can use to
  # generate entities from authenticated identities. It specifies the issuer
  # URL, token type that you want to use, and policy store entity details.
  #
  # This data type is part of a
  # [ConfigurationItem](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ConfigurationDetail.html)
  # structure, which is a parameter to
  # [ListIdentitySources](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentitySources.html).
  class OpenIdConnectConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The issuer URL of an OIDC identity provider. This URL must have an
    # OIDC discovery endpoint at the path
    # `.well-known/openid-configuration`.
    member issuer : ::String, "issuer", required: true

    # **Required.**
    # The token type that you want to process from your OIDC identity
    # provider. Your policy store can process either identity (ID) or access
    # tokens from a given OIDC identity source.
    member token_selection : AWS::VerifiedPermissions::OpenIdConnectTokenSelectionItem::Type, "tokenSelection", converter: AWS::VerifiedPermissions::OpenIdConnectTokenSelectionItem, required: true

    # A descriptive string that you want to prefix to user entities from
    # your OIDC identity provider. For example, if you set an
    # `entityIdPrefix` of `MyOIDCProvider`, you can reference principals in
    # your policies in the format `MyCorp::User::MyOIDCProvider|Carlos`.
    member entity_id_prefix : ::String, "entityIdPrefix"

    # The claim in OIDC identity provider tokens that indicates a user's
    # group membership, and the entity type that you want to map it to. For
    # example, this object can map the contents of a `groups` claim to
    # `MyCorp::UserGroup`.
    member group_configuration : AWS::VerifiedPermissions::OpenIdConnectGroupConfigurationItem, "groupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " issuer="
      @issuer.inspect(io)
      io << ", token_selection="
      io << "[REDACTED]"
      io << ", entity_id_prefix="
      io << "[REDACTED]"
      io << ", group_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The claim in OIDC identity provider tokens that indicates a user's group
  # membership, and the entity type that you want to map it to. For example,
  # this object can map the contents of a `groups` claim to
  # `MyCorp::UserGroup`.
  #
  # This data type is part of a
  # [OpenIdConnectConfiguration](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectConfiguration.html)
  # structure, which is a parameter of
  # [CreateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreateIdentitySource.html).
  class OpenIdConnectGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The token claim that you want Verified Permissions to interpret as
    # group membership. For example, `groups`.
    member group_claim : ::String, "groupClaim", required: true

    # **Required.**
    # The policy store entity type that you want to map your users' group
    # claim to. For example, `MyCorp::UserGroup`. A group entity type is an
    # entity that can have a user entity type as a member.
    member group_entity_type : ::String, "groupEntityType", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " group_claim="
      io << "[REDACTED]"
      io << ", group_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The claim in OIDC identity provider tokens that indicates a user's group
  # membership, and the entity type that you want to map it to. For example,
  # this object can map the contents of a `groups` claim to
  # `MyCorp::UserGroup`.
  #
  # This data type is part of a
  # [OpenIdConnectConfigurationDetail](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectConfigurationDetail.html)
  # structure, which is a parameter of
  # [GetIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetIdentitySource.html).
  class OpenIdConnectGroupConfigurationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The token claim that you want Verified Permissions to interpret as
    # group membership. For example, `groups`.
    member group_claim : ::String, "groupClaim", required: true

    # **Required.**
    # The policy store entity type that you want to map your users' group
    # claim to. For example, `MyCorp::UserGroup`. A group entity type is an
    # entity that can have a user entity type as a member.
    member group_entity_type : ::String, "groupEntityType", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " group_claim="
      io << "[REDACTED]"
      io << ", group_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The claim in OIDC identity provider tokens that indicates a user's group
  # membership, and the entity type that you want to map it to. For example,
  # this object can map the contents of a `groups` claim to
  # `MyCorp::UserGroup`.
  #
  # This data type is part of a
  # [OpenIdConnectConfigurationItem](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectConfigurationItem.html)
  # structure, which is a parameter of
  # [ListIdentitySourcea](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentitySources.html).
  class OpenIdConnectGroupConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The token claim that you want Verified Permissions to interpret as
    # group membership. For example, `groups`.
    member group_claim : ::String, "groupClaim", required: true

    # **Required.**
    # The policy store entity type that you want to map your users' group
    # claim to. For example, `MyCorp::UserGroup`. A group entity type is an
    # entity that can have a user entity type as a member.
    member group_entity_type : ::String, "groupEntityType", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " group_claim="
      io << "[REDACTED]"
      io << ", group_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration of an OpenID Connect (OIDC) identity source for
  # handling identity (ID) token claims. Contains the claim that you want to
  # identify as the principal in an authorization request, and the values of
  # the `aud` claim, or audiences, that you want to accept.
  #
  # This data type is part of a
  # [OpenIdConnectTokenSelection](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectTokenSelection.html)
  # structure, which is a parameter of
  # [CreateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreateIdentitySource.html).
  class OpenIdConnectIdentityTokenConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The claim that determines the principal in OIDC access tokens. For
    # example, `sub`.
    member principal_id_claim : ::String, "principalIdClaim", default: "sub"

    # The ID token audience, or client ID, claim values that you want to
    # accept in your policy store from an OIDC identity provider. For
    # example, `1example23456789, 2example10111213`.
    member client_ids : ::Array(::String), "clientIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal_id_claim="
      io << "[REDACTED]"
      io << ", client_ids="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration of an OpenID Connect (OIDC) identity source for
  # handling identity (ID) token claims. Contains the claim that you want to
  # identify as the principal in an authorization request, and the values of
  # the `aud` claim, or audiences, that you want to accept.
  #
  # This data type is part of a
  # [OpenIdConnectTokenSelectionDetail](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectTokenSelectionDetail.html)
  # structure, which is a parameter of
  # [GetIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetIdentitySource.html).
  class OpenIdConnectIdentityTokenConfigurationDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The claim that determines the principal in OIDC access tokens. For
    # example, `sub`.
    member principal_id_claim : ::String, "principalIdClaim", default: "sub"

    # The ID token audience, or client ID, claim values that you want to
    # accept in your policy store from an OIDC identity provider. For
    # example, `1example23456789, 2example10111213`.
    member client_ids : ::Array(::String), "clientIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal_id_claim="
      io << "[REDACTED]"
      io << ", client_ids="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration of an OpenID Connect (OIDC) identity source for
  # handling identity (ID) token claims. Contains the claim that you want to
  # identify as the principal in an authorization request, and the values of
  # the `aud` claim, or audiences, that you want to accept.
  #
  # This data type is part of a
  # [OpenIdConnectTokenSelectionItem](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectTokenSelectionItem.html)
  # structure, which is a parameter of
  # [ListIdentitySources](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentitySources.html).
  class OpenIdConnectIdentityTokenConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The claim that determines the principal in OIDC access tokens. For
    # example, `sub`.
    member principal_id_claim : ::String, "principalIdClaim", default: "sub"

    # The ID token audience, or client ID, claim values that you want to
    # accept in your policy store from an OIDC identity provider. For
    # example, `1example23456789, 2example10111213`.
    member client_ids : ::Array(::String), "clientIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal_id_claim="
      io << "[REDACTED]"
      io << ", client_ids="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The token type that you want to process from your OIDC identity provider.
  # Your policy store can process either identity (ID) or access tokens from a
  # given OIDC identity source.
  #
  # This data type is part of a
  # [OpenIdConnectConfiguration](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectConfiguration.html)
  # structure, which is a parameter of
  # [CreateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreateIdentitySource.html).
  module OpenIdConnectTokenSelection
    module Readers
      define_variant_readers(
        {as_access_token_only, Variants::AccessTokenOnly, AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfiguration},
        {as_identity_token_only, Variants::IdentityTokenOnly, AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The OIDC configuration for processing access tokens. Contains allowed
      # audience claims, for example `https://auth.example.com`, and the claim
      # that you want to map to the principal, for example `sub`.
      class AccessTokenOnly
        getter value : AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfiguration

        def initialize(@value : AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfiguration)
        end

        include Readers
        override_variant_reader(as_access_token_only, AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The OIDC configuration for processing identity (ID) tokens. Contains
      # allowed client ID claims, for example `1example23456789`, and the
      # claim that you want to map to the principal, for example `sub`.
      class IdentityTokenOnly
        getter value : AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfiguration

        def initialize(@value : AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfiguration)
        end

        include Readers
        override_variant_reader(as_identity_token_only, AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AccessTokenOnly | Variants::IdentityTokenOnly | Unknown

    define_variant_factories(
      {access_token_only, AccessTokenOnly, AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfiguration},
      {identity_token_only, IdentityTokenOnly, AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfiguration},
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
                 when "accessTokenOnly"   then Variants::AccessTokenOnly.new(pull)
                 when "identityTokenOnly" then Variants::IdentityTokenOnly.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OpenIdConnectTokenSelection",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OpenIdConnectTokenSelection",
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
              in Variants::AccessTokenOnly   then "accessTokenOnly"
              in Variants::IdentityTokenOnly then "identityTokenOnly"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::OpenIdConnectTokenSelection::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::OpenIdConnectTokenSelection.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::OpenIdConnectTokenSelection.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::OpenIdConnectTokenSelection.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::OpenIdConnectTokenSelection.to_json(__v, json) } }
        end
      end
    end
  end

  # The token type that you want to process from your OIDC identity provider.
  # Your policy store can process either identity (ID) or access tokens from a
  # given OIDC identity source.
  #
  # This data type is part of a
  # [OpenIdConnectConfigurationDetail](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectConfigurationDetail.html)
  # structure, which is a parameter of
  # [GetIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetIdentitySource.html).
  module OpenIdConnectTokenSelectionDetail
    module Readers
      define_variant_readers(
        {as_access_token_only, Variants::AccessTokenOnly, AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationDetail},
        {as_identity_token_only, Variants::IdentityTokenOnly, AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationDetail},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The OIDC configuration for processing access tokens. Contains allowed
      # audience claims, for example `https://auth.example.com`, and the claim
      # that you want to map to the principal, for example `sub`.
      class AccessTokenOnly
        getter value : AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationDetail

        def initialize(@value : AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationDetail)
        end

        include Readers
        override_variant_reader(as_access_token_only, AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The OIDC configuration for processing identity (ID) tokens. Contains
      # allowed client ID claims, for example `1example23456789`, and the
      # claim that you want to map to the principal, for example `sub`.
      class IdentityTokenOnly
        getter value : AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationDetail

        def initialize(@value : AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationDetail)
        end

        include Readers
        override_variant_reader(as_identity_token_only, AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AccessTokenOnly | Variants::IdentityTokenOnly | Unknown

    define_variant_factories(
      {access_token_only, AccessTokenOnly, AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationDetail},
      {identity_token_only, IdentityTokenOnly, AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationDetail},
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
                 when "accessTokenOnly"   then Variants::AccessTokenOnly.new(pull)
                 when "identityTokenOnly" then Variants::IdentityTokenOnly.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OpenIdConnectTokenSelectionDetail",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OpenIdConnectTokenSelectionDetail",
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
              in Variants::AccessTokenOnly   then "accessTokenOnly"
              in Variants::IdentityTokenOnly then "identityTokenOnly"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::OpenIdConnectTokenSelectionDetail::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::OpenIdConnectTokenSelectionDetail.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::OpenIdConnectTokenSelectionDetail.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::OpenIdConnectTokenSelectionDetail.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::OpenIdConnectTokenSelectionDetail.to_json(__v, json) } }
        end
      end
    end
  end

  # The token type that you want to process from your OIDC identity provider.
  # Your policy store can process either identity (ID) or access tokens from a
  # given OIDC identity source.
  #
  # This data type is part of a
  # [OpenIdConnectConfigurationItem](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_OpenIdConnectConfigurationItem.html)
  # structure, which is a parameter of
  # [ListIdentitySources](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListIdentitySources.html).
  module OpenIdConnectTokenSelectionItem
    module Readers
      define_variant_readers(
        {as_access_token_only, Variants::AccessTokenOnly, AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationItem},
        {as_identity_token_only, Variants::IdentityTokenOnly, AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationItem},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The OIDC configuration for processing access tokens. Contains allowed
      # audience claims, for example `https://auth.example.com`, and the claim
      # that you want to map to the principal, for example `sub`.
      class AccessTokenOnly
        getter value : AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationItem

        def initialize(@value : AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationItem)
        end

        include Readers
        override_variant_reader(as_access_token_only, AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The OIDC configuration for processing identity (ID) tokens. Contains
      # allowed client ID claims, for example `1example23456789`, and the
      # claim that you want to map to the principal, for example `sub`.
      class IdentityTokenOnly
        getter value : AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationItem

        def initialize(@value : AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationItem)
        end

        include Readers
        override_variant_reader(as_identity_token_only, AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AccessTokenOnly | Variants::IdentityTokenOnly | Unknown

    define_variant_factories(
      {access_token_only, AccessTokenOnly, AWS::VerifiedPermissions::OpenIdConnectAccessTokenConfigurationItem},
      {identity_token_only, IdentityTokenOnly, AWS::VerifiedPermissions::OpenIdConnectIdentityTokenConfigurationItem},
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
                 when "accessTokenOnly"   then Variants::AccessTokenOnly.new(pull)
                 when "identityTokenOnly" then Variants::IdentityTokenOnly.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OpenIdConnectTokenSelectionItem",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OpenIdConnectTokenSelectionItem",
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
              in Variants::AccessTokenOnly   then "accessTokenOnly"
              in Variants::IdentityTokenOnly then "identityTokenOnly"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::OpenIdConnectTokenSelectionItem::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::OpenIdConnectTokenSelectionItem.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::OpenIdConnectTokenSelectionItem.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::OpenIdConnectTokenSelectionItem.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::OpenIdConnectTokenSelectionItem.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::OpenIdIssuer, OpenIdIssuer,
    {Cognito, "COGNITO", ""},
  )

  # A structure that contains the details for a Cedar policy definition. It
  # includes the policy type, a description, and a policy body. This is a top
  # level data type used to create a policy.
  #
  # This data type is used as a request parameter for the
  # [CreatePolicy](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreatePolicy.html)
  # operation. This structure must always have either an `static` or a
  # `templateLinked` element.
  module PolicyDefinition
    module Readers
      define_variant_readers(
        {as_static, Variants::Static, AWS::VerifiedPermissions::StaticPolicyDefinition},
        {as_template_linked, Variants::TemplateLinked, AWS::VerifiedPermissions::TemplateLinkedPolicyDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A structure that describes a static policy. An static policy doesn't
      # use a template or allow placeholders for entities.
      class Static
        getter value : AWS::VerifiedPermissions::StaticPolicyDefinition

        def initialize(@value : AWS::VerifiedPermissions::StaticPolicyDefinition)
        end

        include Readers
        override_variant_reader(as_static, AWS::VerifiedPermissions::StaticPolicyDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::StaticPolicyDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A structure that describes a policy that was instantiated from a
      # template. The template can specify placeholders for `principal` and
      # `resource`. When you use
      # [CreatePolicy](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreatePolicy.html)
      # to create a policy from a template, you specify the exact principal
      # and resource to use for the instantiated policy.
      class TemplateLinked
        getter value : AWS::VerifiedPermissions::TemplateLinkedPolicyDefinition

        def initialize(@value : AWS::VerifiedPermissions::TemplateLinkedPolicyDefinition)
        end

        include Readers
        override_variant_reader(as_template_linked, AWS::VerifiedPermissions::TemplateLinkedPolicyDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::TemplateLinkedPolicyDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Static | Variants::TemplateLinked | Unknown

    define_variant_factories(
      {static, Static, AWS::VerifiedPermissions::StaticPolicyDefinition},
      {template_linked, TemplateLinked, AWS::VerifiedPermissions::TemplateLinkedPolicyDefinition},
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
                 when "static"         then Variants::Static.new(pull)
                 when "templateLinked" then Variants::TemplateLinked.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PolicyDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PolicyDefinition",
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
              in Variants::Static         then "static"
              in Variants::TemplateLinked then "templateLinked"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::PolicyDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::PolicyDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::PolicyDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::PolicyDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::PolicyDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  # A structure that describes a policy definition. It must always have either
  # an `static` or a `templateLinked` element.
  #
  # This data type is used as a response parameter for the
  # [GetPolicy](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_GetPolicy.html)
  # operation.
  module PolicyDefinitionDetail
    module Readers
      define_variant_readers(
        {as_static, Variants::Static, AWS::VerifiedPermissions::StaticPolicyDefinitionDetail},
        {as_template_linked, Variants::TemplateLinked, AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionDetail},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about a static policy that wasn't created with a policy
      # template.
      class Static
        getter value : AWS::VerifiedPermissions::StaticPolicyDefinitionDetail

        def initialize(@value : AWS::VerifiedPermissions::StaticPolicyDefinitionDetail)
        end

        include Readers
        override_variant_reader(as_static, AWS::VerifiedPermissions::StaticPolicyDefinitionDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::StaticPolicyDefinitionDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about a template-linked policy that was created by
      # instantiating a policy template.
      class TemplateLinked
        getter value : AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionDetail

        def initialize(@value : AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionDetail)
        end

        include Readers
        override_variant_reader(as_template_linked, AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionDetail)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionDetail.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Static | Variants::TemplateLinked | Unknown

    define_variant_factories(
      {static, Static, AWS::VerifiedPermissions::StaticPolicyDefinitionDetail},
      {template_linked, TemplateLinked, AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionDetail},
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
                 when "static"         then Variants::Static.new(pull)
                 when "templateLinked" then Variants::TemplateLinked.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PolicyDefinitionDetail",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PolicyDefinitionDetail",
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
              in Variants::Static         then "static"
              in Variants::TemplateLinked then "templateLinked"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::PolicyDefinitionDetail::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::PolicyDefinitionDetail.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::PolicyDefinitionDetail.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::PolicyDefinitionDetail.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::PolicyDefinitionDetail.to_json(__v, json) } }
        end
      end
    end
  end

  # A structure that describes a
  # [PolicyDefinintion](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_PolicyDefinintion.html).
  # It will always have either an `StaticPolicy` or a `TemplateLinkedPolicy`
  # element.
  #
  # This data type is used as a response parameter for the
  # [CreatePolicy](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreatePolicy.html)
  # and
  # [ListPolicies](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicies.html)
  # operations.
  module PolicyDefinitionItem
    module Readers
      define_variant_readers(
        {as_static, Variants::Static, AWS::VerifiedPermissions::StaticPolicyDefinitionItem},
        {as_template_linked, Variants::TemplateLinked, AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionItem},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Information about a static policy that wasn't created with a policy
      # template.
      class Static
        getter value : AWS::VerifiedPermissions::StaticPolicyDefinitionItem

        def initialize(@value : AWS::VerifiedPermissions::StaticPolicyDefinitionItem)
        end

        include Readers
        override_variant_reader(as_static, AWS::VerifiedPermissions::StaticPolicyDefinitionItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::StaticPolicyDefinitionItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Information about a template-linked policy that was created by
      # instantiating a policy template.
      class TemplateLinked
        getter value : AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionItem

        def initialize(@value : AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionItem)
        end

        include Readers
        override_variant_reader(as_template_linked, AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Static | Variants::TemplateLinked | Unknown

    define_variant_factories(
      {static, Static, AWS::VerifiedPermissions::StaticPolicyDefinitionItem},
      {template_linked, TemplateLinked, AWS::VerifiedPermissions::TemplateLinkedPolicyDefinitionItem},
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
                 when "static"         then Variants::Static.new(pull)
                 when "templateLinked" then Variants::TemplateLinked.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PolicyDefinitionItem",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PolicyDefinitionItem",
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
              in Variants::Static         then "static"
              in Variants::TemplateLinked then "templateLinked"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::PolicyDefinitionItem::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::PolicyDefinitionItem.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::PolicyDefinitionItem.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::PolicyDefinitionItem.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::PolicyDefinitionItem.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::PolicyEffect, PolicyEffect,
    {Permit, "Permit", ""},
    {Forbid, "Forbid", ""},
  )

  # Contains information about a filter to refine policies returned in a
  # query.
  #
  # This data type is used as a response parameter for the
  # [ListPolicies](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicies.html)
  # operation.
  class PolicyFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters the output to only policies that reference the specified
    # principal.
    member principal : AWS::VerifiedPermissions::EntityReference::Type, "principal", converter: AWS::VerifiedPermissions::EntityReference

    # Filters the output to only policies that reference the specified
    # resource.
    member resource : AWS::VerifiedPermissions::EntityReference::Type, "resource", converter: AWS::VerifiedPermissions::EntityReference

    # Filters the output to only policies of the specified type.
    member policy_type : (AWS::VerifiedPermissions::PolicyType | ::String), "policyType", converter: AWS::VerifiedPermissions::Converters::PolicyType

    # Filters the output to only template-linked policies that were
    # instantiated from the specified policy template.
    member policy_template_id : ::String, "policyTemplateId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ", policy_type="
      @policy_type.inspect(io)
      io << ", policy_template_id="
      @policy_template_id.inspect(io)
      io << ">"
    end
  end

  # Contains information about a policy.
  #
  # This data type is used as a response parameter for the
  # [ListPolicies](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicies.html)
  # operation.
  class PolicyItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the policy store where the policy you want
    # information about is stored.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The identifier of the policy you want information about.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The type of the policy. This is one of the following values:
    #
    # - `STATIC`
    # - `TEMPLATE_LINKED`
    member policy_type : (AWS::VerifiedPermissions::PolicyType | ::String), "policyType", converter: AWS::VerifiedPermissions::Converters::PolicyType, required: true

    # **Required.**
    # The policy definition of an item in the list of policies returned.
    member definition : AWS::VerifiedPermissions::PolicyDefinitionItem::Type, "definition", converter: AWS::VerifiedPermissions::PolicyDefinitionItem, required: true

    # **Required.**
    # The date and time the policy was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time the policy was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The principal associated with the policy.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    # The resource associated with the policy.
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    # The action that a policy permits or forbids. For example, `{"actions":
    # [{"actionId": "ViewPhoto", "actionType": "PhotoFlash::Action"},
    # {"entityID": "SharePhoto", "entityType": "PhotoFlash::Action"}]}`.
    member actions : ::Array(AWS::VerifiedPermissions::ActionIdentifier), "actions"

    # The effect of the decision that a policy returns to an authorization
    # request. For example, `"effect": "Permit"`.
    member effect : (AWS::VerifiedPermissions::PolicyEffect | ::String), "effect", converter: AWS::VerifiedPermissions::Converters::PolicyEffect

    # The name of the policy, if one was assigned when the policy was
    # created or last updated.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", policy_id="
      @policy_id.inspect(io)
      io << ", policy_type="
      @policy_type.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", principal="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ", actions="
      io << "[REDACTED]"
      io << ", effect="
      @effect.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  # Contains filters for the `ListPolicyStoreAliases` operation.
  class PolicyStoreAliasFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the policy store to filter by. Only policy store aliases
    # associated with this policy store are returned.
    member policy_store_id : ::String, "policyStoreId"

    define_shape_methods
  end

  # Contains information about a policy store alias.
  #
  # This data type is used as a response parameter for the
  # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html)
  # operation.
  class PolicyStoreAliasItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the policy store alias.
    member alias_name : ::String, "aliasName", required: true

    # **Required.**
    # The ID of the policy store associated with the alias.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy store alias.
    member alias_arn : ::String, "aliasArn", required: true

    # **Required.**
    # The date and time the policy store alias was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The state of the policy store alias. Policy Store Aliases in the
    # Active state can be used normally. When a policy store alias is
    # deleted, it enters the PendingDeletion state. Policy Store Aliases in
    # the PendingDeletion state cannot be used, and creating a policy store
    # alias with the same alias name will fail.
    member state : (AWS::VerifiedPermissions::AliasState | ::String), "state", converter: AWS::VerifiedPermissions::Converters::AliasState, required: true

    define_shape_methods
  end

  # Contains information about a policy store.
  #
  # This data type is used as a response parameter for the
  # [ListPolicyStores](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStores.html)
  # operation.
  class PolicyStoreItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the policy store.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy store.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time the policy was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The date and time the policy store was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter

    # Descriptive text that you can provide to help with identification of
    # the current policy store.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains details about a policy template
  #
  # This data type is used as a response parameter for the
  # [ListPolicyTemplates](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyTemplates.html)
  # operation.
  class PolicyTemplateItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the policy store that contains the template.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The unique identifier of the policy template.
    member policy_template_id : ::String, "policyTemplateId", required: true

    # **Required.**
    # The date and time that the policy template was created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the policy template was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description attached to the policy template.
    member description : ::String, "description"

    # The name of the policy template, if one was assigned when the policy
    # template was created or last updated.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", policy_template_id="
      @policy_template_id.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::PolicyType, PolicyType,
    {Static, "STATIC", ""},
    {TemplateLinked, "TEMPLATE_LINKED", ""},
  )

  class PutSchemaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store in which to place the schema.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the definition of the schema to be stored. The schema
    # definition must be written in Cedar schema JSON.
    member definition : AWS::VerifiedPermissions::SchemaDefinition::Type, "definition", converter: AWS::VerifiedPermissions::SchemaDefinition, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutSchemaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the policy store that contains the schema.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Identifies the namespaces of the entities referenced by this schema.
    member namespaces : ::Array(::String), "namespaces", required: true

    # **Required.**
    # The date and time that the schema was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the schema was last updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", namespaces="
      io << "[REDACTED]"
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ">"
    end
  end

  # Contains information about a resource conflict.
  class ResourceConflict
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the resource involved in a conflict.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The type of the resource involved in a conflict.
    member resource_type : (AWS::VerifiedPermissions::ResourceType | ::String), "resourceType", converter: AWS::VerifiedPermissions::Converters::ResourceType, required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The unique ID of the resource referenced in the failed request.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The resource type of the resource referenced in the failed request.
    member resource_type : (AWS::VerifiedPermissions::ResourceType | ::String), "resourceType", converter: AWS::VerifiedPermissions::Converters::ResourceType

    define_shape_methods
  end

  # The request failed because it references a resource that doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::ResourceType, ResourceType,
    {IdentitySource, "IDENTITY_SOURCE", ""},
    {PolicyStore, "POLICY_STORE", ""},
    {Policy, "POLICY", ""},
    {PolicyTemplate, "POLICY_TEMPLATE", ""},
    {Schema, "SCHEMA", ""},
    {PolicyStoreAlias, "POLICY_STORE_ALIAS", ""},
  )

  # Contains a list of principal types, resource types, and actions that can
  # be specified in policies stored in the same policy store. If the
  # validation mode for the policy store is set to `STRICT`, then policies
  # that can't be validated by this schema are rejected by Verified
  # Permissions and can't be stored in the policy store.
  module SchemaDefinition
    module Readers
      define_variant_readers(
        {as_cedar_json, Variants::CedarJson, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A JSON string representation of the schema supported by applications
      # that use this policy store. To delete the schema, run
      # [PutSchema](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_PutSchema.html)
      # with `{}` for this parameter. For more information, see [Policy store
      # schema](https://docs.aws.amazon.com/verifiedpermissions/latest/userguide/schema.html)
      # in the *Amazon Verified Permissions User Guide*.
      class CedarJson
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_cedar_json, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CedarJson | Unknown

    define_variant_factories(
      {cedar_json, CedarJson, ::String},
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
                 when "cedarJson" then Variants::CedarJson.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SchemaDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SchemaDefinition",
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
              in Variants::CedarJson then "cedarJson"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::SchemaDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::SchemaDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::SchemaDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::SchemaDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::SchemaDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The resource type of the resource referenced in the failed request.
    member resource_type : (AWS::VerifiedPermissions::ResourceType | ::String), "resourceType", converter: AWS::VerifiedPermissions::Converters::ResourceType

    # The unique ID of the resource referenced in the failed request.
    member resource_id : ::String, "resourceId"

    # The code for the Amazon Web Services service that owns the quota.
    member service_code : ::String, "serviceCode"

    # The quota code recognized by the Amazon Web Services Service Quotas
    # service.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request failed because it would cause a service quota to be
  # exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Contains information about a static policy.
  #
  # This data type is used as a field that is part of the
  # [PolicyDefinitionDetail](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_PolicyDefinitionDetail.html)
  # type.
  class StaticPolicyDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The policy content of the static policy, written in the Cedar policy
    # language.
    member statement : ::String, "statement", required: true

    # The description of the static policy.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " statement="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure that contains details about a static policy. It includes the
  # description and policy body.
  #
  # This data type is used within a
  # [PolicyDefinition](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_PolicyDefinition.html)
  # structure as part of a request parameter for the
  # [CreatePolicy](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreatePolicy.html)
  # operation.
  class StaticPolicyDefinitionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content of the static policy written in the Cedar policy language.
    member statement : ::String, "statement", required: true

    # A description of the static policy.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " statement="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A structure that contains details about a static policy. It includes the
  # description and policy statement.
  #
  # This data type is used within a
  # [PolicyDefinition](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_PolicyDefinition.html)
  # structure as part of a request parameter for the
  # [CreatePolicy](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreatePolicy.html)
  # operation.
  class StaticPolicyDefinitionItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the static policy.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource that you're adding tags to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The list of key-value pairs to associate with the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains information about a policy created by instantiating a policy
  # template.
  class TemplateLinkedPolicyDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the policy template used to create this
    # policy.
    member policy_template_id : ::String, "policyTemplateId", required: true

    # The principal associated with this template-linked policy. Verified
    # Permissions substitutes this principal for the `?principal`
    # placeholder in the policy template when it evaluates an authorization
    # request.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    # The resource associated with this template-linked policy. Verified
    # Permissions substitutes this resource for the `?resource` placeholder
    # in the policy template when it evaluates an authorization request.
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_template_id="
      @policy_template_id.inspect(io)
      io << ", principal="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a policy that was created by instantiating a
  # policy template.
  class TemplateLinkedPolicyDefinitionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the policy template used to create this
    # policy.
    member policy_template_id : ::String, "policyTemplateId", required: true

    # The principal associated with this template-linked policy. Verified
    # Permissions substitutes this principal for the `?principal`
    # placeholder in the policy template when it evaluates an authorization
    # request.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    # The resource associated with this template-linked policy. Verified
    # Permissions substitutes this resource for the `?resource` placeholder
    # in the policy template when it evaluates an authorization request.
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_template_id="
      @policy_template_id.inspect(io)
      io << ", principal="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains information about a policy created by instantiating a policy
  # template.
  class TemplateLinkedPolicyDefinitionItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the policy template used to create this
    # policy.
    member policy_template_id : ::String, "policyTemplateId", required: true

    # The principal associated with this template-linked policy. Verified
    # Permissions substitutes this principal for the `?principal`
    # placeholder in the policy template when it evaluates an authorization
    # request.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    # The resource associated with this template-linked policy. Verified
    # Permissions substitutes this resource for the `?resource` placeholder
    # in the policy template when it evaluates an authorization request.
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_template_id="
      @policy_template_id.inspect(io)
      io << ", principal="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The code for the Amazon Web Services service that owns the quota.
    member service_code : ::String, "serviceCode"

    # The quota code recognized by the Amazon Web Services Service Quotas
    # service.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request failed because it exceeded a throttling quota.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # No more tags be added because the limit (50) has been reached. To add
  # new tags, use `UntagResource` to remove existing tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the resource from which you are removing tags.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The user group entities from an Amazon Cognito user pool identity
  # source.
  class UpdateCognitoGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the schema entity type that's mapped to the user pool
    # group. Defaults to `AWS::CognitoGroup`.
    member group_entity_type : ::String, "groupEntityType", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " group_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains configuration details of a Amazon Cognito user pool for use
  # with an identity source.
  class UpdateCognitoUserPoolConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the Amazon Cognito user pool associated with this identity source.
    member user_pool_arn : ::String, "userPoolArn", required: true

    # The client ID of an app client that is configured for the specified
    # Amazon Cognito user pool.
    member client_ids : ::Array(::String), "clientIds"

    # The configuration of the user groups from an Amazon Cognito user pool
    # identity source.
    member group_configuration : AWS::VerifiedPermissions::UpdateCognitoGroupConfiguration, "groupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_pool_arn="
      @user_pool_arn.inspect(io)
      io << ", client_ids="
      io << "[REDACTED]"
      io << ", group_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains an update to replace the configuration in an existing identity
  # source.
  module UpdateConfiguration
    module Readers
      define_variant_readers(
        {as_cognito_user_pool_configuration, Variants::CognitoUserPoolConfiguration, AWS::VerifiedPermissions::UpdateCognitoUserPoolConfiguration},
        {as_open_id_connect_configuration, Variants::OpenIdConnectConfiguration, AWS::VerifiedPermissions::UpdateOpenIdConnectConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains configuration details of a Amazon Cognito user pool.
      class CognitoUserPoolConfiguration
        getter value : AWS::VerifiedPermissions::UpdateCognitoUserPoolConfiguration

        def initialize(@value : AWS::VerifiedPermissions::UpdateCognitoUserPoolConfiguration)
        end

        include Readers
        override_variant_reader(as_cognito_user_pool_configuration, AWS::VerifiedPermissions::UpdateCognitoUserPoolConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::UpdateCognitoUserPoolConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains configuration details of an OpenID Connect (OIDC) identity
      # provider, or identity source, that Verified Permissions can use to
      # generate entities from authenticated identities. It specifies the
      # issuer URL, token type that you want to use, and policy store entity
      # details.
      class OpenIdConnectConfiguration
        getter value : AWS::VerifiedPermissions::UpdateOpenIdConnectConfiguration

        def initialize(@value : AWS::VerifiedPermissions::UpdateOpenIdConnectConfiguration)
        end

        include Readers
        override_variant_reader(as_open_id_connect_configuration, AWS::VerifiedPermissions::UpdateOpenIdConnectConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::UpdateOpenIdConnectConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CognitoUserPoolConfiguration | Variants::OpenIdConnectConfiguration | Unknown

    define_variant_factories(
      {cognito_user_pool_configuration, CognitoUserPoolConfiguration, AWS::VerifiedPermissions::UpdateCognitoUserPoolConfiguration},
      {open_id_connect_configuration, OpenIdConnectConfiguration, AWS::VerifiedPermissions::UpdateOpenIdConnectConfiguration},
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
                 when "cognitoUserPoolConfiguration" then Variants::CognitoUserPoolConfiguration.new(pull)
                 when "openIdConnectConfiguration"   then Variants::OpenIdConnectConfiguration.new(pull)
                 else                                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateConfiguration",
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
              in Variants::CognitoUserPoolConfiguration then "cognitoUserPoolConfiguration"
              in Variants::OpenIdConnectConfiguration   then "openIdConnectConfiguration"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::UpdateConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::UpdateConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::UpdateConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::UpdateConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::UpdateConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  class UpdateIdentitySourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the identity source
    # that you want to update.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the ID of the identity source that you want to update.
    member identity_source_id : ::String, "identitySourceId", required: true

    # **Required.**
    # Specifies the details required to communicate with the identity
    # provider (IdP) associated with this identity source.
    member update_configuration : AWS::VerifiedPermissions::UpdateConfiguration::Type, "updateConfiguration", converter: AWS::VerifiedPermissions::UpdateConfiguration, required: true

    # Specifies the data type of principals generated for identities
    # authenticated by the identity source.
    member principal_entity_type : ::String, "principalEntityType"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", identity_source_id="
      @identity_source_id.inspect(io)
      io << ", update_configuration="
      io << "[REDACTED]"
      io << ", principal_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateIdentitySourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date and time that the updated identity source was originally
    # created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the updated identity source.
    member identity_source_id : ::String, "identitySourceId", required: true

    # **Required.**
    # The date and time that the identity source was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The ID of the policy store that contains the updated identity source.
    member policy_store_id : ::String, "policyStoreId", required: true

    define_shape_methods
  end

  # The configuration of an OpenID Connect (OIDC) identity source for
  # handling access token claims. Contains the claim that you want to
  # identify as the principal in an authorization request, and the values of
  # the `aud` claim, or audiences, that you want to accept.
  #
  # This data type is part of a
  # [UpdateOpenIdConnectTokenSelection](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdateOpenIdConnectTokenSelection.html)
  # structure, which is a parameter to
  # [UpdateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdateIdentitySource.html).
  class UpdateOpenIdConnectAccessTokenConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The claim that determines the principal in OIDC access tokens. For
    # example, `sub`.
    member principal_id_claim : ::String, "principalIdClaim", default: "sub"

    # The access token `aud` claim values that you want to accept in your
    # policy store. For example, `https://myapp.example.com,
    # https://myapp2.example.com`.
    member audiences : ::Array(::String), "audiences"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal_id_claim="
      io << "[REDACTED]"
      io << ", audiences="
      @audiences.inspect(io)
      io << ">"
    end
  end

  # Contains configuration details of an OpenID Connect (OIDC) identity
  # provider, or identity source, that Verified Permissions can use to
  # generate entities from authenticated identities. It specifies the issuer
  # URL, token type that you want to use, and policy store entity details.
  #
  # This data type is part of a
  # [UpdateConfiguration](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdateConfiguration.html)
  # structure, which is a parameter to
  # [UpdateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdateIdentitySource.html).
  class UpdateOpenIdConnectConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The issuer URL of an OIDC identity provider. This URL must have an
    # OIDC discovery endpoint at the path
    # `.well-known/openid-configuration`.
    member issuer : ::String, "issuer", required: true

    # **Required.**
    # The token type that you want to process from your OIDC identity
    # provider. Your policy store can process either identity (ID) or access
    # tokens from a given OIDC identity source.
    member token_selection : AWS::VerifiedPermissions::UpdateOpenIdConnectTokenSelection::Type, "tokenSelection", converter: AWS::VerifiedPermissions::UpdateOpenIdConnectTokenSelection, required: true

    # A descriptive string that you want to prefix to user entities from
    # your OIDC identity provider. For example, if you set an
    # `entityIdPrefix` of `MyOIDCProvider`, you can reference principals in
    # your policies in the format `MyCorp::User::MyOIDCProvider|Carlos`.
    member entity_id_prefix : ::String, "entityIdPrefix"

    # The claim in OIDC identity provider tokens that indicates a user's
    # group membership, and the entity type that you want to map it to. For
    # example, this object can map the contents of a `groups` claim to
    # `MyCorp::UserGroup`.
    member group_configuration : AWS::VerifiedPermissions::UpdateOpenIdConnectGroupConfiguration, "groupConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " issuer="
      @issuer.inspect(io)
      io << ", token_selection="
      io << "[REDACTED]"
      io << ", entity_id_prefix="
      io << "[REDACTED]"
      io << ", group_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The claim in OIDC identity provider tokens that indicates a user's group
  # membership, and the entity type that you want to map it to. For example,
  # this object can map the contents of a `groups` claim to
  # `MyCorp::UserGroup`.
  #
  # This data type is part of a
  # [UpdateOpenIdConnectConfiguration](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdateOpenIdConnectConfiguration.html)
  # structure, which is a parameter to
  # [UpdateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdateIdentitySource.html).
  class UpdateOpenIdConnectGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The token claim that you want Verified Permissions to interpret as
    # group membership. For example, `groups`.
    member group_claim : ::String, "groupClaim", required: true

    # **Required.**
    # The policy store entity type that you want to map your users' group
    # claim to. For example, `MyCorp::UserGroup`. A group entity type is an
    # entity that can have a user entity type as a member.
    member group_entity_type : ::String, "groupEntityType", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " group_claim="
      io << "[REDACTED]"
      io << ", group_entity_type="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration of an OpenID Connect (OIDC) identity source for
  # handling identity (ID) token claims. Contains the claim that you want to
  # identify as the principal in an authorization request, and the values of
  # the `aud` claim, or audiences, that you want to accept.
  #
  # This data type is part of a
  # [UpdateOpenIdConnectTokenSelection](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdateOpenIdConnectTokenSelection.html)
  # structure, which is a parameter to
  # [UpdateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdateIdentitySource.html).
  class UpdateOpenIdConnectIdentityTokenConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The claim that determines the principal in OIDC access tokens. For
    # example, `sub`.
    member principal_id_claim : ::String, "principalIdClaim", default: "sub"

    # The ID token audience, or client ID, claim values that you want to
    # accept in your policy store from an OIDC identity provider. For
    # example, `1example23456789, 2example10111213`.
    member client_ids : ::Array(::String), "clientIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " principal_id_claim="
      io << "[REDACTED]"
      io << ", client_ids="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The token type that you want to process from your OIDC identity provider.
  # Your policy store can process either identity (ID) or access tokens from a
  # given OIDC identity source.
  #
  # This data type is part of a
  # [UpdateOpenIdConnectConfiguration](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdateOpenIdConnectConfiguration.html)
  # structure, which is a parameter to
  # [UpdateIdentitySource](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdateIdentitySource.html).
  module UpdateOpenIdConnectTokenSelection
    module Readers
      define_variant_readers(
        {as_access_token_only, Variants::AccessTokenOnly, AWS::VerifiedPermissions::UpdateOpenIdConnectAccessTokenConfiguration},
        {as_identity_token_only, Variants::IdentityTokenOnly, AWS::VerifiedPermissions::UpdateOpenIdConnectIdentityTokenConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The OIDC configuration for processing access tokens. Contains allowed
      # audience claims, for example `https://auth.example.com`, and the claim
      # that you want to map to the principal, for example `sub`.
      class AccessTokenOnly
        getter value : AWS::VerifiedPermissions::UpdateOpenIdConnectAccessTokenConfiguration

        def initialize(@value : AWS::VerifiedPermissions::UpdateOpenIdConnectAccessTokenConfiguration)
        end

        include Readers
        override_variant_reader(as_access_token_only, AWS::VerifiedPermissions::UpdateOpenIdConnectAccessTokenConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::UpdateOpenIdConnectAccessTokenConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The OIDC configuration for processing identity (ID) tokens. Contains
      # allowed client ID claims, for example `1example23456789`, and the
      # claim that you want to map to the principal, for example `sub`.
      class IdentityTokenOnly
        getter value : AWS::VerifiedPermissions::UpdateOpenIdConnectIdentityTokenConfiguration

        def initialize(@value : AWS::VerifiedPermissions::UpdateOpenIdConnectIdentityTokenConfiguration)
        end

        include Readers
        override_variant_reader(as_identity_token_only, AWS::VerifiedPermissions::UpdateOpenIdConnectIdentityTokenConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::UpdateOpenIdConnectIdentityTokenConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AccessTokenOnly | Variants::IdentityTokenOnly | Unknown

    define_variant_factories(
      {access_token_only, AccessTokenOnly, AWS::VerifiedPermissions::UpdateOpenIdConnectAccessTokenConfiguration},
      {identity_token_only, IdentityTokenOnly, AWS::VerifiedPermissions::UpdateOpenIdConnectIdentityTokenConfiguration},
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
                 when "accessTokenOnly"   then Variants::AccessTokenOnly.new(pull)
                 when "identityTokenOnly" then Variants::IdentityTokenOnly.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateOpenIdConnectTokenSelection",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateOpenIdConnectTokenSelection",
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
              in Variants::AccessTokenOnly   then "accessTokenOnly"
              in Variants::IdentityTokenOnly then "identityTokenOnly"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::UpdateOpenIdConnectTokenSelection::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::UpdateOpenIdConnectTokenSelection.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::UpdateOpenIdConnectTokenSelection.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::UpdateOpenIdConnectTokenSelection.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::UpdateOpenIdConnectTokenSelection.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains information about updates to be applied to a policy.
  #
  # This data type is used as a request parameter in the
  # [UpdatePolicy](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicy.html)
  # operation.
  module UpdatePolicyDefinition
    module Readers
      define_variant_readers(
        {as_static, Variants::Static, AWS::VerifiedPermissions::UpdateStaticPolicyDefinition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains details about the updates to be applied to a static policy.
      class Static
        getter value : AWS::VerifiedPermissions::UpdateStaticPolicyDefinition

        def initialize(@value : AWS::VerifiedPermissions::UpdateStaticPolicyDefinition)
        end

        include Readers
        override_variant_reader(as_static, AWS::VerifiedPermissions::UpdateStaticPolicyDefinition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::VerifiedPermissions::UpdateStaticPolicyDefinition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Static | Unknown

    define_variant_factories(
      {static, Static, AWS::VerifiedPermissions::UpdateStaticPolicyDefinition},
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
                 when "static" then Variants::Static.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdatePolicyDefinition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdatePolicyDefinition",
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
              in Variants::Static then "static"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("VerifiedPermissions::UpdatePolicyDefinition::Unknown"))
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
        pull.read_array { arr << ::AWS::VerifiedPermissions::UpdatePolicyDefinition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::VerifiedPermissions::UpdatePolicyDefinition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::VerifiedPermissions::UpdatePolicyDefinition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::VerifiedPermissions::UpdatePolicyDefinition.to_json(__v, json) } }
        end
      end
    end
  end

  class UpdatePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the policy that you
    # want to update.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the ID of the policy that you want to update. To find this
    # value, you can use
    # [ListPolicies](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicies.html).
    #
    # You can use the policy name in place of the policy ID. When using a
    # name, prefix it with `name/`. For example:
    #
    # - ID: `SPEXAMPLEabcdefg111111`
    # - Name: `name/example-policy`
    member policy_id : ::String, "policyId", required: true

    # Specifies the updated policy content that you want to replace on the
    # specified policy. The content must be valid Cedar policy language
    # text.
    #
    # If you don't specify this parameter, the existing policy definition
    # remains unchanged.
    #
    # You can change only the following elements from the policy definition:
    #
    # - The `action` referenced by the policy.
    # - Any conditional clauses, such as `when` or `unless` clauses.
    #
    # You **can't** change the following elements:
    #
    # - Changing from `static` to `templateLinked`.
    # - Changing the effect of the policy from `permit` or `forbid`.
    # - The `principal` referenced by the policy.
    # - The `resource` referenced by the policy.
    member definition : AWS::VerifiedPermissions::UpdatePolicyDefinition::Type, "definition", converter: AWS::VerifiedPermissions::UpdatePolicyDefinition

    # Specifies a name for the policy that is unique among all policies
    # within the policy store. You can use the name in place of the policy
    # ID in API operations that reference the policy. The name must be
    # prefixed with `name/`.
    #
    # **Note:**
    #
    # If you don't include the name in an update request, the existing name
    # is unchanged. To remove a name, set it to an empty string (`""`).
    #
    # If you specify a name that is already associated with another policy
    # in the policy store, you receive a `ConflictException` error.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", policy_id="
      @policy_id.inspect(io)
      io << ", definition="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class UpdatePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy store that contains the policy that was updated.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The ID of the policy that was updated.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The type of the policy that was updated.
    member policy_type : (AWS::VerifiedPermissions::PolicyType | ::String), "policyType", converter: AWS::VerifiedPermissions::Converters::PolicyType, required: true

    # **Required.**
    # The date and time that the policy was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the policy was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The principal specified in the policy's scope. This element isn't
    # included in the response when `Principal` isn't present in the policy
    # content.
    member principal : AWS::VerifiedPermissions::EntityIdentifier, "principal"

    # The resource specified in the policy's scope. This element isn't
    # included in the response when `Resource` isn't present in the policy
    # content.
    member resource : AWS::VerifiedPermissions::EntityIdentifier, "resource"

    # The action that a policy permits or forbids. For example, `{"actions":
    # [{"actionId": "ViewPhoto", "actionType": "PhotoFlash::Action"},
    # {"entityID": "SharePhoto", "entityType": "PhotoFlash::Action"}]}`.
    member actions : ::Array(AWS::VerifiedPermissions::ActionIdentifier), "actions"

    # The effect of the decision that a policy returns to an authorization
    # request. For example, `"effect": "Permit"`.
    member effect : (AWS::VerifiedPermissions::PolicyEffect | ::String), "effect", converter: AWS::VerifiedPermissions::Converters::PolicyEffect

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", policy_id="
      @policy_id.inspect(io)
      io << ", policy_type="
      @policy_type.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_updated_date="
      @last_updated_date.inspect(io)
      io << ", principal="
      io << "[REDACTED]"
      io << ", resource="
      io << "[REDACTED]"
      io << ", actions="
      io << "[REDACTED]"
      io << ", effect="
      @effect.inspect(io)
      io << ">"
    end
  end

  class UpdatePolicyStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that you want to update
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # A structure that defines the validation settings that want to enable
    # for the policy store.
    member validation_settings : AWS::VerifiedPermissions::ValidationSettings, "validationSettings", required: true

    # Specifies whether the policy store can be deleted. If enabled, the
    # policy store can't be deleted.
    #
    # When you call `UpdatePolicyStore`, this parameter is unchanged unless
    # explicitly included in the call.
    member deletion_protection : (AWS::VerifiedPermissions::DeletionProtection | ::String), "deletionProtection", converter: AWS::VerifiedPermissions::Converters::DeletionProtection

    # Descriptive text that you can provide to help with identification of
    # the current policy store.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", validation_settings="
      @validation_settings.inspect(io)
      io << ", deletion_protection="
      @deletion_protection.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdatePolicyStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the updated policy store.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The [Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html)
    # of the updated policy store.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The date and time that the policy store was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the policy store was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  class UpdatePolicyTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the ID of the policy store that contains the policy template
    # that you want to update.
    #
    # To specify a policy store, use its ID or alias name. When using an
    # alias name, prefix it with `policy-store-alias/`. For example:
    #
    # - ID: `PSEXAMPLEabcdefg111111`
    # - Alias name: `policy-store-alias/example-policy-store`
    #
    # To view aliases, use
    # [ListPolicyStoreAliases](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_ListPolicyStoreAliases.html).
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # Specifies the ID of the policy template that you want to update.
    #
    # You can use the policy template name in place of the policy template
    # ID. When using a name, prefix it with `name/`. For example:
    #
    # - ID: `PTEXAMPLEabcdefg111111`
    # - Name: `name/example-policy-template`
    member policy_template_id : ::String, "policyTemplateId", required: true

    # Specifies a new description to apply to the policy template.
    member description : ::String, "description"

    # **Required.**
    # Specifies new statement content written in Cedar policy language to
    # replace the current body of the policy template.
    #
    # You can change only the following elements of the policy body:
    #
    # - The `action` referenced by the policy template.
    # - Any conditional clauses, such as `when` or `unless` clauses.
    #
    # You **can't** change the following elements:
    #
    # - The effect (`permit` or `forbid`) of the policy template.
    # - The `principal` referenced by the policy template.
    # - The `resource` referenced by the policy template.
    member statement : ::String, "statement", required: true

    # Specifies a name for the policy template that is unique among all
    # policy templates within the policy store. You can use the name in
    # place of the policy template ID in API operations that reference the
    # policy template. The name must be prefixed with `name/`.
    #
    # **Note:**
    #
    # If you don't include the name in an update request, the existing name
    # is unchanged. To remove a name, set it to an empty string (`""`).
    #
    # If you specify a name that is already associated with another policy
    # template in the policy store, you receive a `ConflictException` error.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " policy_store_id="
      @policy_store_id.inspect(io)
      io << ", policy_template_id="
      @policy_template_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", statement="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  class UpdatePolicyTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the policy store that contains the updated policy template.
    member policy_store_id : ::String, "policyStoreId", required: true

    # **Required.**
    # The ID of the updated policy template.
    member policy_template_id : ::String, "policyTemplateId", required: true

    # **Required.**
    # The date and time that the policy template was originally created.
    member created_date : ::Time, "createdDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time that the policy template was most recently updated.
    member last_updated_date : ::Time, "lastUpdatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Contains information about an update to a static policy.
  class UpdateStaticPolicyDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the Cedar policy language text to be added to or replaced on
    # the static policy.
    #
    # **Important:**
    #
    # You can change only the following elements from the original content:
    #
    # - The `action` referenced by the policy.
    # - Any conditional clauses, such as `when` or `unless` clauses.
    #
    # You **can't** change the following elements:
    #
    # - Changing from `StaticPolicy` to `TemplateLinkedPolicy`.
    # - The effect (`permit` or `forbid`) of the policy.
    # - The `principal` referenced by the policy.
    # - The `resource` referenced by the policy.
    member statement : ::String, "statement", required: true

    # Specifies the description to be added to or replaced on the static
    # policy.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " statement="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The list of fields that aren't valid.
    member field_list : ::Array(AWS::VerifiedPermissions::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request failed because one or more input parameters don't satisfy
  # their constraint requirements. The output is provided as a list of
  # fields and a reason for each field that isn't valid.
  #
  # The possible reasons include the following:
  #
  # - **UnrecognizedEntityType** The policy includes an entity type that
  #   isn't found in the schema.
  # - **UnrecognizedActionId** The policy includes an action id that isn't
  #   found in the schema.
  # - **InvalidActionApplication** The policy includes an action that,
  #   according to the schema, doesn't support the specified principal and
  #   resource.
  # - **UnexpectedType** The policy included an operand that isn't a valid
  #   type for the specified operation.
  # - **IncompatibleTypes** The types of elements included in a `set`, or
  #   the types of expressions used in an `if...then...else` clause aren't
  #   compatible in this context.
  # - **MissingAttribute** The policy attempts to access a record or entity
  #   attribute that isn't specified in the schema. Test for the existence
  #   of the attribute first before attempting to access its value. For more
  #   information, see the [has (presence of attribute test)
  #   operator](https://docs.cedarpolicy.com/policies/syntax-operators.html#has-presence-of-attribute-test)
  #   in the *Cedar Policy Language Guide*.
  # - **UnsafeOptionalAttributeAccess** The policy attempts to access a
  #   record or entity attribute that is optional and isn't guaranteed to be
  #   present. Test for the existence of the attribute first before
  #   attempting to access its value. For more information, see the [has
  #   (presence of attribute test)
  #   operator](https://docs.cedarpolicy.com/policies/syntax-operators.html#has-presence-of-attribute-test)
  #   in the *Cedar Policy Language Guide*.
  # - **ImpossiblePolicy** Cedar has determined that a policy condition
  #   always evaluates to false. If the policy is always false, it can never
  #   apply to any query, and so it can never affect an authorization
  #   decision.
  # - **WrongNumberArguments** The policy references an extension type with
  #   the wrong number of arguments.
  # - **FunctionArgumentValidationError** Cedar couldn't parse the argument
  #   passed to an extension type. For example, a string that is to be
  #   parsed as an IPv4 address can contain only digits and the period
  #   character.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Details about a field that failed policy validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the specific element that Verified Permissions found to be
    # not valid.
    member path : ::String, "path", required: true

    # **Required.**
    # Describes the policy validation error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::VerifiedPermissions::ValidationMode, ValidationMode,
    {Off, "OFF", ""},
    {Strict, "STRICT", ""},
  )

  # A structure that contains Cedar policy validation settings for the
  # policy store. The validation mode determines which validation failures
  # that Cedar considers serious enough to block acceptance of a new or
  # edited static policy or policy template.
  #
  # This data type is used as a request parameter in the
  # [CreatePolicyStore](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_CreatePolicyStore.html)
  # and
  # [UpdatePolicyStore](https://docs.aws.amazon.com/verifiedpermissions/latest/apireference/API_UpdatePolicyStore.html)
  # operations.
  class ValidationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The validation mode currently configured for this policy store. The
    # valid values are:
    #
    # - **OFF** – Neither Verified Permissions nor Cedar perform any
    #   validation on policies. No validation errors are reported by either
    #   service.
    # - **STRICT** – Requires a schema to be present in the policy store.
    #   Cedar performs validation on all submitted new or updated static
    #   policies and policy templates. Any that fail validation are rejected
    #   and Cedar doesn't store them in the policy store.
    #
    # **Important:**
    #
    # If `Mode=STRICT` and the policy store doesn't contain a schema,
    # Verified Permissions rejects all static policies and policy templates
    # because there is no schema to validate against.
    #
    # To submit a static policy or policy template without a schema, you
    # must turn off validation.
    member mode : (AWS::VerifiedPermissions::ValidationMode | ::String), "mode", converter: AWS::VerifiedPermissions::Converters::ValidationMode, required: true

    define_shape_methods
  end
end
