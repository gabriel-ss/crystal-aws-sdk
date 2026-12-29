require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::NetworkSecurityManager
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Determines which accounts are in scope. Exactly one of `includeAll`,
  # `include`, or `exclude` is set.
  module AccountFilter
    module Readers
      define_variant_readers(
        {as_include_v, Variants::Include, AWS::NetworkSecurityManager::AccountSet},
        {as_exclude, Variants::Exclude, AWS::NetworkSecurityManager::AccountSet},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Includes all accounts. No account filtering is applied.
      class IncludeAll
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

      # Includes only the specified accounts and organizational units.
      class Include
        getter value : AWS::NetworkSecurityManager::AccountSet

        def initialize(@value : AWS::NetworkSecurityManager::AccountSet)
        end

        include Readers
        override_variant_reader(as_include_v, AWS::NetworkSecurityManager::AccountSet)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::AccountSet.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Excludes the specified accounts and organizational units. All others
      # are in scope.
      class Exclude
        getter value : AWS::NetworkSecurityManager::AccountSet

        def initialize(@value : AWS::NetworkSecurityManager::AccountSet)
        end

        include Readers
        override_variant_reader(as_exclude, AWS::NetworkSecurityManager::AccountSet)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::AccountSet.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IncludeAll | Variants::Include | Variants::Exclude | Unknown

    define_variant_factories(
      {include_all, IncludeAll, ::Nil},
      {include_v, Include, AWS::NetworkSecurityManager::AccountSet},
      {exclude, Exclude, AWS::NetworkSecurityManager::AccountSet},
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
                 when "includeAll" then Variants::IncludeAll.new(pull)
                 when "include"    then Variants::Include.new(pull)
                 when "exclude"    then Variants::Exclude.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AccountFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AccountFilter",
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
              in Variants::IncludeAll then "includeAll"
              in Variants::Include    then "include"
              in Variants::Exclude    then "exclude"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkSecurityManager::AccountFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::NetworkSecurityManager::AccountFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkSecurityManager::AccountFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkSecurityManager::AccountFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkSecurityManager::AccountFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # A reference to an AWS account, with optional display metadata.
  class AccountReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS account ID.
    member account_id : ::String, "accountId", required: true

    # The display name of the account.
    member name : ::String, "name"

    # The email address associated with the account.
    member email : ::String, "email"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A set of AWS accounts and organizational units.
  class AccountSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of AWS account IDs.
    member account_ids : ::Array(::String), "accountIds"

    # The AWS Organizations organizational units (OUs) in the selection.
    member organizational_units : ::Array(::String), "organizationalUnits"

    define_shape_methods
  end

  # The details of an AWS Network Security Manager administrator account.
  class AdminAccountDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS account ID of the administrator account.
    member admin_account : ::String, "adminAccount", required: true

    # **Required.**
    # The priority assigned to the administrator account.
    member priority : ::Int32, "priority", required: true

    # The administrative scope, which defines the accounts, organizational
    # units, and firewall types that the administrator can manage.
    member admin_scope : AWS::NetworkSecurityManager::AdminScope, "adminScope"

    # The status of the administrator account, either `ONBOARDED` or
    # `OFFBOARDED`.
    member status : (AWS::NetworkSecurityManager::AdminAccountStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::AdminAccountStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " admin_account="
      @admin_account.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", admin_scope="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::AdminAccountStatus, AdminAccountStatus,
    {Onboarded, "ONBOARDED", ""},
    {Offboarded, "OFFBOARDED", ""},
  )

  # Summary information about an AWS Network Security Manager administrator
  # account.
  class AdminAccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS account ID.
    member account_id : ::String, "accountId", required: true

    # The priority assigned to the administrator account.
    member priority : ::Int32, "priority"

    # The name of the administrator account.
    member name : ::String, "name"

    # The email address associated with the account.
    member email : ::String, "email"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", priority="
      @priority.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Defines the firewall types that an administrator can create and manage.
  class AdminFirewallTypeScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether the administrator can manage all firewall types,
    # except for third-party firewall types.
    member all_firewall_types_enabled : ::Bool, "allFirewallTypesEnabled"

    # The list of firewall types that the administrator can manage.
    member firewall_types : ::Array((AWS::NetworkSecurityManager::PolicyFirewallType | ::String)), "firewallTypes", converter: ::JSON::ArrayConverter(AWS::NetworkSecurityManager::Converters::PolicyFirewallType)

    define_shape_methods
  end

  # Defines the accounts, organizational units, and firewall types that an
  # administrator can manage.
  class AdminScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filter that determines which accounts and organizational units are
    # in the administrator's scope.
    member scope_filter : AWS::NetworkSecurityManager::AdminScopeFilter::Type, "scopeFilter", converter: AWS::NetworkSecurityManager::AdminScopeFilter

    # The firewall types that the administrator can create and manage.
    member firewall_type_scope : AWS::NetworkSecurityManager::AdminFirewallTypeScope, "firewallTypeScope"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " scope_filter="
      io << "[REDACTED]"
      io << ", firewall_type_scope="
      @firewall_type_scope.inspect(io)
      io << ">"
    end
  end

  # Determines which accounts and organizational units are in an
  # administrator's scope. This is the reference form, which includes display
  # metadata.
  module AdminScopeFilter
    module Readers
      define_variant_readers(
        {as_include_only, Variants::IncludeOnly, AWS::NetworkSecurityManager::AdminScopeSelection},
        {as_exclude_only, Variants::ExcludeOnly, AWS::NetworkSecurityManager::AdminScopeSelection},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # All accounts and organizational units are in scope.
      class IncludeAll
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

      # Only the specified accounts and organizational units are in the
      # administrator's scope.
      class IncludeOnly
        getter value : AWS::NetworkSecurityManager::AdminScopeSelection

        def initialize(@value : AWS::NetworkSecurityManager::AdminScopeSelection)
        end

        include Readers
        override_variant_reader(as_include_only, AWS::NetworkSecurityManager::AdminScopeSelection)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::AdminScopeSelection.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The accounts and organizational units to exclude from the
      # administrator's scope. All others are in scope.
      class ExcludeOnly
        getter value : AWS::NetworkSecurityManager::AdminScopeSelection

        def initialize(@value : AWS::NetworkSecurityManager::AdminScopeSelection)
        end

        include Readers
        override_variant_reader(as_exclude_only, AWS::NetworkSecurityManager::AdminScopeSelection)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::AdminScopeSelection.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IncludeAll | Variants::IncludeOnly | Variants::ExcludeOnly | Unknown

    define_variant_factories(
      {include_all, IncludeAll, ::Nil},
      {include_only, IncludeOnly, AWS::NetworkSecurityManager::AdminScopeSelection},
      {exclude_only, ExcludeOnly, AWS::NetworkSecurityManager::AdminScopeSelection},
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
                 when "includeAll"  then Variants::IncludeAll.new(pull)
                 when "includeOnly" then Variants::IncludeOnly.new(pull)
                 when "excludeOnly" then Variants::ExcludeOnly.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AdminScopeFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AdminScopeFilter",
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
              in Variants::IncludeAll  then "includeAll"
              in Variants::IncludeOnly then "includeOnly"
              in Variants::ExcludeOnly then "excludeOnly"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkSecurityManager::AdminScopeFilter::Unknown"))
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
        pull.read_array { arr << ::AWS::NetworkSecurityManager::AdminScopeFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkSecurityManager::AdminScopeFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkSecurityManager::AdminScopeFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkSecurityManager::AdminScopeFilter.to_json(__v, json) } }
        end
      end
    end
  end

  # Determines which accounts and organizational units are in an
  # administrator's scope. This is the input form, which uses account and
  # organizational unit IDs.
  module AdminScopeFilterInput
    module Readers
      define_variant_readers(
        {as_include_only, Variants::IncludeOnly, AWS::NetworkSecurityManager::AdminScopeSelectionInput},
        {as_exclude_only, Variants::ExcludeOnly, AWS::NetworkSecurityManager::AdminScopeSelectionInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # All accounts and organizational units are in scope.
      class IncludeAll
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

      # Only the specified accounts and organizational units are in the
      # administrator's scope.
      class IncludeOnly
        getter value : AWS::NetworkSecurityManager::AdminScopeSelectionInput

        def initialize(@value : AWS::NetworkSecurityManager::AdminScopeSelectionInput)
        end

        include Readers
        override_variant_reader(as_include_only, AWS::NetworkSecurityManager::AdminScopeSelectionInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::AdminScopeSelectionInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The accounts and organizational units to exclude from the
      # administrator's scope. All others are in scope.
      class ExcludeOnly
        getter value : AWS::NetworkSecurityManager::AdminScopeSelectionInput

        def initialize(@value : AWS::NetworkSecurityManager::AdminScopeSelectionInput)
        end

        include Readers
        override_variant_reader(as_exclude_only, AWS::NetworkSecurityManager::AdminScopeSelectionInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::AdminScopeSelectionInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IncludeAll | Variants::IncludeOnly | Variants::ExcludeOnly | Unknown

    define_variant_factories(
      {include_all, IncludeAll, ::Nil},
      {include_only, IncludeOnly, AWS::NetworkSecurityManager::AdminScopeSelectionInput},
      {exclude_only, ExcludeOnly, AWS::NetworkSecurityManager::AdminScopeSelectionInput},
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
                 when "includeAll"  then Variants::IncludeAll.new(pull)
                 when "includeOnly" then Variants::IncludeOnly.new(pull)
                 when "excludeOnly" then Variants::ExcludeOnly.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AdminScopeFilterInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AdminScopeFilterInput",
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
              in Variants::IncludeAll  then "includeAll"
              in Variants::IncludeOnly then "includeOnly"
              in Variants::ExcludeOnly then "excludeOnly"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkSecurityManager::AdminScopeFilterInput::Unknown"))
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
        pull.read_array { arr << ::AWS::NetworkSecurityManager::AdminScopeFilterInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkSecurityManager::AdminScopeFilterInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkSecurityManager::AdminScopeFilterInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkSecurityManager::AdminScopeFilterInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The administrative scope configuration provided on input, using account
  # and organizational unit IDs.
  class AdminScopeInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The filter that determines which accounts and organizational units are
    # in the administrator's scope.
    member scope_filter : AWS::NetworkSecurityManager::AdminScopeFilterInput::Type, "scopeFilter", converter: AWS::NetworkSecurityManager::AdminScopeFilterInput

    # The firewall types that the administrator can create and manage.
    member firewall_type_scope : AWS::NetworkSecurityManager::AdminFirewallTypeScope, "firewallTypeScope"

    define_shape_methods
  end

  # A selection of accounts and organizational units. This is the reference
  # form, which includes display metadata.
  class AdminScopeSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The AWS accounts in the selection.
    member accounts : ::Array(AWS::NetworkSecurityManager::AccountReference), "accounts"

    # The AWS Organizations organizational units (OUs) in the selection.
    member organizational_units : ::Array(AWS::NetworkSecurityManager::OrganizationalUnitReference), "organizationalUnits"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " accounts="
      io << "[REDACTED]"
      io << ", organizational_units="
      @organizational_units.inspect(io)
      io << ">"
    end
  end

  # A selection of accounts and organizational units. This is the input
  # form, which uses account and organizational unit IDs.
  class AdminScopeSelectionInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The AWS accounts in the selection.
    member accounts : ::Array(::String), "accounts"

    # The AWS Organizations organizational units (OUs) in the selection.
    member organizational_units : ::Array(::String), "organizationalUnits"

    define_shape_methods
  end

  # Filter criteria specific to Application Load Balancers.
  class AlbConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scheme of the Application Load Balancer, either `internet-facing`
    # or `internal`.
    member scheme : (AWS::NetworkSecurityManager::Scheme | ::String), "scheme", converter: AWS::NetworkSecurityManager::Converters::Scheme

    # The IP address type of the Application Load Balancer.
    member ip_address_type : (AWS::NetworkSecurityManager::IpAddressType | ::String), "ipAddressType", converter: AWS::NetworkSecurityManager::Converters::IpAddressType

    define_shape_methods
  end

  # An association between a deployment and a policy, as returned in
  # outputs. The corresponding request structure is `PolicyReference`.
  class AssociatedPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the associated policy, including its version qualifier when
    # a specific published version is pinned (for example,
    # `...:policy:abc123:3`).
    member policy_arn : ::String, "policyArn", required: true

    define_shape_methods
  end

  # An association between a template and a rule, as returned in outputs.
  # The corresponding request structure is `RuleReference`.
  class AssociatedRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the associated rule.
    member rule_arn : ::String, "ruleArn", required: true

    define_shape_methods
  end

  # An association between a deployment and a scope, as returned in outputs.
  # The corresponding request structure is `ScopeReference`.
  class AssociatedScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the associated scope.
    member scope_arn : ::String, "scopeArn", required: true

    define_shape_methods
  end

  # An association between a policy and either a template or a rule, as
  # returned in outputs. Exactly one of `templateArn` or `ruleArn` is set. The
  # corresponding request structure is `TemplateOrRuleReference`.
  module AssociatedTemplateOrRule
    module Readers
      define_variant_readers(
        {as_template_arn, Variants::TemplateArn, ::String},
        {as_rule_arn, Variants::RuleArn, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ARN of the associated template.
      class TemplateArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_template_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ARN of the associated rule.
      class RuleArn
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_rule_arn, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TemplateArn | Variants::RuleArn | Unknown

    define_variant_factories(
      {template_arn, TemplateArn, ::String},
      {rule_arn, RuleArn, ::String},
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
                 when "templateArn" then Variants::TemplateArn.new(pull)
                 when "ruleArn"     then Variants::RuleArn.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssociatedTemplateOrRule",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssociatedTemplateOrRule",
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
              in Variants::TemplateArn then "templateArn"
              in Variants::RuleArn     then "ruleArn"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkSecurityManager::AssociatedTemplateOrRule::Unknown"))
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
        pull.read_array { arr << ::AWS::NetworkSecurityManager::AssociatedTemplateOrRule.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkSecurityManager::AssociatedTemplateOrRule.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkSecurityManager::AssociatedTemplateOrRule.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkSecurityManager::AssociatedTemplateOrRule.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes a single configuration value that does not match the intended
  # configuration.
  class ConfigurationIssue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the configuration setting that is in conflict.
    member configuration_name : ::String, "configurationName"

    # The configuration value that AWS Network Security Manager expected.
    member expected_value : ::String, "expectedValue"

    # The configuration value that was found on the resource.
    member actual_value : ::String, "actualValue"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The ID of the resource that is in conflict with the request.
    member resource_id : ::String, "resourceId"

    # The type of the resource that is in conflict with the request.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource. For
  # example, the resource was modified concurrently, or it is in a state
  # that does not allow the requested operation.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::CoverageStatus, CoverageStatus,
    {InEffect, "IN_EFFECT", ""},
    {Superseded, "SUPERSEDED", ""},
  )

  class CreateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the deployment.
    member deployment_name : ::String, "deploymentName", required: true

    # A description of the deployment.
    member deployment_description : ::String, "deploymentDescription"

    # **Required.**
    # The configuration settings for the deployment.
    member deployment_configuration : AWS::NetworkSecurityManager::DeploymentConfiguration, "deploymentConfiguration", required: true

    # **Required.**
    # The policies associated with the deployment.
    member associated_policy_list : ::Array(AWS::NetworkSecurityManager::PolicyReference), "associatedPolicyList", required: true

    # **Required.**
    # The scope associated with the deployment. A deployment has exactly one
    # scope.
    member associated_scope_list : ::Array(AWS::NetworkSecurityManager::ScopeReference), "associatedScopeList", required: true

    # Specifies whether to publish the resource. When `true`, the resource
    # is saved in published (`ACTIVE`) state. When `false`, it is saved as a
    # draft (`DRAFT`). Default: `true`.
    member is_published : ::Bool, "isPublished"

    # The tags to add to the resource when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deployment.
    member deployment_arn : ::String, "deploymentArn", required: true

    # **Required.**
    # The name of the deployment.
    member deployment_name : ::String, "deploymentName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The policies associated with the deployment.
    member associated_policy_list : ::Array(AWS::NetworkSecurityManager::AssociatedPolicy), "associatedPolicyList", required: true

    # **Required.**
    # The scope associated with the deployment. A deployment has exactly one
    # scope.
    member associated_scope_list : ::Array(AWS::NetworkSecurityManager::AssociatedScope), "associatedScopeList", required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # A description of the deployment.
    member deployment_description : ::String, "deploymentDescription"

    # The configuration settings for the deployment.
    member deployment_configuration : AWS::NetworkSecurityManager::DeploymentConfiguration, "deploymentConfiguration"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The coverage information for the deployment. For each firewall type,
    # it shows which policies have that firewall type and which in-scope
    # resource types the firewall type protects.
    member deployment_coverage : ::Array(AWS::NetworkSecurityManager::DeploymentCoverageEntry), "deploymentCoverage"

    # Warnings about potential issues, such as a policy that has no
    # applicable resources in the deployment's scope.
    member warnings : ::Array(AWS::NetworkSecurityManager::DeploymentWarningEntry), "warnings"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateDeploymentSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the deployment. This is the deployment's Amazon
    # Resource Name (ARN).
    member deployment_identifier : ::String, "deploymentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentIdentifier"}

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    # The tags to add to the snapshot when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDeploymentSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deployment.
    member deployment_arn : ::String, "deploymentArn", required: true

    # **Required.**
    # The name of the deployment.
    member deployment_name : ::String, "deploymentName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The policies associated with the deployment.
    member associated_policy_list : ::Array(AWS::NetworkSecurityManager::AssociatedPolicy), "associatedPolicyList", required: true

    # **Required.**
    # The scope associated with the deployment. A deployment has exactly one
    # scope.
    member associated_scope_list : ::Array(AWS::NetworkSecurityManager::AssociatedScope), "associatedScopeList", required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # A description of the deployment.
    member deployment_description : ::String, "deploymentDescription"

    # The configuration settings for the deployment.
    member deployment_configuration : AWS::NetworkSecurityManager::DeploymentConfiguration, "deploymentConfiguration"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the snapshot was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreatePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "policyName", required: true

    # A description of the policy.
    member policy_description : ::String, "policyDescription"

    # **Required.**
    # The priority of the resource. A lower number indicates a higher
    # priority.
    member priority : ::Int32, "priority", required: true

    # The templates and rules to associate with the policy. For AWS WAF
    # policies, specify 1 to 100 templates or rules, of which at most 2 can
    # be templates. For AWS Shield Advanced policies, this list must be
    # empty.
    member associated_template_and_rule_list : ::Array(AWS::NetworkSecurityManager::TemplateOrRuleReference::Type), "associatedTemplateAndRuleList", converter: AWS::NetworkSecurityManager::TemplateOrRuleReference::JSONArrayConverter

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::PolicyFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::PolicyFirewallType, required: true

    # **Required.**
    # The configuration settings that control the policy's behavior,
    # including remediation and firewall-type-specific settings.
    member policy_configuration : AWS::NetworkSecurityManager::PolicyConfiguration, "policyConfiguration", required: true

    # Specifies whether to publish the resource. When `true`, the resource
    # is saved in published (`ACTIVE`) state. When `false`, it is saved as a
    # draft (`DRAFT`). Default: `true`.
    member is_published : ::Bool, "isPublished"

    # The tags to add to the resource when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the policy.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "policyName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The priority of the resource. A lower number indicates a higher
    # priority.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The templates and rules associated with the policy. For AWS WAF
    # policies, this list contains 1 to 100 templates or rules, of which at
    # most 2 can be templates. For AWS Shield Advanced policies, this list
    # is empty.
    member associated_template_and_rule_list : ::Array(AWS::NetworkSecurityManager::AssociatedTemplateOrRule::Type), "associatedTemplateAndRuleList", converter: AWS::NetworkSecurityManager::AssociatedTemplateOrRule::JSONArrayConverter, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::PolicyFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::PolicyFirewallType, required: true

    # A description of the policy.
    member policy_description : ::String, "policyDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The configuration settings that control the policy's behavior,
    # including remediation and firewall-type-specific settings.
    member policy_configuration : AWS::NetworkSecurityManager::PolicyConfiguration, "policyConfiguration"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreatePolicySnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the policy. This is the policy's Amazon Resource
    # Name (ARN).
    member policy_identifier : ::String, "policyIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "policyIdentifier"}

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    # The tags to add to the snapshot when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePolicySnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the policy.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "policyName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The priority of the resource. A lower number indicates a higher
    # priority.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The templates and rules associated with the policy. For AWS WAF
    # policies, this list contains 1 to 100 templates or rules, of which at
    # most 2 can be templates. For AWS Shield Advanced policies, this list
    # is empty.
    member associated_template_and_rule_list : ::Array(AWS::NetworkSecurityManager::AssociatedTemplateOrRule::Type), "associatedTemplateAndRuleList", converter: AWS::NetworkSecurityManager::AssociatedTemplateOrRule::JSONArrayConverter, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::PolicyFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::PolicyFirewallType, required: true

    # A description of the policy.
    member policy_description : ::String, "policyDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The configuration settings that control the policy's behavior,
    # including remediation and firewall-type-specific settings.
    member policy_configuration : AWS::NetworkSecurityManager::PolicyConfiguration, "policyConfiguration"

    # The time when the snapshot was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the rule.
    member rule_name : ::String, "ruleName", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::RuleFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::RuleFirewallType, required: true

    # **Required.**
    # The type of the rule. `CONFIGURATION` rules contain firewall settings,
    # and `INSPECTION` rules contain rule groups.
    member rule_type : (AWS::NetworkSecurityManager::RuleType | ::String), "ruleType", converter: AWS::NetworkSecurityManager::Converters::RuleType, required: true

    # A description of the rule.
    member rule_description : ::String, "ruleDescription"

    # **Required.**
    # The firewall configuration for the rule, as a JSON document. The
    # structure depends on the rule's firewall type and rule type. For an
    # AWS WAF `INSPECTION` rule, provide an AWS WAF rule group. For an AWS
    # WAF `CONFIGURATION` rule, provide a single web ACL setting, such as
    # `DefaultAction` or `VisibilityConfig`; use `wafConfigDataType` to
    # declare which setting the document contains. For the schema of each
    # setting and complete examples, see [Writing rule
    # configurations](https://docs.aws.amazon.com/network-security-manager/latest/devguide/what-is.html)
    # in the *AWS Network Security Manager Developer Guide*.
    member configuration : ::AWS::Document, "configuration", required: true

    # Specifies whether to publish the resource. When `true`, the resource
    # is saved in published (`ACTIVE`) state. When `false`, it is saved as a
    # draft (`DRAFT`). Default: `true`.
    member is_published : ::Bool, "isPublished"

    # The tags to add to the resource when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule.
    member rule_arn : ::String, "ruleArn", required: true

    # **Required.**
    # The name of the rule.
    member rule_name : ::String, "ruleName", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::RuleFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::RuleFirewallType, required: true

    # **Required.**
    # The firewall configuration for the rule, as a JSON document. The
    # structure depends on the rule's firewall type and rule type.
    member configuration : ::AWS::Document, "configuration", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # The type of the rule. `CONFIGURATION` rules contain firewall settings,
    # and `INSPECTION` rules contain rule groups.
    member rule_type : (AWS::NetworkSecurityManager::RuleType | ::String), "ruleType", converter: AWS::NetworkSecurityManager::Converters::RuleType

    # A description of the rule.
    member rule_description : ::String, "ruleDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateRuleSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the rule. This is the rule's Amazon Resource Name
    # (ARN).
    member rule_identifier : ::String, "ruleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleIdentifier"}

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    # The tags to add to the snapshot when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRuleSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule.
    member rule_arn : ::String, "ruleArn", required: true

    # **Required.**
    # The name of the rule.
    member rule_name : ::String, "ruleName", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::RuleFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::RuleFirewallType, required: true

    # **Required.**
    # The firewall configuration for the rule, as a JSON document. The
    # structure depends on the rule's firewall type and rule type.
    member configuration : ::AWS::Document, "configuration", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # The type of the rule. `CONFIGURATION` rules contain firewall settings,
    # and `INSPECTION` rules contain rule groups.
    member rule_type : (AWS::NetworkSecurityManager::RuleType | ::String), "ruleType", converter: AWS::NetworkSecurityManager::Converters::RuleType

    # A description of the rule.
    member rule_description : ::String, "ruleDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the snapshot was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the scope.
    member scope_name : ::String, "scopeName", required: true

    # A description of the scope.
    member scope_description : ::String, "scopeDescription"

    # **Required.**
    # The configuration that defines which accounts and resources are in
    # scope.
    member scope_configuration : AWS::NetworkSecurityManager::ScopeConfiguration, "scopeConfiguration", required: true

    # The specialized type of the scope. Omit this value to create a
    # standard scope that you can associate with a deployment. Set it to
    # create a scope that is built for one specific purpose: a specialized
    # scope can be used only for the purpose that its type defines, is
    # validated against that use, and can't be associated with a deployment.
    # This value is set when the scope is created and can't be changed.
    member specialized_scope_type : (AWS::NetworkSecurityManager::SpecializedScopeType | ::String), "specializedScopeType", converter: AWS::NetworkSecurityManager::Converters::SpecializedScopeType

    # Specifies whether to publish the resource. When `true`, the resource
    # is saved in published (`ACTIVE`) state. When `false`, it is saved as a
    # draft (`DRAFT`). Default: `true`.
    member is_published : ::Bool, "isPublished"

    # The tags to add to the resource when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the scope.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scope.
    member scope_arn : ::String, "scopeArn", required: true

    # **Required.**
    # The name of the scope.
    member scope_name : ::String, "scopeName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # A description of the scope.
    member scope_description : ::String, "scopeDescription"

    # The configuration that defines which accounts and resources are in
    # scope.
    member scope_configuration : AWS::NetworkSecurityManager::ScopeConfiguration, "scopeConfiguration"

    # The specialized type of the scope, if the scope is built for one
    # specific purpose. A scope with no `specializedScopeType` is a standard
    # scope that you can associate with a deployment. A specialized scope
    # can be used only for the purpose that its type defines and can't be
    # associated with a deployment. This value is set when the scope is
    # created and can't be changed.
    member specialized_scope_type : (AWS::NetworkSecurityManager::SpecializedScopeType | ::String), "specializedScopeType", converter: AWS::NetworkSecurityManager::Converters::SpecializedScopeType

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateScopeSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the scope. This is the scope's Amazon Resource Name
    # (ARN).
    member scope_identifier : ::String, "scopeIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeIdentifier"}

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    # The tags to add to the snapshot when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateScopeSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the scope.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scope.
    member scope_arn : ::String, "scopeArn", required: true

    # **Required.**
    # The name of the scope.
    member scope_name : ::String, "scopeName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # A description of the scope.
    member scope_description : ::String, "scopeDescription"

    # The configuration that defines which accounts and resources are in
    # scope.
    member scope_configuration : AWS::NetworkSecurityManager::ScopeConfiguration, "scopeConfiguration"

    # The specialized type of the scope, if the scope is built for one
    # specific purpose. A scope with no `specializedScopeType` is a standard
    # scope that you can associate with a deployment. A specialized scope
    # can be used only for the purpose that its type defines and can't be
    # associated with a deployment. This value is set when the scope is
    # created and can't be changed.
    member specialized_scope_type : (AWS::NetworkSecurityManager::SpecializedScopeType | ::String), "specializedScopeType", converter: AWS::NetworkSecurityManager::Converters::SpecializedScopeType

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the snapshot was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the template.
    member template_name : ::String, "templateName", required: true

    # A description of the template.
    member template_description : ::String, "templateDescription"

    # **Required.**
    # The rules associated with the template.
    member associated_rule_list : ::Array(AWS::NetworkSecurityManager::RuleReference), "associatedRuleList", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::TemplateFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::TemplateFirewallType, required: true

    # Specifies whether to publish the resource. When `true`, the resource
    # is saved in published (`ACTIVE`) state. When `false`, it is saved as a
    # draft (`DRAFT`). Default: `true`.
    member is_published : ::Bool, "isPublished"

    # The tags to add to the resource when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the template.
    member template_id : ::String, "templateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the template.
    member template_arn : ::String, "templateArn", required: true

    # **Required.**
    # The name of the template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # **Required.**
    # The rules associated with the template.
    member associated_rule_list : ::Array(AWS::NetworkSecurityManager::AssociatedRule), "associatedRuleList", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::TemplateFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::TemplateFirewallType, required: true

    # A description of the template.
    member template_description : ::String, "templateDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateTemplateSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the template. This is the template's Amazon Resource
    # Name (ARN).
    member template_identifier : ::String, "templateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "templateIdentifier"}

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    # The tags to add to the snapshot when it is created.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateTemplateSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the template.
    member template_id : ::String, "templateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the template.
    member template_arn : ::String, "templateArn", required: true

    # **Required.**
    # The name of the template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # **Required.**
    # The rules associated with the template.
    member associated_rule_list : ::Array(AWS::NetworkSecurityManager::AssociatedRule), "associatedRuleList", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::TemplateFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::TemplateFirewallType, required: true

    # A description of the template.
    member template_description : ::String, "templateDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the snapshot was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::DefaultSubnetConnectivity, DefaultSubnetConnectivity,
    {Flexible, "flexible", ""},
    {Bidirectional, "bidirectional", ""},
    {OutboundOnly, "outbound-only", ""},
  )

  class DeleteAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS account ID of the administrator account to remove.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :label, wire: "accountId"}

    define_shape_methods
  end

  class DeleteDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the deployment. This is the deployment's Amazon
    # Resource Name (ARN).
    member deployment_identifier : ::String, "deploymentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentIdentifier"}

    define_shape_methods
  end

  class DeletePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the policy. This is the policy's Amazon Resource
    # Name (ARN).
    member policy_identifier : ::String, "policyIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "policyIdentifier"}

    define_shape_methods
  end

  class DeleteRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the rule. This is the rule's Amazon Resource Name
    # (ARN).
    member rule_identifier : ::String, "ruleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleIdentifier"}

    define_shape_methods
  end

  class DeleteScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the scope. This is the scope's Amazon Resource Name
    # (ARN).
    member scope_identifier : ::String, "scopeIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeIdentifier"}

    define_shape_methods
  end

  class DeleteTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the template. This is the template's Amazon Resource
    # Name (ARN).
    member template_identifier : ::String, "templateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "templateIdentifier"}

    define_shape_methods
  end

  # Configuration settings that control a deployment's behavior.
  class DeploymentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether aggregate synchronization status details for the
    # resources covered by this deployment are visible across accounts.
    # Default: `false`.
    member enable_cross_account_visibility : ::Bool, "enableCrossAccountVisibility", default: false, required: true

    define_shape_methods
  end

  # Coverage information for one firewall type within a deployment. It lists
  # the deployment's policies that have this firewall type. It also lists
  # the resource types in the deployment's scope that the firewall type
  # protects.
  class DeploymentCoverageEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The firewall type that the policies in this entry share.
    member firewall_type : (AWS::NetworkSecurityManager::PolicyFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::PolicyFirewallType, required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the deployment's policies that
    # have this firewall type.
    member policy_arns : ::Array(::String), "policyArns", required: true

    # **Required.**
    # The resource types in the deployment's scope that this firewall type
    # protects. This list is empty if the scope does not select any resource
    # types that the firewall type protects.
    member in_scope_resource_types : ::Array((AWS::NetworkSecurityManager::ScopeResourceType | ::String)), "inScopeResourceTypes", converter: ::JSON::ArrayConverter(AWS::NetworkSecurityManager::Converters::ScopeResourceType), required: true

    define_shape_methods
  end

  # Summary information about a deployment.
  class DeploymentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deployment.
    member deployment_arn : ::String, "deploymentArn", required: true

    # The name of the deployment.
    member deployment_name : ::String, "deploymentName"

    # The current status of the resource: `DRAFT` (unpublished, editable),
    # `ACTIVE` (published, in use), or `DISABLED` (deactivated; changes
    # cannot be published until the resource is re-enabled).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus

    # The version of the resource.
    member version : ::String, "version"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated. For a snapshot, this is
    # the time when the snapshot was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A warning about a potential issue with a deployment.
  class DeploymentWarningEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A code that identifies the type of warning.
    member code : ::String, "code", required: true

    # **Required.**
    # The ARN of the policy that the warning relates to.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # A human-readable description of the warning.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::EntityStatus, EntityStatus,
    {Draft, "DRAFT", ""},
    {Active, "ACTIVE", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::EntityStatusFilter, EntityStatusFilter,
    {Active, "ACTIVE", ""},
    {Draft, "DRAFT", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::ExistingCustomerWebACLResolution, ExistingCustomerWebACLResolution,
    {Retrofit, "RETROFIT", ""},
    {OverrideAssociation, "OVERRIDE_ASSOCIATION", ""},
    {NoRemediation, "NO_REMEDIATION", ""},
  )

  # Describes why a firewall is out of sync. Exactly one of `missingFirewall`,
  # `invalidFirewall`, or `invalidResource` contains a value.
  module FirewallSyncReason
    module Readers
      define_variant_readers(
        {as_missing_firewall, Variants::MissingFirewall, ::String},
        {as_invalid_firewall, Variants::InvalidFirewall, AWS::NetworkSecurityManager::InvalidFirewallReasons},
        {as_invalid_resource, Variants::InvalidResource, ::Hash((AWS::NetworkSecurityManager::ScopeResourceType | ::String), ::Array(AWS::NetworkSecurityManager::InvalidResourceIssue))},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Indicates that an expected firewall is missing. The value describes
      # the missing firewall.
      class MissingFirewall
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_missing_firewall, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Details about a firewall whose configuration does not match the
      # intended configuration.
      class InvalidFirewall
        getter value : AWS::NetworkSecurityManager::InvalidFirewallReasons

        def initialize(@value : AWS::NetworkSecurityManager::InvalidFirewallReasons)
        end

        include Readers
        override_variant_reader(as_invalid_firewall, AWS::NetworkSecurityManager::InvalidFirewallReasons)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::InvalidFirewallReasons.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A map of related resources whose configuration does not match the
      # intended configuration, grouped by resource type. Each entry lists the
      # resources of that type that are out of sync. For example, subnets
      # whose connectivity type differs from the connectivity type that the
      # policy specifies.
      class InvalidResource
        getter value : ::Hash((AWS::NetworkSecurityManager::ScopeResourceType | ::String), ::Array(AWS::NetworkSecurityManager::InvalidResourceIssue))

        def initialize(@value : ::Hash((AWS::NetworkSecurityManager::ScopeResourceType | ::String), ::Array(AWS::NetworkSecurityManager::InvalidResourceIssue)))
        end

        include Readers
        override_variant_reader(as_invalid_resource, ::Hash((AWS::NetworkSecurityManager::ScopeResourceType | ::String), ::Array(AWS::NetworkSecurityManager::InvalidResourceIssue)))

        def self.new(pull : ::JSON::PullParser)
          h = {} of (AWS::NetworkSecurityManager::ScopeResourceType | ::String) => ::Array(AWS::NetworkSecurityManager::InvalidResourceIssue)
          pull.read_object do |__key|
            h[__key] = ::Array(AWS::NetworkSecurityManager::InvalidResourceIssue).new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EnumKeyedHashConverter(::AWS::NetworkSecurityManager::ScopeResourceType, AWS::JSON::IdentityConverter(::Array(AWS::NetworkSecurityManager::InvalidResourceIssue))).to_json(value, json)
        end
      end
    end

    alias Type = Variants::MissingFirewall | Variants::InvalidFirewall | Variants::InvalidResource | Unknown

    define_variant_factories(
      {missing_firewall, MissingFirewall, ::String},
      {invalid_firewall, InvalidFirewall, AWS::NetworkSecurityManager::InvalidFirewallReasons},
      {invalid_resource, InvalidResource, ::Hash((AWS::NetworkSecurityManager::ScopeResourceType | ::String), ::Array(AWS::NetworkSecurityManager::InvalidResourceIssue))},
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
                 when "missingFirewall" then Variants::MissingFirewall.new(pull)
                 when "invalidFirewall" then Variants::InvalidFirewall.new(pull)
                 when "invalidResource" then Variants::InvalidResource.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FirewallSyncReason",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FirewallSyncReason",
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
              in Variants::MissingFirewall then "missingFirewall"
              in Variants::InvalidFirewall then "invalidFirewall"
              in Variants::InvalidResource then "invalidResource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkSecurityManager::FirewallSyncReason::Unknown"))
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
        pull.read_array { arr << ::AWS::NetworkSecurityManager::FirewallSyncReason.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkSecurityManager::FirewallSyncReason.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkSecurityManager::FirewallSyncReason.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkSecurityManager::FirewallSyncReason.to_json(__v, json) } }
        end
      end
    end
  end

  class GenerateRuleConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A natural-language description of the configuration that you want to
    # generate.
    member prompt : ::String, "prompt", required: true

    # **Required.**
    # The firewall type of the rule.
    member rule_firewall_type : (AWS::NetworkSecurityManager::RuleFirewallType | ::String), "ruleFirewallType", converter: AWS::NetworkSecurityManager::Converters::RuleFirewallType, required: true

    # **Required.**
    # The type of the rule. `CONFIGURATION` rules contain firewall settings,
    # and `INSPECTION` rules contain rule groups.
    member rule_type : (AWS::NetworkSecurityManager::RuleType | ::String), "ruleType", converter: AWS::NetworkSecurityManager::Converters::RuleType, required: true

    # For AWS WAF configuration rules, the specific AWS WAF configuration
    # variant to generate. This is optional; if you omit it, the service
    # selects the variant.
    member waf_config_data_type : (AWS::NetworkSecurityManager::WAFConfigDataType | ::String), "wafConfigDataType", converter: AWS::NetworkSecurityManager::Converters::WAFConfigDataType

    # An existing configuration to edit, as a JSON string. When you provide
    # this value, the operation edits the configuration. When you omit it,
    # the operation generates a new configuration.
    member current_configuration : ::String, "currentConfiguration"

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prompt="
      io << "[REDACTED]"
      io << ", rule_firewall_type="
      @rule_firewall_type.inspect(io)
      io << ", rule_type="
      @rule_type.inspect(io)
      io << ", waf_config_data_type="
      @waf_config_data_type.inspect(io)
      io << ", current_configuration="
      @current_configuration.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class GenerateRuleConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The generated configuration, as a JSON string. You can use this value
    # in the `configuration` field of a rule.
    member configuration : ::String, "configuration", required: true

    # Reserved for a future human-readable description of the generated
    # configuration. This field is currently not populated.
    member description : ::String, "description"

    define_shape_methods
  end

  class GetAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS account ID of the administrator account to retrieve.
    member account_id : ::String, "accountId", ignore_serialize: true, required: true, http: {location: :label, wire: "accountId"}

    define_shape_methods
  end

  class GetAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the administrator account.
    member admin_account_details : AWS::NetworkSecurityManager::AdminAccountDetails, "adminAccountDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " admin_account_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the deployment. This is the deployment's Amazon
    # Resource Name (ARN).
    member deployment_identifier : ::String, "deploymentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentIdentifier"}

    define_shape_methods
  end

  class GetDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deployment.
    member deployment_arn : ::String, "deploymentArn", required: true

    # **Required.**
    # The name of the deployment.
    member deployment_name : ::String, "deploymentName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable),
    # `ACTIVE` (published, in use), or `DISABLED` (deactivated; changes
    # cannot be published until the resource is re-enabled).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The policies associated with the deployment.
    member associated_policy_list : ::Array(AWS::NetworkSecurityManager::AssociatedPolicy), "associatedPolicyList", required: true

    # **Required.**
    # The scope associated with the deployment. A deployment has exactly one
    # scope.
    member associated_scope_list : ::Array(AWS::NetworkSecurityManager::AssociatedScope), "associatedScopeList", required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # A description of the deployment.
    member deployment_description : ::String, "deploymentDescription"

    # The configuration settings for the deployment.
    member deployment_configuration : AWS::NetworkSecurityManager::DeploymentConfiguration, "deploymentConfiguration"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The coverage information for the deployment. For each firewall type,
    # it shows which policies have that firewall type and which in-scope
    # resource types the firewall type protects.
    member deployment_coverage : ::Array(AWS::NetworkSecurityManager::DeploymentCoverageEntry), "deploymentCoverage"

    # Warnings about potential issues, such as a policy that has no
    # applicable resources in the deployment's scope.
    member warnings : ::Array(AWS::NetworkSecurityManager::DeploymentWarningEntry), "warnings"

    define_shape_methods
  end

  class GetPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the policy. This is the policy's Amazon Resource
    # Name (ARN).
    member policy_identifier : ::String, "policyIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "policyIdentifier"}

    define_shape_methods
  end

  class GetPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the policy.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "policyName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The priority of the resource. A lower number indicates a higher
    # priority.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The templates and rules associated with the policy. For AWS WAF
    # policies, this list contains 1 to 100 templates or rules, of which at
    # most 2 can be templates. For AWS Shield Advanced policies, this list
    # is empty.
    member associated_template_and_rule_list : ::Array(AWS::NetworkSecurityManager::AssociatedTemplateOrRule::Type), "associatedTemplateAndRuleList", converter: AWS::NetworkSecurityManager::AssociatedTemplateOrRule::JSONArrayConverter, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::PolicyFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::PolicyFirewallType, required: true

    # A description of the policy.
    member policy_description : ::String, "policyDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The configuration settings that control the policy's behavior,
    # including remediation and firewall-type-specific settings.
    member policy_configuration : AWS::NetworkSecurityManager::PolicyConfiguration, "policyConfiguration"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the rule. This is the rule's Amazon Resource Name
    # (ARN).
    member rule_identifier : ::String, "ruleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleIdentifier"}

    define_shape_methods
  end

  class GetRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule.
    member rule_arn : ::String, "ruleArn", required: true

    # **Required.**
    # The name of the rule.
    member rule_name : ::String, "ruleName", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::RuleFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::RuleFirewallType, required: true

    # **Required.**
    # The firewall configuration for the rule, as a JSON document. The
    # structure depends on the rule's firewall type and rule type.
    member configuration : ::AWS::Document, "configuration", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # The type of the rule. `CONFIGURATION` rules contain firewall settings,
    # and `INSPECTION` rules contain rule groups.
    member rule_type : (AWS::NetworkSecurityManager::RuleType | ::String), "ruleType", converter: AWS::NetworkSecurityManager::Converters::RuleType

    # A description of the rule.
    member rule_description : ::String, "ruleDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the scope. This is the scope's Amazon Resource Name
    # (ARN).
    member scope_identifier : ::String, "scopeIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeIdentifier"}

    define_shape_methods
  end

  class GetScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the scope.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scope.
    member scope_arn : ::String, "scopeArn", required: true

    # **Required.**
    # The name of the scope.
    member scope_name : ::String, "scopeName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable),
    # `ACTIVE` (published, in use), or `DISABLED` (deactivated; changes
    # cannot be published until the resource is re-enabled).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # A description of the scope.
    member scope_description : ::String, "scopeDescription"

    # The configuration that defines which accounts and resources are in
    # scope.
    member scope_configuration : AWS::NetworkSecurityManager::ScopeConfiguration, "scopeConfiguration"

    # The specialized type of the scope, if the scope is built for one
    # specific purpose. A scope with no `specializedScopeType` is a standard
    # scope that you can associate with a deployment. A specialized scope
    # can be used only for the purpose that its type defines and can't be
    # associated with a deployment. This value is set when the scope is
    # created and can't be changed.
    member specialized_scope_type : (AWS::NetworkSecurityManager::SpecializedScopeType | ::String), "specializedScopeType", converter: AWS::NetworkSecurityManager::Converters::SpecializedScopeType

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the template. This is the template's Amazon Resource
    # Name (ARN).
    member template_identifier : ::String, "templateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "templateIdentifier"}

    define_shape_methods
  end

  class GetTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the template.
    member template_id : ::String, "templateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the template.
    member template_arn : ::String, "templateArn", required: true

    # **Required.**
    # The name of the template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # **Required.**
    # The rules associated with the template.
    member associated_rule_list : ::Array(AWS::NetworkSecurityManager::AssociatedRule), "associatedRuleList", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::TemplateFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::TemplateFirewallType, required: true

    # A description of the template.
    member template_description : ::String, "templateDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Policy configuration settings for Network Firewall automated internet
  # firewall policies.
  class IgwFirewallConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default internet connectivity treatment that AWS Network Security
    # Manager applies to subnets in scope, unless a subnet connectivity
    # override applies. Required for Network Firewall automated internet
    # firewall policies. Valid values:
    #
    # - `flexible` – Sets the connectivity for each network interface in
    #   the subnet based on whether it is associated with a public IP
    #   address. A network interface with a public IP address gets
    #   bidirectional internet connectivity. A network interface without a
    #   public IP address gets outbound-only connectivity. All traffic is
    #   inspected against your firewall rules.
    # - `bidirectional` – Provides bidirectional internet connectivity to
    #   every network interface that has a public IP association. Any
    #   network interface without a public IP cannot communicate with the
    #   internet unless a NAT device is explicitly inserted in the path. All
    #   inbound and outbound traffic is inspected against your firewall
    #   rules.
    # - `outbound-only` – Provides egress-only connectivity for all
    #   network interfaces in the subnet. All outbound traffic and inbound
    #   responses are inspected against your firewall rules. Unsolicited
    #   inbound connections are dropped. For IPv4 traffic, the Network
    #   Firewall automated internet firewall performs NAT.
    member default_subnet_connectivity : (AWS::NetworkSecurityManager::DefaultSubnetConnectivity | ::String), "defaultSubnetConnectivity", converter: AWS::NetworkSecurityManager::Converters::DefaultSubnetConnectivity

    # An ordered list of overrides that apply a different connectivity
    # treatment to the subnets that a scope selects. When a subnet matches
    # more than one override, the first matching override in the list
    # applies. You can specify at most one override for each connectivity
    # type.
    member subnet_connectivity_overrides : ::Array(AWS::NetworkSecurityManager::SubnetConnectivityOverride), "subnetConnectivityOverrides"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing failed because of an internal error in the
  # service. This is a retryable error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Details about the ways in which a firewall's configuration differs from
  # the intended configuration.
  class InvalidFirewallReasons
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Single-value configuration settings whose values do not match the
    # expected values.
    member incorrect_single_value_configurations : ::Array(AWS::NetworkSecurityManager::ConfigurationIssue), "incorrectSingleValueConfigurations"

    # Appendable configuration values that are expected but missing.
    member missing_appendable_configuration_values : ::Array(AWS::NetworkSecurityManager::ConfigurationIssue), "missingAppendableConfigurationValues"

    # Appendable configuration values that are present but not expected.
    member unexpected_appendable_configuration_values : ::Array(AWS::NetworkSecurityManager::ConfigurationIssue), "unexpectedAppendableConfigurationValues"

    # Appendable configuration values that are present but in the wrong
    # order.
    member incorrect_appendable_configuration_order : ::Array(AWS::NetworkSecurityManager::ConfigurationIssue), "incorrectAppendableConfigurationOrder"

    # Mergeable configuration values that are expected but missing.
    member missing_mergeable_configuration_values : ::Array(AWS::NetworkSecurityManager::ConfigurationIssue), "missingMergeableConfigurationValues"

    # Mergeable configuration values that are present but not expected.
    member unexpected_mergeable_configuration_values : ::Array(AWS::NetworkSecurityManager::ConfigurationIssue), "unexpectedMergeableConfigurationValues"

    define_shape_methods
  end

  # Describes a single related resource whose configuration does not match
  # the intended configuration.
  class InvalidResourceIssue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the resource, such as a subnet ARN.
    member resource_id : ::String, "resourceId"

    # The attribute value that the policy configuration requires, such as
    # the connectivity type for a subnet.
    member expected_value : ::String, "expectedValue"

    # The current attribute value on the resource.
    member actual_value : ::String, "actualValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::IpAddressType, IpAddressType,
    {Ipv4, "ipv4", ""},
    {Dualstack, "dualstack", ""},
    {DualstackWithoutPublicIpv4, "dualstack-without-public-ipv4", ""},
  )

  class ListAdminAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAdminAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of administrator accounts.
    member admin_accounts : ::Array(AWS::NetworkSecurityManager::AdminAccountSummary), "adminAccounts", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " admin_accounts="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAggregateResourceSynchronizationStatusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the results by synchronization status, such as `IN_SYNC` or
    # `OUT_OF_SYNC`.
    member synchronization_status : (AWS::NetworkSecurityManager::SynchronizationStatus | ::String), "synchronizationStatus", converter: AWS::NetworkSecurityManager::Converters::SynchronizationStatus, ignore_serialize: true, http: {location: :query, wire: "synchronizationStatus"}

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAggregateResourceSynchronizationStatusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of resource synchronization statuses.
    member resource_synchronization_statuses : ::Array(AWS::NetworkSecurityManager::ResourceSynchronizationStatusSummary), "resourceSynchronizationStatuses", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeploymentSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the deployment. This is the deployment's Amazon
    # Resource Name (ARN).
    member deployment_identifier : ::String, "deploymentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentIdentifier"}

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDeploymentSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The snapshots of the deployment.
    member snapshots : ::Array(AWS::NetworkSecurityManager::DeploymentSummary), "snapshots", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters the results by status: `ACTIVE`, `DRAFT`, or `DISABLED`.
    member status : (AWS::NetworkSecurityManager::EntityStatusFilter | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatusFilter, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of deployments.
    member deployments : ::Array(AWS::NetworkSecurityManager::DeploymentSummary), "deployments", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEntityCoveragesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Network Security Manager entity
    # to list covered resources for. The ARN must not include a `:DRAFT`
    # qualifier.
    member entity_arn : ::String, "entityArn", ignore_serialize: true, required: true, http: {location: :query, wire: "entityArn"}

    # Filters the results to the protected resources owned by the specified
    # AWS account.
    member resource_owner_account_id : ::String, "resourceOwnerAccountId", ignore_serialize: true, http: {location: :query, wire: "resourceOwnerAccountId"}

    # The maximum number of results to return in a single call. Valid range:
    # 1–100. The default value is 100. To retrieve the remaining results,
    # use the returned `nextToken` value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListEntityCoveragesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of resource coverages for the Network Security Manager
    # entity.
    member resource_coverages : ::Array(AWS::NetworkSecurityManager::ResourceCoverageSummary), "resourceCoverages", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters the results by status, either `ACTIVE` or `DRAFT`.
    member status : (AWS::NetworkSecurityManager::EntityStatusFilter | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatusFilter, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of policies.
    member policies : ::Array(AWS::NetworkSecurityManager::PolicySummary), "policies", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPolicySnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the policy. This is the policy's Amazon Resource
    # Name (ARN).
    member policy_identifier : ::String, "policyIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "policyIdentifier"}

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPolicySnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The snapshots of the policy.
    member snapshots : ::Array(AWS::NetworkSecurityManager::PolicySummary), "snapshots", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProtectedResourceCoveragesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the protected resource to list
    # coverage for. You must own the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # Filters the results by the type of the entity that covers the
    # resource. The only supported value is `Policy`.
    member entity_type : (AWS::NetworkSecurityManager::ServiceResourceType | ::String), "entityType", converter: AWS::NetworkSecurityManager::Converters::ServiceResourceType, ignore_serialize: true, http: {location: :query, wire: "entityType"}

    # The maximum number of results to return in a single call. Valid range:
    # 1–100. The default value is 100. To retrieve the remaining results,
    # use the returned `nextToken` value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListProtectedResourceCoveragesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of resource coverages for the protected resource.
    member resource_coverages : ::Array(AWS::NetworkSecurityManager::ResourceCoverageSummary), "resourceCoverages", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourceAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the resource to list associations for. This is the
    # resource's Amazon Resource Name (ARN).
    member resource_identifier : ::String, "resourceIdentifier", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceIdentifier"}

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListResourceAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of resource associations.
    member resource_associations : ::Array(AWS::NetworkSecurityManager::ResourceAssociation), "resourceAssociations", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourceSynchronizationStatusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the deployment to list synchronization statuses for.
    # This is the deployment's Amazon Resource Name (ARN).
    member deployment_identifier : ::String, "deploymentIdentifier", ignore_serialize: true, required: true, http: {location: :query, wire: "deploymentIdentifier"}

    # Filters the results by synchronization status, such as `IN_SYNC` or
    # `OUT_OF_SYNC`.
    member synchronization_status : (AWS::NetworkSecurityManager::SynchronizationStatus | ::String), "synchronizationStatus", converter: AWS::NetworkSecurityManager::Converters::SynchronizationStatus, ignore_serialize: true, http: {location: :query, wire: "synchronizationStatus"}

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListResourceSynchronizationStatusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of resource synchronization statuses.
    member resource_synchronization_statuses : ::Array(AWS::NetworkSecurityManager::ResourceSynchronizationStatusSummary), "resourceSynchronizationStatuses", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRuleSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the rule. This is the rule's Amazon Resource Name
    # (ARN).
    member rule_identifier : ::String, "ruleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleIdentifier"}

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRuleSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The snapshots of the rule.
    member snapshots : ::Array(AWS::NetworkSecurityManager::RuleSummary), "snapshots", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters the results by status, either `ACTIVE` or `DRAFT`.
    member status : (AWS::NetworkSecurityManager::EntityStatusFilter | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatusFilter, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of rules.
    member rules : ::Array(AWS::NetworkSecurityManager::RuleSummary), "rules", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListScopeSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the scope. This is the scope's Amazon Resource Name
    # (ARN).
    member scope_identifier : ::String, "scopeIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeIdentifier"}

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListScopeSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The snapshots of the scope.
    member snapshots : ::Array(AWS::NetworkSecurityManager::ScopeSummary), "snapshots", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListScopesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters the results by status: `ACTIVE`, `DRAFT`, or `DISABLED`.
    member status : (AWS::NetworkSecurityManager::EntityStatusFilter | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatusFilter, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListScopesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of scopes.
    member scopes : ::Array(AWS::NetworkSecurityManager::ScopeSummary), "scopes", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to list tags for. The ARN must not include a
    # `:DRAFT` qualifier.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the resource. Each tag is a key-value pair.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTemplateSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the template. This is the template's Amazon Resource
    # Name (ARN).
    member template_identifier : ::String, "templateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "templateIdentifier"}

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTemplateSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The snapshots of the template.
    member snapshots : ::Array(AWS::NetworkSecurityManager::TemplateSummary), "snapshots", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call. Valid range:
    # 1-100. To retrieve the remaining results, use the returned `nextToken`
    # value in a subsequent call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters the results by status, either `ACTIVE` or `DRAFT`.
    member status : (AWS::NetworkSecurityManager::EntityStatusFilter | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatusFilter, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Specifies which templates to list. The default is `CUSTOMER`. Valid
    # values:
    #
    # - `CUSTOMER` – Lists the templates in your account.
    # - `AWS` – Lists the AWS managed templates.
    member template_owner : (AWS::NetworkSecurityManager::TemplateOwner | ::String), "templateOwner", converter: AWS::NetworkSecurityManager::Converters::TemplateOwner, ignore_serialize: true, http: {location: :query, wire: "templateOwner"}

    define_shape_methods
  end

  class ListTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of templates.
    member templates : ::Array(AWS::NetworkSecurityManager::TemplateSummary), "templates", required: true

    # The token for the next page of results. To retrieve the next page,
    # call the operation again and provide this value. When there are no
    # more results, this value is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Indicates that details are not visible because of cross-account
  # restrictions.
  class NotVisibleMarker
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason the details are not visible.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  # A reference to an AWS Organizations organizational unit (OU), with
  # optional display metadata.
  class OrganizationalUnitReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the AWS Organizations organizational unit (OU).
    member ou_id : ::String, "ouId", required: true

    # The display name of the organizational unit.
    member name : ::String, "name"

    define_shape_methods
  end

  # The out-of-sync reasons for a resource, or a marker indicating that the
  # details are not visible. Exactly one member is set.
  module OutOfSyncReasonsView
    module Readers
      define_variant_readers(
        {as_reasons, Variants::Reasons, ::Hash((AWS::NetworkSecurityManager::PolicyFirewallType | ::String), AWS::NetworkSecurityManager::FirewallSyncReason::Type)},
        {as_not_visible, Variants::NotVisible, AWS::NetworkSecurityManager::NotVisibleMarker},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The out-of-sync reasons, keyed by firewall type.
      class Reasons
        getter value : ::Hash((AWS::NetworkSecurityManager::PolicyFirewallType | ::String), AWS::NetworkSecurityManager::FirewallSyncReason::Type)

        def initialize(@value : ::Hash((AWS::NetworkSecurityManager::PolicyFirewallType | ::String), AWS::NetworkSecurityManager::FirewallSyncReason::Type))
        end

        include Readers
        override_variant_reader(as_reasons, ::Hash((AWS::NetworkSecurityManager::PolicyFirewallType | ::String), AWS::NetworkSecurityManager::FirewallSyncReason::Type))

        def self.new(pull : ::JSON::PullParser)
          h = {} of (AWS::NetworkSecurityManager::PolicyFirewallType | ::String) => AWS::NetworkSecurityManager::FirewallSyncReason::Type
          pull.read_object do |__key|
            h[__key] = AWS::NetworkSecurityManager::FirewallSyncReason.from_json(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EnumKeyedHashConverter(::AWS::NetworkSecurityManager::PolicyFirewallType, AWS::NetworkSecurityManager::FirewallSyncReason).to_json(value, json)
        end
      end

      # Indicates that the details are not visible because of cross-account
      # restrictions.
      class NotVisible
        getter value : AWS::NetworkSecurityManager::NotVisibleMarker

        def initialize(@value : AWS::NetworkSecurityManager::NotVisibleMarker)
        end

        include Readers
        override_variant_reader(as_not_visible, AWS::NetworkSecurityManager::NotVisibleMarker)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::NotVisibleMarker.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Reasons | Variants::NotVisible | Unknown

    define_variant_factories(
      {reasons, Reasons, ::Hash((AWS::NetworkSecurityManager::PolicyFirewallType | ::String), AWS::NetworkSecurityManager::FirewallSyncReason::Type)},
      {not_visible, NotVisible, AWS::NetworkSecurityManager::NotVisibleMarker},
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
                 when "reasons"    then Variants::Reasons.new(pull)
                 when "notVisible" then Variants::NotVisible.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OutOfSyncReasonsView",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OutOfSyncReasonsView",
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
              in Variants::Reasons    then "reasons"
              in Variants::NotVisible then "notVisible"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkSecurityManager::OutOfSyncReasonsView::Unknown"))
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
        pull.read_array { arr << ::AWS::NetworkSecurityManager::OutOfSyncReasonsView.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkSecurityManager::OutOfSyncReasonsView.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkSecurityManager::OutOfSyncReasonsView.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkSecurityManager::OutOfSyncReasonsView.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration settings that control a policy's behavior.
  class PolicyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether AWS Network Security Manager automatically
    # remediates noncompliant resources. Default: `false`.
    member remediation_enabled : ::Bool, "remediationEnabled", default: false, required: true

    # **Required.**
    # Specifies whether AWS Network Security Manager automatically removes
    # the resources it created when they are no longer needed. This member
    # is required, and the only supported value is `true`.
    member resources_clean_up : ::Bool, "resourcesCleanUp", default: false, required: true

    # AWS WAF-specific policy settings. This is populated only for AWS WAF
    # policies.
    member waf_config : AWS::NetworkSecurityManager::WafConfig, "wafConfig"

    # Policy settings for Network Firewall automated internet firewall
    # policies. Specify these settings only for this policy type.
    member igw_firewall_config : AWS::NetworkSecurityManager::IgwFirewallConfig, "igwFirewallConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::PolicyFirewallType, PolicyFirewallType,
    {Waf, "WAF", ""},
    {ShieldAdvanced, "SHIELD_ADVANCED", ""},
    {IgwFirewall, "IGW_FIREWALL", ""},
  )

  # A reference to a policy in a create or update request.
  class PolicyReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the policy. This is the policy's Amazon Resource
    # Name (ARN), optionally version-qualified to pin a specific published
    # version.
    member policy_identifier : ::String, "policyIdentifier", required: true

    define_shape_methods
  end

  # Summary information about a policy.
  class PolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the policy.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "policyArn", required: true

    # The name of the policy.
    member policy_name : ::String, "policyName"

    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus

    # The version of the resource.
    member version : ::String, "version"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::PolicyFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::PolicyFirewallType

    # The priority of the resource. A lower number indicates a higher
    # priority.
    member priority : ::Int32, "priority"

    # The time when the resource was last updated. For a snapshot, this is
    # the time when the snapshot was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class PutAdminAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS account ID to set as the AWS Network Security Manager
    # administrator account.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The priority to assign to the administrator account.
    member priority : ::Int32, "priority", required: true

    # The scope of accounts, organizational units, and firewall types that
    # the administrator can manage.
    member admin_scope : AWS::NetworkSecurityManager::AdminScopeInput, "adminScope"

    define_shape_methods
  end

  class PutAdminAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the administrator account that was set.
    member admin_account_details : AWS::NetworkSecurityManager::AdminAccountDetails, "adminAccountDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " admin_account_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details about a remediation issue for a firewall type.
  class RemediationIssueDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of remediation issue.
    member issue_type : ::String, "issueType"

    # A human-readable description of the remediation issue.
    member message : ::String, "message"

    # A recommended action for resolving the remediation issue.
    member corrective_action : ::String, "correctiveAction"

    define_shape_methods
  end

  # Remediation issue details for a resource, or a marker indicating that the
  # details are not visible. Exactly one member is set.
  module RemediationIssuesView
    module Readers
      define_variant_readers(
        {as_issues, Variants::Issues, ::Hash((AWS::NetworkSecurityManager::PolicyFirewallType | ::String), AWS::NetworkSecurityManager::RemediationIssueDetails)},
        {as_not_visible, Variants::NotVisible, AWS::NetworkSecurityManager::NotVisibleMarker},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The remediation issues, keyed by firewall type.
      class Issues
        getter value : ::Hash((AWS::NetworkSecurityManager::PolicyFirewallType | ::String), AWS::NetworkSecurityManager::RemediationIssueDetails)

        def initialize(@value : ::Hash((AWS::NetworkSecurityManager::PolicyFirewallType | ::String), AWS::NetworkSecurityManager::RemediationIssueDetails))
        end

        include Readers
        override_variant_reader(as_issues, ::Hash((AWS::NetworkSecurityManager::PolicyFirewallType | ::String), AWS::NetworkSecurityManager::RemediationIssueDetails))

        def self.new(pull : ::JSON::PullParser)
          h = {} of (AWS::NetworkSecurityManager::PolicyFirewallType | ::String) => AWS::NetworkSecurityManager::RemediationIssueDetails
          pull.read_object do |__key|
            h[__key] = AWS::NetworkSecurityManager::RemediationIssueDetails.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::EnumKeyedHashConverter(::AWS::NetworkSecurityManager::PolicyFirewallType, AWS::JSON::IdentityConverter(AWS::NetworkSecurityManager::RemediationIssueDetails)).to_json(value, json)
        end
      end

      # Indicates that the details are not visible because of cross-account
      # restrictions.
      class NotVisible
        getter value : AWS::NetworkSecurityManager::NotVisibleMarker

        def initialize(@value : AWS::NetworkSecurityManager::NotVisibleMarker)
        end

        include Readers
        override_variant_reader(as_not_visible, AWS::NetworkSecurityManager::NotVisibleMarker)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::NotVisibleMarker.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Issues | Variants::NotVisible | Unknown

    define_variant_factories(
      {issues, Issues, ::Hash((AWS::NetworkSecurityManager::PolicyFirewallType | ::String), AWS::NetworkSecurityManager::RemediationIssueDetails)},
      {not_visible, NotVisible, AWS::NetworkSecurityManager::NotVisibleMarker},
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
                 when "issues"     then Variants::Issues.new(pull)
                 when "notVisible" then Variants::NotVisible.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RemediationIssuesView",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RemediationIssuesView",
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
              in Variants::Issues     then "issues"
              in Variants::NotVisible then "notVisible"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkSecurityManager::RemediationIssuesView::Unknown"))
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
        pull.read_array { arr << ::AWS::NetworkSecurityManager::RemediationIssuesView.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkSecurityManager::RemediationIssuesView.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkSecurityManager::RemediationIssuesView.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkSecurityManager::RemediationIssuesView.to_json(__v, json) } }
        end
      end
    end
  end

  # Describes an association between a resource and another entity.
  class ResourceAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the associated resource.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The type of the associated resource, such as `Policy`, `Template`, or
    # `Deployment`.
    member resource_type : (AWS::NetworkSecurityManager::ServiceResourceType | ::String), "resourceType", converter: AWS::NetworkSecurityManager::Converters::ServiceResourceType, required: true

    define_shape_methods
  end

  # Describes how an AWS Network Security Manager entity covers a protected
  # resource.
  class ResourceCoverageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the protected resource.
    member resource_arn : ::String, "resourceArn"

    # The type of the entity that covers the resource, such as `Policy`.
    member entity_type : (AWS::NetworkSecurityManager::ServiceResourceType | ::String), "entityType", converter: AWS::NetworkSecurityManager::Converters::ServiceResourceType

    # The Amazon Resource Name (ARN) of the entity that covers the resource.
    member entity_arn : ::String, "entityArn"

    # The AWS account ID that owns the protected resource. This can differ
    # from the account that owns the entity.
    member resource_owner_account_id : ::String, "resourceOwnerAccountId"

    # The type of the protected resource, in AWS CloudFormation format.
    member resource_type : (AWS::NetworkSecurityManager::ScopeResourceType | ::String), "resourceType", converter: AWS::NetworkSecurityManager::Converters::ScopeResourceType

    # The firewall type of the policy that covers the resource. This is
    # present when `entityType` is `Policy`.
    member firewall_type : (AWS::NetworkSecurityManager::PolicyFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::PolicyFirewallType

    # Specifies whether the entity contributes to the effective
    # configuration of the resource for its firewall type. For firewall
    # types that combine policies, such as AWS WAF and AWS Shield Advanced,
    # every policy that covers the resource is `IN_EFFECT`. For firewall
    # types that apply a single policy, only the highest-priority policy is
    # `IN_EFFECT` and the others are `SUPERSEDED`.
    member coverage_status : (AWS::NetworkSecurityManager::CoverageStatus | ::String), "coverageStatus", converter: AWS::NetworkSecurityManager::Converters::CoverageStatus

    # The Amazon Resource Names (ARNs) of the deployments through which the
    # entity covers the resource.
    member deployment_arns : ::Array(::String), "deploymentArns"

    # The time when AWS Network Security Manager last evaluated the
    # coverage.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A leaf condition that matches resources by tag or by
  # resource-type-specific configuration.
  module ResourceCriteria
    module Readers
      define_variant_readers(
        {as_tags, Variants::Tags, ::Hash(::String, ::String)},
        {as_alb_config, Variants::AlbConfig, AWS::NetworkSecurityManager::AlbConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Tag key-value pairs used to match resources.
      class Tags
        getter value : ::Hash(::String, ::String)

        def initialize(@value : ::Hash(::String, ::String))
        end

        include Readers
        override_variant_reader(as_tags, ::Hash(::String, ::String))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => ::String
          pull.read_object do |__key|
            h[__key] = ::String.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Filter criteria specific to Application Load Balancers.
      class AlbConfig
        getter value : AWS::NetworkSecurityManager::AlbConfiguration

        def initialize(@value : AWS::NetworkSecurityManager::AlbConfiguration)
        end

        include Readers
        override_variant_reader(as_alb_config, AWS::NetworkSecurityManager::AlbConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::AlbConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Tags | Variants::AlbConfig | Unknown

    define_variant_factories(
      {tags, Tags, ::Hash(::String, ::String)},
      {alb_config, AlbConfig, AWS::NetworkSecurityManager::AlbConfiguration},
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
                 when "tags"      then Variants::Tags.new(pull)
                 when "albConfig" then Variants::AlbConfig.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceCriteria",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceCriteria",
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
              in Variants::Tags      then "tags"
              in Variants::AlbConfig then "albConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkSecurityManager::ResourceCriteria::Unknown"))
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
        pull.read_array { arr << ::AWS::NetworkSecurityManager::ResourceCriteria.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkSecurityManager::ResourceCriteria.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkSecurityManager::ResourceCriteria.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkSecurityManager::ResourceCriteria.to_json(__v, json) } }
        end
      end
    end
  end

  # A logical expression that selects resources. Exactly one of `criteria`,
  # `and`, `or`, or `not` is set.
  module ResourceLogicalExpression
    module Readers
      define_variant_readers(
        {as_criteria, Variants::Criteria, AWS::NetworkSecurityManager::ResourceCriteria::Type},
        {as_and, Variants::And, ::Array(AWS::NetworkSecurityManager::ResourceLogicalExpression::Type)},
        {as_or, Variants::Or, ::Array(AWS::NetworkSecurityManager::ResourceLogicalExpression::Type)},
        {as_not, Variants::Not, AWS::NetworkSecurityManager::ResourceLogicalExpression::Type},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A leaf condition that matches resources by tag or by
      # resource-type-specific configuration.
      class Criteria
        getter value : AWS::NetworkSecurityManager::ResourceCriteria::Type

        def initialize(@value : AWS::NetworkSecurityManager::ResourceCriteria::Type)
        end

        include Readers
        override_variant_reader(as_criteria, AWS::NetworkSecurityManager::ResourceCriteria::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::ResourceCriteria.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::NetworkSecurityManager::ResourceCriteria.to_json(value, json)
        end
      end

      # A list of subexpressions that must all match.
      class And
        getter value : ::Array(AWS::NetworkSecurityManager::ResourceLogicalExpression::Type)

        def initialize(@value : ::Array(AWS::NetworkSecurityManager::ResourceLogicalExpression::Type))
        end

        include Readers
        override_variant_reader(as_and, ::Array(AWS::NetworkSecurityManager::ResourceLogicalExpression::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::NetworkSecurityManager::ResourceLogicalExpression::Type
          pull.read_array { arr << AWS::NetworkSecurityManager::ResourceLogicalExpression.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::NetworkSecurityManager::ResourceLogicalExpression::JSONArrayConverter.to_json(value, json)
        end
      end

      # A list of subexpressions of which at least one must match.
      class Or
        getter value : ::Array(AWS::NetworkSecurityManager::ResourceLogicalExpression::Type)

        def initialize(@value : ::Array(AWS::NetworkSecurityManager::ResourceLogicalExpression::Type))
        end

        include Readers
        override_variant_reader(as_or, ::Array(AWS::NetworkSecurityManager::ResourceLogicalExpression::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::NetworkSecurityManager::ResourceLogicalExpression::Type
          pull.read_array { arr << AWS::NetworkSecurityManager::ResourceLogicalExpression.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::NetworkSecurityManager::ResourceLogicalExpression::JSONArrayConverter.to_json(value, json)
        end
      end

      # A subexpression that must not match.
      class Not
        getter value : AWS::NetworkSecurityManager::ResourceLogicalExpression::Type

        def initialize(@value : AWS::NetworkSecurityManager::ResourceLogicalExpression::Type)
        end

        include Readers
        override_variant_reader(as_not, AWS::NetworkSecurityManager::ResourceLogicalExpression::Type)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::NetworkSecurityManager::ResourceLogicalExpression.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::NetworkSecurityManager::ResourceLogicalExpression.to_json(value, json)
        end
      end
    end

    alias Type = Variants::Criteria | Variants::And | Variants::Or | Variants::Not | Unknown

    define_variant_factories(
      {criteria, Criteria, AWS::NetworkSecurityManager::ResourceCriteria::Type},
      {and, And, ::Array(AWS::NetworkSecurityManager::ResourceLogicalExpression::Type)},
      {or, Or, ::Array(AWS::NetworkSecurityManager::ResourceLogicalExpression::Type)},
      {not, Not, AWS::NetworkSecurityManager::ResourceLogicalExpression::Type},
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
                 when "criteria" then Variants::Criteria.new(pull)
                 when "and"      then Variants::And.new(pull)
                 when "or"       then Variants::Or.new(pull)
                 when "not"      then Variants::Not.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceLogicalExpression",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceLogicalExpression",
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
              in Variants::Criteria then "criteria"
              in Variants::And      then "and"
              in Variants::Or       then "or"
              in Variants::Not      then "not"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkSecurityManager::ResourceLogicalExpression::Unknown"))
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
        pull.read_array { arr << ::AWS::NetworkSecurityManager::ResourceLogicalExpression.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkSecurityManager::ResourceLogicalExpression.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkSecurityManager::ResourceLogicalExpression.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkSecurityManager::ResourceLogicalExpression.to_json(__v, json) } }
        end
      end
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The ID of the resource that could not be found.
    member resource_id : ::String, "resourceId"

    # The type of the resource that could not be found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The specified resource was not found. Verify that the resource
  # identifier is correct and that the resource exists, then try your
  # request again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Defines which resources of a given type are in scope. Exactly one of
  # `includeAll`, `include`, or `exclude` is set.
  class ResourceScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Includes all resources of the resource type.
    member include_all : ::Bool, "includeAll"

    # Includes the resources that match the specified criteria or explicit
    # ARNs.
    member include_ : AWS::NetworkSecurityManager::ResourceSet, "include"

    # Excludes the resources that match the specified criteria or explicit
    # ARNs.
    member exclude : AWS::NetworkSecurityManager::ResourceSet, "exclude"

    define_shape_methods
  end

  # A set of resources defined by explicit ARNs, a logical expression, or
  # both.
  class ResourceSet
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An explicit list of resource ARNs.
    member explicit_arns : ::Array(::String), "explicitArns"

    # A logical expression that selects resources by combining criteria with
    # AND, OR, and NOT operators.
    member expression : AWS::NetworkSecurityManager::ResourceLogicalExpression::Type, "expression", converter: AWS::NetworkSecurityManager::ResourceLogicalExpression

    define_shape_methods
  end

  # The synchronization status of a resource covered by a deployment.
  class ResourceSynchronizationStatusSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The synchronization status of the resource, such as `IN_SYNC` or
    # `OUT_OF_SYNC`.
    member synchronization_status : (AWS::NetworkSecurityManager::SynchronizationStatus | ::String), "synchronizationStatus", converter: AWS::NetworkSecurityManager::Converters::SynchronizationStatus, required: true

    # **Required.**
    # The AWS account ID that owns the resource.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The ARN of the resource whose synchronization status is reported.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The ARN of the deployment that the synchronization status is
    # associated with. This is absent for aggregate (cross-deployment)
    # statuses.
    member deployment_arn : ::String, "deploymentArn"

    # The type of the resource, in AWS CloudFormation format.
    member resource_type : (AWS::NetworkSecurityManager::ResourceType | ::String), "resourceType", converter: AWS::NetworkSecurityManager::Converters::ResourceType

    # The reasons the resource is out of sync, keyed by firewall type. This
    # is null when the resource is in sync.
    member out_of_sync_reasons : AWS::NetworkSecurityManager::OutOfSyncReasonsView::Type, "outOfSyncReasons", converter: AWS::NetworkSecurityManager::OutOfSyncReasonsView

    # Details about remediation issues, keyed by firewall type. This is null
    # when there are no remediation issues.
    member remediation_issues : AWS::NetworkSecurityManager::RemediationIssuesView::Type, "remediationIssues", converter: AWS::NetworkSecurityManager::RemediationIssuesView

    # The time when the synchronization status was last evaluated.
    member evaluated_at : ::Time, "evaluatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::ResourceType, ResourceType,
    {Apigw, "AWS::ApiGateway::Stage", ""},
    {Cfd, "AWS::CloudFront::Distribution", ""},
    {Eip, "AWS::EC2::EIP", ""},
    {Alb, "AWS::ElasticLoadBalancingV2::LoadBalancer::application", ""},
    {Clb, "AWS::ElasticLoadBalancing::LoadBalancer", ""},
    {WafV2Webacl, "AWS::WAFv2::WebACL", ""},
    {ShieldProtection, "AWS::Shield::Protection", ""},
    {ShieldregionalProtection, "AWS::ShieldRegional::Protection", ""},
    {Vpc, "AWS::EC2::VPC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::RuleFirewallType, RuleFirewallType,
    {Waf, "WAF", ""},
    {IgwFirewall, "IGW_FIREWALL", ""},
  )

  # A reference to a rule in a create or update request.
  class RuleReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the rule. This is the rule's Amazon Resource Name
    # (ARN).
    member rule_identifier : ::String, "ruleIdentifier", required: true

    define_shape_methods
  end

  # Summary information about a rule.
  class RuleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule.
    member rule_arn : ::String, "ruleArn", required: true

    # **Required.**
    # The name of the rule.
    member rule_name : ::String, "ruleName", required: true

    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::RuleFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::RuleFirewallType

    # The type of the rule. `CONFIGURATION` rules contain firewall settings,
    # and `INSPECTION` rules contain rule groups.
    member rule_type : (AWS::NetworkSecurityManager::RuleType | ::String), "ruleType", converter: AWS::NetworkSecurityManager::Converters::RuleType

    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus

    # The version of the resource.
    member version : ::String, "version"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated. For a snapshot, this is
    # the time when the snapshot was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::RuleType, RuleType,
    {Configuration, "CONFIGURATION", ""},
    {Inspection, "INSPECTION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::Scheme, Scheme,
    {InternetFacing, "internet-facing", ""},
    {Internal, "internal", ""},
  )

  # Defines which accounts and resources are in scope.
  class ScopeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource-level scoping configuration, keyed by resource type, that
    # defines which resources within the selected accounts are in scope.
    member resource_scopes : ::Hash((AWS::NetworkSecurityManager::ScopeResourceType | ::String), AWS::NetworkSecurityManager::ResourceScope), "resourceScopes", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::NetworkSecurityManager::ScopeResourceType, AWS::JSON::IdentityConverter(AWS::NetworkSecurityManager::ResourceScope)), required: true

    # The account filter that determines which accounts are in scope. When
    # set, exactly one of `includeAll`, `include`, or `exclude` is set.
    #
    # Organization administrators must include an account filter in every
    # scope configuration. Single-account administrators must omit it: a
    # scope without an account filter applies only to the administrator's
    # own account. The presence of an account filter is fixed when the scope
    # is created: an update can't add an account filter to a scope that was
    # created without one, or remove the account filter from a scope that
    # was created with one.
    member account_filter : AWS::NetworkSecurityManager::AccountFilter::Type, "accountFilter", converter: AWS::NetworkSecurityManager::AccountFilter

    define_shape_methods
  end

  # A reference to a scope in a create or update request.
  class ScopeReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the scope. This is the scope's Amazon Resource Name
    # (ARN).
    member scope_identifier : ::String, "scopeIdentifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::ScopeResourceType, ScopeResourceType,
    {Apigw, "AWS::ApiGateway::Stage", ""},
    {Cfd, "AWS::CloudFront::Distribution", ""},
    {Eip, "AWS::EC2::EIP", ""},
    {Alb, "AWS::ElasticLoadBalancingV2::LoadBalancer::application", ""},
    {Clb, "AWS::ElasticLoadBalancing::LoadBalancer", ""},
    {Vpc, "AWS::EC2::VPC", ""},
    {Subnet, "AWS::EC2::Subnet", ""},
  )

  # Summary information about a scope.
  class ScopeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the scope.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scope.
    member scope_arn : ::String, "scopeArn", required: true

    # The name of the scope.
    member scope_name : ::String, "scopeName"

    # The specialized type of the scope, if the scope is built for one
    # specific purpose. A scope with no `specializedScopeType` is a standard
    # scope that you can associate with a deployment. A specialized scope
    # can be used only for the purpose that its type defines and can't be
    # associated with a deployment. This value is set when the scope is
    # created and can't be changed.
    member specialized_scope_type : (AWS::NetworkSecurityManager::SpecializedScopeType | ::String), "specializedScopeType", converter: AWS::NetworkSecurityManager::Converters::SpecializedScopeType

    # The current status of the resource: `DRAFT` (unpublished, editable),
    # `ACTIVE` (published, in use), or `DISABLED` (deactivated; changes
    # cannot be published until the resource is re-enabled).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus

    # The version of the resource.
    member version : ::String, "version"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated. For a snapshot, this is
    # the time when the snapshot was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The code that identifies the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    # The code for the AWS service that owns the quota that was exceeded.
    member service_code : ::String, "serviceCode"

    # The ID of the resource associated with the quota that was exceeded.
    member resource_id : ::String, "resourceId"

    # The type of the resource associated with the quota that was exceeded.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request would exceed a service quota.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::ServiceResourceType, ServiceResourceType,
    {Rule, "Rule", ""},
    {Template, "Template", ""},
    {Policy, "Policy", ""},
    {Deployment, "Deployment", ""},
    {Scope, "Scope", ""},
  )

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The service is temporarily unavailable. This is a retryable error.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::SpecializedScopeType, SpecializedScopeType,
    {IgwFirewallSubnetConnectivityOverride, "IGW_FIREWALL_SUBNET_CONNECTIVITY_OVERRIDE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::SubnetConnectivity, SubnetConnectivity,
    {Flexible, "flexible", ""},
    {Bidirectional, "bidirectional", ""},
    {OutboundOnly, "outbound-only", ""},
    {Exclude, "exclude", ""},
  )

  # An override that applies a connectivity treatment to the subnets that a
  # scope selects, instead of the policy's `defaultSubnetConnectivity`.
  class SubnetConnectivityOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The connectivity treatment to apply to the selected subnets. You
    # select both the override value as well as the subnets they apply to.
    # The Network Firewall automated internet firewall applies the override
    # value to the specified subnets, and applies the default connectivity
    # to the rest of the subnets. Valid values:
    #
    # - `flexible` – Sets the connectivity for each network interface in
    #   the subnet based on whether it is associated with a public IP
    #   address. A network interface with a public IP address gets
    #   bidirectional internet connectivity. A network interface without a
    #   public IP address gets outbound-only connectivity. All traffic is
    #   inspected against your firewall rules.
    # - `bidirectional` – Provides bidirectional internet connectivity to
    #   every network interface that has a public IP association. Any
    #   network interface without a public IP cannot communicate with the
    #   internet unless a NAT device is explicitly inserted in the path. All
    #   inbound and outbound traffic is inspected against your firewall
    #   rules.
    # - `outbound-only` – Provides egress-only connectivity for all
    #   network interfaces in the subnet. All outbound traffic and inbound
    #   responses are inspected against your firewall rules. Unsolicited
    #   inbound connections are dropped. For IPv4 traffic, the Network
    #   Firewall automated internet firewall performs NAT.
    # - `exclude` – The Network Firewall automated internet firewall
    #   doesn't inspect traffic for the selected subnets. The subnets bypass
    #   the firewall entirely, and their traffic passes directly through the
    #   internet gateway. You can specify this value only in an override,
    #   not as the `defaultSubnetConnectivity`.
    member connectivity_type : (AWS::NetworkSecurityManager::SubnetConnectivity | ::String), "connectivityType", converter: AWS::NetworkSecurityManager::Converters::SubnetConnectivity, required: true

    # **Required.**
    # A list that contains the Amazon Resource Name (ARN) of the scope that
    # selects the subnets to override. The list must contain exactly one
    # scope ARN. The deployment determines which accounts are in scope, and
    # the referenced scope selects subnets within those accounts.
    member scopes : ::Array(::String), "scopes", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::SynchronizationStatus, SynchronizationStatus,
    {InSync, "IN_SYNC", ""},
    {OutOfSync, "OUT_OF_SYNC", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
  )

  struct TagPolicyViolationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request violates a tag policy that is in effect for the account or
  # organization.
  class TagPolicyViolationException < ServiceError
    json_error TagPolicyViolationExceptionPayload, message: message, message_key: "message"
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to tag. The ARN must not include a `:DRAFT`
    # qualifier.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to add to the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::TemplateFirewallType, TemplateFirewallType,
    {Waf, "WAF", ""},
    {IgwFirewall, "IGW_FIREWALL", ""},
  )

  # A reference to either a template or a rule in a create or update request.
  # Set exactly one of `templateIdentifier` or `ruleIdentifier`.
  module TemplateOrRuleReference
    module Readers
      define_variant_readers(
        {as_template_identifier, Variants::TemplateIdentifier, ::String},
        {as_rule_identifier, Variants::RuleIdentifier, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The identifier of the template. This is the template's Amazon Resource
      # Name (ARN).
      class TemplateIdentifier
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_template_identifier, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The identifier of the rule. This is the rule's Amazon Resource Name
      # (ARN).
      class RuleIdentifier
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_rule_identifier, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TemplateIdentifier | Variants::RuleIdentifier | Unknown

    define_variant_factories(
      {template_identifier, TemplateIdentifier, ::String},
      {rule_identifier, RuleIdentifier, ::String},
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
                 when "templateIdentifier" then Variants::TemplateIdentifier.new(pull)
                 when "ruleIdentifier"     then Variants::RuleIdentifier.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TemplateOrRuleReference",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TemplateOrRuleReference",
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
              in Variants::TemplateIdentifier then "templateIdentifier"
              in Variants::RuleIdentifier     then "ruleIdentifier"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("NetworkSecurityManager::TemplateOrRuleReference::Unknown"))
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
        pull.read_array { arr << ::AWS::NetworkSecurityManager::TemplateOrRuleReference.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::NetworkSecurityManager::TemplateOrRuleReference.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::NetworkSecurityManager::TemplateOrRuleReference.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::NetworkSecurityManager::TemplateOrRuleReference.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::TemplateOwner, TemplateOwner,
    {Customer, "CUSTOMER", ""},
    {Aws, "AWS", ""},
  )

  # Summary information about a template.
  class TemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the template.
    member template_id : ::String, "templateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the template.
    member template_arn : ::String, "templateArn", required: true

    # **Required.**
    # The name of the template.
    member template_name : ::String, "templateName", required: true

    # The owner of the template. Valid values:
    #
    # - `CUSTOMER` – The template is in your account.
    # - `AWS` – The template is an AWS managed template.
    member template_owner : (AWS::NetworkSecurityManager::TemplateOwner | ::String), "templateOwner", converter: AWS::NetworkSecurityManager::Converters::TemplateOwner

    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus

    # The version of the resource.
    member version : ::String, "version"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::TemplateFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::TemplateFirewallType

    # The time when the resource was last updated. For a snapshot, this is
    # the time when the snapshot was created.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request was denied because of request throttling. Reduce your
  # request rate and try again.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to remove tags from. The ARN must not include
    # a `:DRAFT` qualifier.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the deployment. This is the deployment's Amazon
    # Resource Name (ARN).
    member deployment_identifier : ::String, "deploymentIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "deploymentIdentifier"}

    # **Required.**
    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken", required: true

    # A description of the deployment.
    member deployment_description : ::String, "deploymentDescription"

    # The configuration settings for the deployment.
    member deployment_configuration : AWS::NetworkSecurityManager::DeploymentConfiguration, "deploymentConfiguration"

    # The policies associated with the deployment.
    member associated_policy_list : ::Array(AWS::NetworkSecurityManager::PolicyReference), "associatedPolicyList"

    # The scope associated with the deployment. A deployment has exactly one
    # scope.
    member associated_scope_list : ::Array(AWS::NetworkSecurityManager::ScopeReference), "associatedScopeList"

    # **Required.**
    # Specifies whether to publish the resource. When `true`, the resource
    # is saved in published (`ACTIVE`) state. When `false`, it is saved as a
    # draft (`DRAFT`).
    member is_published : ::Bool, "isPublished", required: true

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the deployment.
    member deployment_id : ::String, "deploymentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deployment.
    member deployment_arn : ::String, "deploymentArn", required: true

    # **Required.**
    # The name of the deployment.
    member deployment_name : ::String, "deploymentName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The policies associated with the deployment.
    member associated_policy_list : ::Array(AWS::NetworkSecurityManager::AssociatedPolicy), "associatedPolicyList", required: true

    # **Required.**
    # The scope associated with the deployment. A deployment has exactly one
    # scope.
    member associated_scope_list : ::Array(AWS::NetworkSecurityManager::AssociatedScope), "associatedScopeList", required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # A description of the deployment.
    member deployment_description : ::String, "deploymentDescription"

    # The configuration settings for the deployment.
    member deployment_configuration : AWS::NetworkSecurityManager::DeploymentConfiguration, "deploymentConfiguration"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The coverage information for the deployment. For each firewall type,
    # it shows which policies have that firewall type and which in-scope
    # resource types the firewall type protects.
    member deployment_coverage : ::Array(AWS::NetworkSecurityManager::DeploymentCoverageEntry), "deploymentCoverage"

    # Warnings about potential issues, such as a policy that has no
    # applicable resources in the deployment's scope.
    member warnings : ::Array(AWS::NetworkSecurityManager::DeploymentWarningEntry), "warnings"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdatePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the policy. This is the policy's Amazon Resource
    # Name (ARN).
    member policy_identifier : ::String, "policyIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "policyIdentifier"}

    # **Required.**
    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken", required: true

    # A description of the policy.
    member policy_description : ::String, "policyDescription"

    # The priority of the resource. A lower number indicates a higher
    # priority.
    member priority : ::Int32, "priority"

    # The templates and rules to associate with the policy. For AWS WAF
    # policies, specify 1 to 100 templates or rules, of which at most 2 can
    # be templates. For AWS Shield Advanced policies, this list must be
    # empty.
    member associated_template_and_rule_list : ::Array(AWS::NetworkSecurityManager::TemplateOrRuleReference::Type), "associatedTemplateAndRuleList", converter: AWS::NetworkSecurityManager::TemplateOrRuleReference::JSONArrayConverter

    # The configuration settings that control the policy's behavior,
    # including remediation and firewall-type-specific settings.
    member policy_configuration : AWS::NetworkSecurityManager::PolicyConfiguration, "policyConfiguration"

    # **Required.**
    # Specifies whether to publish the resource. When `true`, the resource
    # is saved in published (`ACTIVE`) state. When `false`, it is saved as a
    # draft (`DRAFT`).
    member is_published : ::Bool, "isPublished", required: true

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdatePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the policy.
    member policy_id : ::String, "policyId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the policy.
    member policy_arn : ::String, "policyArn", required: true

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "policyName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The priority of the resource. A lower number indicates a higher
    # priority.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The templates and rules associated with the policy. For AWS WAF
    # policies, this list contains 1 to 100 templates or rules, of which at
    # most 2 can be templates. For AWS Shield Advanced policies, this list
    # is empty.
    member associated_template_and_rule_list : ::Array(AWS::NetworkSecurityManager::AssociatedTemplateOrRule::Type), "associatedTemplateAndRuleList", converter: AWS::NetworkSecurityManager::AssociatedTemplateOrRule::JSONArrayConverter, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::PolicyFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::PolicyFirewallType, required: true

    # A description of the policy.
    member policy_description : ::String, "policyDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The configuration settings that control the policy's behavior,
    # including remediation and firewall-type-specific settings.
    member policy_configuration : AWS::NetworkSecurityManager::PolicyConfiguration, "policyConfiguration"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdateRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the rule. This is the rule's Amazon Resource Name
    # (ARN).
    member rule_identifier : ::String, "ruleIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleIdentifier"}

    # **Required.**
    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken", required: true

    # The type of the rule. `CONFIGURATION` rules contain firewall settings,
    # and `INSPECTION` rules contain rule groups.
    member rule_type : (AWS::NetworkSecurityManager::RuleType | ::String), "ruleType", converter: AWS::NetworkSecurityManager::Converters::RuleType

    # A description of the rule.
    member rule_description : ::String, "ruleDescription"

    # The firewall configuration for the rule, as a JSON document. The
    # structure depends on the rule's firewall type and rule type. For an
    # AWS WAF `INSPECTION` rule, provide an AWS WAF rule group. For an AWS
    # WAF `CONFIGURATION` rule, provide a single web ACL setting, such as
    # `DefaultAction` or `VisibilityConfig`; use `wafConfigDataType` to
    # declare which setting the document contains. For the schema of each
    # setting and complete examples, see [Writing rule
    # configurations](https://docs.aws.amazon.com/network-security-manager/latest/devguide/what-is.html)
    # in the *AWS Network Security Manager Developer Guide*.
    member configuration : ::AWS::Document, "configuration"

    # **Required.**
    # Specifies whether to publish the resource. When `true`, the resource
    # is saved in published (`ACTIVE`) state. When `false`, it is saved as a
    # draft (`DRAFT`).
    member is_published : ::Bool, "isPublished", required: true

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the rule.
    member rule_id : ::String, "ruleId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the rule.
    member rule_arn : ::String, "ruleArn", required: true

    # **Required.**
    # The name of the rule.
    member rule_name : ::String, "ruleName", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::RuleFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::RuleFirewallType, required: true

    # **Required.**
    # The firewall configuration for the rule, as a JSON document. The
    # structure depends on the rule's firewall type and rule type.
    member configuration : ::AWS::Document, "configuration", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # The type of the rule. `CONFIGURATION` rules contain firewall settings,
    # and `INSPECTION` rules contain rule groups.
    member rule_type : (AWS::NetworkSecurityManager::RuleType | ::String), "ruleType", converter: AWS::NetworkSecurityManager::Converters::RuleType

    # A description of the rule.
    member rule_description : ::String, "ruleDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdateScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the scope. This is the scope's Amazon Resource Name
    # (ARN).
    member scope_identifier : ::String, "scopeIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "scopeIdentifier"}

    # **Required.**
    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken", required: true

    # A description of the scope.
    member scope_description : ::String, "scopeDescription"

    # The configuration that defines which accounts and resources are in
    # scope. If you don't include this member, the scope keeps its existing
    # configuration.
    #
    # A new configuration can change which accounts and resources are
    # selected, but it can't add or remove the account filter itself: a
    # scope created for multi-account use stays multi-account, and a scope
    # created for single-account use stays single-account.
    member scope_configuration : AWS::NetworkSecurityManager::ScopeConfiguration, "scopeConfiguration"

    # **Required.**
    # Specifies whether to publish the resource. When `true`, the resource
    # is saved in published (`ACTIVE`) state. When `false`, it is saved as a
    # draft (`DRAFT`).
    member is_published : ::Bool, "isPublished", required: true

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the scope.
    member scope_id : ::String, "scopeId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the scope.
    member scope_arn : ::String, "scopeArn", required: true

    # **Required.**
    # The name of the scope.
    member scope_name : ::String, "scopeName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # A description of the scope.
    member scope_description : ::String, "scopeDescription"

    # The configuration that defines which accounts and resources are in
    # scope.
    member scope_configuration : AWS::NetworkSecurityManager::ScopeConfiguration, "scopeConfiguration"

    # The specialized type of the scope, if the scope is built for one
    # specific purpose. A scope with no `specializedScopeType` is a standard
    # scope that you can associate with a deployment. A specialized scope
    # can be used only for the purpose that its type defines and can't be
    # associated with a deployment. This value is set when the scope is
    # created and can't be changed.
    member specialized_scope_type : (AWS::NetworkSecurityManager::SpecializedScopeType | ::String), "specializedScopeType", converter: AWS::NetworkSecurityManager::Converters::SpecializedScopeType

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdateTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the template. This is the template's Amazon Resource
    # Name (ARN).
    member template_identifier : ::String, "templateIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "templateIdentifier"}

    # **Required.**
    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken", required: true

    # A description of the template.
    member template_description : ::String, "templateDescription"

    # The rules associated with the template.
    member associated_rule_list : ::Array(AWS::NetworkSecurityManager::RuleReference), "associatedRuleList"

    # **Required.**
    # Specifies whether to publish the resource. When `true`, the resource
    # is saved in published (`ACTIVE`) state. When `false`, it is saved as a
    # draft (`DRAFT`).
    member is_published : ::Bool, "isPublished", required: true

    # A unique, case-sensitive token that you provide to ensure that the
    # operation completes no more than one time. If you retry a request with
    # the same client token and the same parameters, the service returns the
    # result of the original successful request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated id of the template.
    member template_id : ::String, "templateId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the template.
    member template_arn : ::String, "templateArn", required: true

    # **Required.**
    # The name of the template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The current status of the resource: `DRAFT` (unpublished, editable) or
    # `ACTIVE` (published, in use).
    member status : (AWS::NetworkSecurityManager::EntityStatus | ::String), "status", converter: AWS::NetworkSecurityManager::Converters::EntityStatus, required: true

    # **Required.**
    # The version of the resource.
    member version : ::String, "version", required: true

    # **Required.**
    # The rules associated with the template.
    member associated_rule_list : ::Array(AWS::NetworkSecurityManager::AssociatedRule), "associatedRuleList", required: true

    # **Required.**
    # The firewall type associated with the resource.
    member firewall_type : (AWS::NetworkSecurityManager::TemplateFirewallType | ::String), "firewallType", converter: AWS::NetworkSecurityManager::Converters::TemplateFirewallType, required: true

    # A description of the template.
    member template_description : ::String, "templateDescription"

    # A token used for optimistic concurrency control. Each read and write
    # returns an `updateToken`. Provide the most recent value on your next
    # update to detect and prevent conflicting concurrent modifications.
    member update_token : ::String, "updateToken"

    # Specifies whether the resource is a snapshot of a published version.
    member is_snapshot : ::Bool, "isSnapshot"

    # Specifies whether a published version of the resource exists.
    member has_published_version : ::Bool, "hasPublishedVersion"

    # The time when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The reason that the request failed validation.
    member reason : (AWS::NetworkSecurityManager::ValidationExceptionReason | ::String), "reason", converter: AWS::NetworkSecurityManager::Converters::ValidationExceptionReason

    # The list of request fields that failed validation, if any.
    member field_list : ::Array(AWS::NetworkSecurityManager::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request failed validation. For details, see the `reason` and
  # `fieldList` members of the response.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes a single request field that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # A message describing the validation error for the field.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::ValidationExceptionReason, ValidationExceptionReason,
    {AccountNotOnboarded, "ACCOUNT_NOT_ONBOARDED", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::WAFConfigDataType, WAFConfigDataType,
    {DefaultAction, "DefaultAction", ""},
    {VisibilityConfig, "VisibilityConfig", ""},
    {CaptchaConfig, "CaptchaConfig", ""},
    {ChallengeConfig, "ChallengeConfig", ""},
    {CustomResponseBodies, "CustomResponseBodies", ""},
    {LoggingConfiguration, "LoggingConfiguration", ""},
    {DataProtectionConfig, "DataProtectionConfig", ""},
    {AssociationConfig, "AssociationConfig", ""},
    {OnSourceDdosProtectionConfig, "OnSourceDDoSProtectionConfig", ""},
    {TokenDomains, "TokenDomains", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::NetworkSecurityManager::WAFConflictResolutionOptions, WAFConflictResolutionOptions,
    {MergeWhereApplicable, "MERGE_WHERE_APPLICABLE", ""},
  )

  # AWS WAF-specific policy configuration settings.
  class WafConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines how AWS Network Security Manager handles remediation when a
    # resource already has a customer-created web ACL. Required for AWS WAF
    # policies.
    member existing_customer_web_acl_resolution : (AWS::NetworkSecurityManager::ExistingCustomerWebACLResolution | ::String), "existingCustomerWebACLResolution", converter: AWS::NetworkSecurityManager::Converters::ExistingCustomerWebACLResolution, required: true

    # **Required.**
    # The conflict-resolution strategy for AWS WAF policies. Required for
    # AWS WAF policies.
    member conflict_resolution : (AWS::NetworkSecurityManager::WAFConflictResolutionOptions | ::String), "conflictResolution", converter: AWS::NetworkSecurityManager::Converters::WAFConflictResolutionOptions, required: true

    define_shape_methods
  end
end
