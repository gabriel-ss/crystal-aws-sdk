require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Billing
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

  # A time range with a start and end time.
  class ActiveTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The inclusive time range start date.
    member active_after_inclusive : ::Time, "activeAfterInclusive", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The inclusive time range end date.
    member active_before_inclusive : ::Time, "activeBeforeInclusive", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An additional charge applied to an Enterprise Support contract.
  class AdditionalCharge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the additional charge.
    member description : ::String, "description", required: true

    # The charge amount.
    member amount : ::String, "amount"

    # The type of additional charge.
    member charge_type : ::String, "chargeType"

    define_shape_methods
  end

  # A recipient copied as a viewer on the executive approval request, in
  # addition to the approver.
  class AdditionalRecipient
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The email address of the recipient. This value is 3–256 characters
    # and must be a valid email address.
    member email : ::String, "email", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A monetary amount with a currency code. Used throughout the Billing API
  # to represent credit balances, allocations, and adjustments.
  class Amount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ISO 4217 currency code for the amount (for example, `USD`).
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The amount as a decimal string (for example, `"743.21"`). Negative
    # values represent credits that reduce a bill.
    member currency_amount : ::String, "currencyAmount", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Billing::ApplicationType, ApplicationType,
    {BeforeCrossServiceDiscounts, "BEFORE_CROSS_SERVICE_DISCOUNTS", ""},
    {AfterDiscounts, "AFTER_DISCOUNTS", ""},
  )

  # Information about the executive approver who signs off on an investment
  # attestation.
  class ApproverDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the approver as it appears on the contract. This value can
    # be up to 256 characters.
    member name : ::String, "name", required: true

    # **Required.**
    # The title of the approver, such as `Chief Financial Officer`. This
    # value can be up to 256 characters.
    member title : ::String, "title", required: true

    # **Required.**
    # The email address of the approver. This value is 3–256 characters
    # and must be a valid email address.
    member email : ::String, "email", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", title="
      io << "[REDACTED]"
      io << ", email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateContractRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contract to associate with your
    # account.
    member contract_arn : ::String, "contractArn", required: true

    # **Required.**
    # The contract ID from the contract document. It can be found in the top
    # right corner of your contract's pages. This value confirms that you
    # have access to the contract you are associating.
    member contract_document_id : ::String, "contractDocumentId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contract_arn="
      @contract_arn.inspect(io)
      io << ", contract_document_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateContractResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AssociateSourceViewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing view to associate source
    # views with.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A list of ARNs of the source billing views to associate. Source views
    # can be of the following types:
    #
    # - `PRIMARY` - The billing view that contains all cost management data
    #   associated with an account.
    # - `CUSTOM` - A billing view that a customer creates from one or more
    #   source views.
    # - `BILLING_GROUP` - The billing view for an Billing Conductor billing
    #   group.
    # - `BILLING_TRANSFER` - The billing view for the billing data that a
    #   bill transfer account is financially responsible for.
    # - `BILLING_TRANSFER_SHOWBACK` - The billing view for billing data
    #   configured for showback or chargeback purposes.
    member source_views : ::Array(::String), "sourceViews", required: true

    define_shape_methods
  end

  class AssociateSourceViewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the billing view that the source views were associated
    # with.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Indicates whether a contract is associated with your account. A value of
  # `ASSOCIATED` indicates that the contract is associated with your
  # account. A value of `NOT_ASSOCIATED` indicates that the contract is not
  # associated with your account.
  ::AWS::Core.define_aws_enum(::AWS::Billing::AssociationStatus, AssociationStatus,
    {Associated, "ASSOCIATED", ""},
    {NotAssociated, "NOT_ASSOCIATED", ""},
  )

  # The details of an investment attestation submission, including the value
  # being attested and how the resulting investment is distributed.
  class AttestationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value being attested, expressed as either a monetary amount or one
    # or more quantities. Exactly one form is set.
    member attestation_value : AWS::Billing::AttestationValue::Type, "attestationValue", converter: AWS::Billing::AttestationValue, required: true

    # The distribution of the resulting investment across the eligible
    # investment accounts on the contract. If you omit this value, the full
    # investment is allocated to the single eligible investment account on
    # the contract. This value is required when multiple investment accounts
    # are eligible. When you provide this value, the sum of all
    # distributions must equal the resulting monetary investment value (the
    # attested amount, or the value computed from the attested quantities
    # using the investment multipliers). The list contains at most 200
    # distributions.
    member investment_distributions : ::Array(AWS::Billing::InvestmentDistribution), "investmentDistributions"

    define_shape_methods
  end

  # A quantity-based attestation value, such as a count of workloads
  # migrated.
  class AttestationQuantity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of units being attested, expressed as a decimal string to
    # preserve precision. The value is digits with an optional decimal point
    # and is 1–1000 characters.
    member attestation_volume : ::String, "attestationVolume", required: true

    # **Required.**
    # The unit of the attestation, such as `workloads migrated`. This value
    # is 1–1000 characters.
    member attestation_unit : ::String, "attestationUnit", required: true

    define_shape_methods
  end

  # The value being attested. This is a union in which exactly one member is
  # set. Set `attestationAmount` to attest a monetary amount directly, or set
  # `attestationQuantities` to attest one or more quantities that are
  # converted to a value using the investment's multipliers.
  module AttestationValue
    module Readers
      define_variant_readers(
        {as_attestation_amount, Variants::AttestationAmount, AWS::Billing::Amount},
        {as_attestation_quantities, Variants::AttestationQuantities, ::Array(AWS::Billing::AttestationQuantity)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The value attested as a monetary amount. This form is valid only when
      # the investment has no multiplier.
      class AttestationAmount
        getter value : AWS::Billing::Amount

        def initialize(@value : AWS::Billing::Amount)
        end

        include Readers
        override_variant_reader(as_attestation_amount, AWS::Billing::Amount)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Billing::Amount.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The value attested as one or more quantities, each with its own unit.
      # The list contains at most 50 quantities.
      class AttestationQuantities
        getter value : ::Array(AWS::Billing::AttestationQuantity)

        def initialize(@value : ::Array(AWS::Billing::AttestationQuantity))
        end

        include Readers
        override_variant_reader(as_attestation_quantities, ::Array(AWS::Billing::AttestationQuantity))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::Billing::AttestationQuantity
          pull.read_array { arr << AWS::Billing::AttestationQuantity.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AttestationAmount | Variants::AttestationQuantities | Unknown

    define_variant_factories(
      {attestation_amount, AttestationAmount, AWS::Billing::Amount},
      {attestation_quantities, AttestationQuantities, ::Array(AWS::Billing::AttestationQuantity)},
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
                 when "attestationAmount"     then Variants::AttestationAmount.new(pull)
                 when "attestationQuantities" then Variants::AttestationQuantities.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AttestationValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AttestationValue",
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
              in Variants::AttestationAmount     then "attestationAmount"
              in Variants::AttestationQuantities then "attestationQuantities"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Billing::AttestationValue::Unknown"))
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
        pull.read_array { arr << ::AWS::Billing::AttestationValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Billing::AttestationValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Billing::AttestationValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Billing::AttestationValue.to_json(__v, json) } }
        end
      end
    end
  end

  # The billing domain for a billing view segment. The following values are
  # valid:
  #
  # - `PRO_FORMA` - Data shaped by Billing Conductor that doesn't reflect
  #   the final charges owed to Amazon Web Services.
  # - `BILLABLE` - Data that represents the final charges owed to Amazon Web
  #   Services.
  ::AWS::Core.define_aws_enum(::AWS::Billing::BillingDomain, BillingDomain,
    {Billable, "BILLABLE", ""},
    {ProForma, "PRO_FORMA", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Billing::BillingFeature, BillingFeature,
    {RiSharing, "RI_SHARING", ""},
    {RiSharingHistory, "RI_SHARING_HISTORY", ""},
    {CreditSharing, "CREDIT_SHARING", ""},
    {CreditSharingHistory, "CREDIT_SHARING_HISTORY", ""},
    {CreditLevelSharing, "CREDIT_LEVEL_SHARING", ""},
    {BillingAlerts, "BILLING_ALERTS", ""},
    {CreditPreferenceOptions, "CREDIT_PREFERENCE_OPTIONS", ""},
    {BenefitLevelSharing, "BENEFIT_LEVEL_SHARING", ""},
  )

  # A filter that narrows the set of preferences returned by
  # `GetBillingPreferences`.
  class BillingFeatureFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The filter name. Currently the only supported value is
    # `PREFERENCE_KEY`.
    member name : (AWS::Billing::BillingFeatureFilterName | ::String), "name", converter: AWS::Billing::Converters::BillingFeatureFilterName

    # The filter values to match. For `PREFERENCE_KEY`, supply 1 to 10
    # preference key values to match.
    member value : ::Array(::String), "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Billing::BillingFeatureFilterName, BillingFeatureFilterName,
    {PreferenceKey, "PREFERENCE_KEY", ""},
  )

  # A specific billing period identified by year and month.
  class BillingPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The four-digit year of the billing period.
    member year : ::Int32, "year", required: true

    # **Required.**
    # The month of the billing period as an integer between 1 and 12.
    member month : ::Int32, "month", required: true

    define_shape_methods
  end

  # A single key/value entry used to update a billing preference.
  class BillingPreferenceForKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The preference key. Format depends on the feature being updated.
    member key : ::String, "key", required: true

    # **Required.**
    # The preference value. Valid values: `ENABLED` or `DISABLED`.
    member value : (AWS::Billing::PreferenceValue | ::String), "value", converter: AWS::Billing::Converters::PreferenceValue, required: true

    define_shape_methods
  end

  # A single billing preference entry returned by `GetBillingPreferences`.
  class BillingPreferenceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The feature this preference belongs to.
    member feature : (AWS::Billing::BillingFeature | ::String), "feature", converter: AWS::Billing::Converters::BillingFeature, required: true

    # **Required.**
    # The preference key. Format depends on the feature.
    member key : ::String, "key", required: true

    # **Required.**
    # The preference value. Valid values: `ENABLED` or `DISABLED`.
    member value : (AWS::Billing::PreferenceValue | ::String), "value", converter: AWS::Billing::Converters::PreferenceValue, required: true

    # The display name of the account. Populated together with `accountId`;
    # `null` otherwise.
    member account_name : ::String, "accountName"

    # The associated Amazon Web Services account ID. Populated for
    # account-list keys; `null` otherwise.
    member account_id : ::String, "accountId"

    # The billing period associated with the preference change. Populated
    # only for the history features `RI_SHARING_HISTORY` and
    # `CREDIT_SHARING_HISTORY`.
    member billing_period : AWS::Billing::BillingPeriod, "billingPeriod"

    define_shape_methods
  end

  # The metadata associated to the billing view.
  class BillingViewElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that can be used to uniquely identify
    # the billing view.
    member arn : ::String, "arn"

    # The account name of the billing view.
    member name : ::String, "name"

    # The description of the billing view.
    member description : ::String, "description"

    # The type of billing view. The following values are valid:
    #
    # - `PRIMARY` - The billing view that contains all cost management data
    #   associated with an account.
    # - `CUSTOM` - A billing view that a customer creates from one or more
    #   source views.
    # - `BILLING_GROUP` - The billing view for an Billing Conductor billing
    #   group.
    # - `BILLING_TRANSFER` - The billing view for the billing data that a
    #   bill transfer account is financially responsible for.
    # - `BILLING_TRANSFER_SHOWBACK` - The billing view for billing data
    #   configured for showback or chargeback purposes.
    member billing_view_type : (AWS::Billing::BillingViewType | ::String), "billingViewType", converter: AWS::Billing::Converters::BillingViewType

    # The account owner of the billing view.
    member owner_account_id : ::String, "ownerAccountId"

    # The Amazon Web Services account ID that owns the source billing view,
    # if this is a derived billing view.
    member source_account_id : ::String, "sourceAccountId"

    # See
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_billing_Expression.html).
    # Billing view only supports `LINKED_ACCOUNT`, `Tags`, and
    # `CostCategories`.
    member data_filter_expression : AWS::Billing::Expression, "dataFilterExpression"

    # The time when the billing view was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the billing view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The number of billing views that use this billing view as a source.
    member derived_view_count : ::Int32, "derivedViewCount"

    # The number of source views associated with this billing view.
    member source_view_count : ::Int32, "sourceViewCount"

    # The timestamp of when the billing view definition was last updated.
    member view_definition_last_updated_at : ::Time, "viewDefinitionLastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current health status of the billing view.
    member health_status : AWS::Billing::BillingViewHealthStatus, "healthStatus"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", billing_view_type="
      @billing_view_type.inspect(io)
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", source_account_id="
      @source_account_id.inspect(io)
      io << ", data_filter_expression="
      @data_filter_expression.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", derived_view_count="
      @derived_view_count.inspect(io)
      io << ", source_view_count="
      @source_view_count.inspect(io)
      io << ", view_definition_last_updated_at="
      @view_definition_last_updated_at.inspect(io)
      io << ", health_status="
      @health_status.inspect(io)
      io << ">"
    end
  end

  # Represents the health status of a billing view, including a status code
  # and optional reasons for the status.
  class BillingViewHealthStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current health status code of the billing view.
    member status_code : (AWS::Billing::BillingViewStatus | ::String), "statusCode", converter: AWS::Billing::Converters::BillingViewStatus

    # A list of reasons explaining the current health status, if applicable.
    member status_reasons : ::Array((AWS::Billing::BillingViewStatusReason | ::String)), "statusReasons", converter: ::JSON::ArrayConverter(AWS::Billing::Converters::BillingViewStatusReason)

    define_shape_methods
  end

  struct BillingViewHealthStatusExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Exception thrown when a billing view's health status prevents an
  # operation from being performed. This may occur if the billing view is in
  # a state other than `HEALTHY`.
  class BillingViewHealthStatusException < ServiceError
    json_error BillingViewHealthStatusExceptionPayload, message: message, message_key: "message"
  end

  # A representation of a billing view.
  class BillingViewListElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that can be used to uniquely identify
    # the billing view.
    member arn : ::String, "arn"

    # A list of names of the Billing view.
    member name : ::String, "name"

    # The description of the billing view.
    member description : ::String, "description"

    # The list of owners of the Billing view.
    member owner_account_id : ::String, "ownerAccountId"

    # The Amazon Web Services account ID that owns the source billing view,
    # if this is a derived billing view.
    member source_account_id : ::String, "sourceAccountId"

    # The type of billing view. The following values are valid:
    #
    # - `PRIMARY` - The billing view that contains all cost management data
    #   associated with an account.
    # - `CUSTOM` - A billing view that a customer creates from one or more
    #   source views.
    # - `BILLING_GROUP` - The billing view for an Billing Conductor billing
    #   group.
    # - `BILLING_TRANSFER` - The billing view for the billing data that a
    #   bill transfer account is financially responsible for.
    # - `BILLING_TRANSFER_SHOWBACK` - The billing view for billing data
    #   configured for showback or chargeback purposes.
    member billing_view_type : (AWS::Billing::BillingViewType | ::String), "billingViewType", converter: AWS::Billing::Converters::BillingViewType

    # The current health status of the billing view.
    member health_status : AWS::Billing::BillingViewHealthStatus, "healthStatus"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", owner_account_id="
      @owner_account_id.inspect(io)
      io << ", source_account_id="
      @source_account_id.inspect(io)
      io << ", billing_view_type="
      @billing_view_type.inspect(io)
      io << ", health_status="
      @health_status.inspect(io)
      io << ">"
    end
  end

  # Specifies a time range with an inclusive begin date and an exclusive end
  # date.
  class BillingViewSegmentTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inclusive start of the time range. This value can't be in the
    # future.
    member begin_date_inclusive : ::Time, "beginDateInclusive", converter: AWS::JSON::EpochSecondsConverter

    # The exclusive end of the time range. This value must be after
    # `beginDateInclusive`.
    member end_date_exclusive : ::Time, "endDateExclusive", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A billing view segment. A segment represents a time range during which
  # the billing domain and account relationships for a billing view remained
  # unchanged.
  class BillingViewSegmentsListElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The billing domain for this segment. The following values are valid:
    #
    # - `PRO_FORMA` - Data shaped by Billing Conductor that doesn't reflect
    #   the final charges owed to Amazon Web Services.
    # - `BILLABLE` - Data that represents the final charges owed to Amazon
    #   Web Services.
    member domain : (AWS::Billing::BillingDomain | ::String), "domain", converter: AWS::Billing::Converters::BillingDomain

    # The time range during which this segment is effective.
    member time_range : AWS::Billing::BillingViewSegmentTimeRange, "timeRange"

    # The billing transfer account ID. The response includes this field only
    # when the caller is a billing transfer source account. The response
    # omits this field for billing group billing views.
    member billing_transfer_account_id : ::String, "billingTransferAccountId"

    # The management account ID of the organization. The response includes
    # this field for organization member accounts.
    member management_account_id : ::String, "managementAccountId"

    # The billing group primary account ID. The response includes this field
    # for billing group members. Compare this value to your own account ID
    # to determine whether you are the primary account.
    member billing_group_primary_account_id : ::String, "billingGroupPrimaryAccountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Billing::BillingViewStatus, BillingViewStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Billing::BillingViewStatusReason, BillingViewStatusReason,
    {SourceViewUnhealthy, "SOURCE_VIEW_UNHEALTHY", ""},
    {SourceViewUpdating, "SOURCE_VIEW_UPDATING", ""},
    {SourceViewAccessDenied, "SOURCE_VIEW_ACCESS_DENIED", ""},
    {SourceViewNotFound, "SOURCE_VIEW_NOT_FOUND", ""},
    {CyclicDependency, "CYCLIC_DEPENDENCY", ""},
    {SourceViewDepthExceeded, "SOURCE_VIEW_DEPTH_EXCEEDED", ""},
    {AggregateSource, "AGGREGATE_SOURCE", ""},
    {ViewOwnerNotManagementAccount, "VIEW_OWNER_NOT_MANAGEMENT_ACCOUNT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Billing::BillingViewType, BillingViewType,
    {Primary, "PRIMARY", ""},
    {BillingGroup, "BILLING_GROUP", ""},
    {Custom, "CUSTOM", ""},
    {BillingTransfer, "BILLING_TRANSFER", ""},
    {BillingTransferShowback, "BILLING_TRANSFER_SHOWBACK", ""},
  )

  # Business Support charges for a linked account.
  class BusinessSupportAccountCharge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The linked account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The Support plan name for this account. Valid values:
    # `AWSSupportBusiness` (Business Support plan), `AWSSupportDeveloper`
    # (Developer Support plan), `AWSSupportEssential` (Basic Support plan).
    member support_plan_name : ::String, "supportPlanName", required: true

    # **Required.**
    # The total Business Support charge amount for this account in the
    # billing month.
    member total_charge : ::String, "totalCharge", required: true

    # **Required.**
    # The total Support-eligible spend used as the basis for calculating the
    # Business Support charge for this account.
    member total_usage_basis : ::String, "totalUsageBasis", required: true

    # The tier-level charges that make up the total Business Support charge
    # for this account. Each tier represents a spend range with its own
    # rate.
    member tier_charges : ::Array(AWS::Billing::BusinessSupportTierCharge), "tierCharges"

    # The discount applied to the Business Support charge for this account,
    # if any. This field is absent when no discount applies.
    member support_discount : AWS::Billing::BusinessSupportDiscount, "supportDiscount"

    # The Support-eligible spend broken down by contributing service for
    # this account.
    member support_eligible_spend_by_service : ::Array(AWS::Billing::BusinessSupportServiceSpend), "supportEligibleSpendByService"

    define_shape_methods
  end

  # A discount applied to a Business Support account charge, including the
  # discount amount, percentage, type, and source.
  class BusinessSupportDiscount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The discount amount applied to the Business Support charge. This value
    # is negative, representing a reduction in the charge.
    member discount_amount : ::String, "discountAmount"

    # The discount percentage applied to the Business Support charge,
    # expressed as a decimal (for example, `0.12` for a 12% discount).
    member discount_percentage : ::String, "discountPercentage"

    # The type of discount applied. Valid values: `Distributor_Discount` (a
    # discount applied through a distributor arrangement), `SPP_Discount` (a
    # discount applied through the Solution Provider Program).
    member discount_type : ::String, "discountType"

    # The source or program through which the discount was applied.
    member discount_source : ::String, "discountSource"

    define_shape_methods
  end

  # A service-level spend entry contributing to Business Support eligible
  # spend.
  class BusinessSupportServiceSpend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Amazon Web Services service contributing to the
    # Support-eligible spend.
    member contributing_service : ::String, "contributingService", required: true

    # **Required.**
    # The type of the line item. Valid values: `Usage`.
    member item_type : ::String, "itemType", required: true

    # **Required.**
    # The Support-eligible spend amount for this service.
    member charge_amount : ::String, "chargeAmount", required: true

    # **Required.**
    # The ISO 4217 currency code for the charge amount (for example, `USD`).
    member currency : ::String, "currency", required: true

    # A human-readable description of the service spend entry.
    member description : ::String, "description"

    define_shape_methods
  end

  # A Business Support subscription contract for an account.
  class BusinessSupportSubscriptionContract
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID associated with this subscription contract.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The name of the Support plan for this subscription contract. Valid
    # values: `AWSSupportBusiness` (Business Support plan),
    # `AWSSupportDeveloper` (Developer Support plan), `AWSSupportEssential`
    # (Basic Support plan).
    member plan_name : ::String, "planName", required: true

    # **Required.**
    # The start date of the subscription contract.
    member contract_start_date : ::Time, "contractStartDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end date of the subscription contract.
    member contract_end_date : ::Time, "contractEndDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A tier-level charge within a Business Support pricing plan. Business
  # Support uses tiered pricing where different percentage rates apply to
  # different ranges of Support-eligible spend.
  class BusinessSupportTierCharge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A human-readable description of the pricing tier, including the spend
    # range and percentage rate applied.
    member tier_description : ::String, "tierDescription", required: true

    # **Required.**
    # The percentage rate applied to Support-eligible spend within this
    # pricing tier.
    member tier_rate : ::String, "tierRate", required: true

    # **Required.**
    # The amount of Support-eligible spend that falls within this pricing
    # tier.
    member usage_slice : ::String, "usageSlice", required: true

    # **Required.**
    # The Business Support charge amount calculated for this pricing tier.
    member tier_charge : ::String, "tierCharge", required: true

    # The start date of the charge period for this tier charge.
    member charge_period_start_date : ::Time, "chargePeriodStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The end date of the charge period for this tier charge.
    member charge_period_end_date : ::Time, "chargePeriodEndDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CancelContractualInvestmentAttestationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the investment attestation to cancel.
    member attestation_id : ::String, "attestationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the contract that contains the
    # attested investment.
    member contract_arn : ::String, "contractArn", required: true

    # **Required.**
    # The reason for the cancellation. This value can be 1 to 80 characters.
    member reason : ::String, "reason", required: true

    define_shape_methods
  end

  class CancelContractualInvestmentAttestationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An account that is charged all or a portion of the total Support charge
  # and the percentage of the charge allocated to it.
  class ChargeAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The percentage of the total Support charge allocated to this account.
    # This is 0.0 when supportAllocationMethod = Proportional.
    member charge_percentage : ::String, "chargePercentage", required: true

    define_shape_methods
  end

  # A new credit that a split created.
  class ChildCredit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount of the new credit.
    member amount : ::String, "amount", required: true

    # The ID of the new credit. A dry run omits this field.
    member credit_id : ::String, "creditId"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier for the service resource associated with the request.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of resource associated with the request.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested operation would cause a conflict with the current state of
  # a service resource associated with the request. Resolve the conflict
  # before retrying this request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # An account that is covered by the Enterprise Support contract.
  class ContractAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # When true, Support charges are calculated on charges before private
    # discounts. When false, they are calculated after private discounts.
    member is_gdn : ::Bool, "isGdn", required: true

    define_shape_methods
  end

  # The details of a contract returned by `GetContractInformation`. This is a
  # union in which exactly one member is set, corresponding to the contract
  # type. For a private pricing addendum, the `privatePricingAddendum` member
  # is set. Check which member is present to determine the contract type.
  module ContractDetails
    module Readers
      define_variant_readers(
        {as_private_pricing_addendum, Variants::PrivatePricingAddendum, AWS::Billing::PrivatePricingAddendum},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The details of a private pricing addendum contract. This member is set
      # when the contract is a private pricing addendum.
      class PrivatePricingAddendum
        getter value : AWS::Billing::PrivatePricingAddendum

        def initialize(@value : AWS::Billing::PrivatePricingAddendum)
        end

        include Readers
        override_variant_reader(as_private_pricing_addendum, AWS::Billing::PrivatePricingAddendum)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Billing::PrivatePricingAddendum.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PrivatePricingAddendum | Unknown

    define_variant_factories(
      {private_pricing_addendum, PrivatePricingAddendum, AWS::Billing::PrivatePricingAddendum},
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
                 when "privatePricingAddendum" then Variants::PrivatePricingAddendum.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ContractDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ContractDetails",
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
              in Variants::PrivatePricingAddendum then "privatePricingAddendum"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Billing::ContractDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Billing::ContractDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Billing::ContractDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Billing::ContractDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Billing::ContractDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # A restriction that limits the self-service actions you can take on a
  # contract. A contract with no restrictions supports all self-service
  # actions.
  ::AWS::Core.define_aws_enum(::AWS::Billing::ContractRestriction, ContractRestriction,
    {AttestationSelfServiceBlocked, "ATTESTATION_SELF_SERVICE_BLOCKED", ""},
  )

  # A summary of a private pricing contract visible to your account.
  # `ListContracts` returns these summaries.
  class ContractSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contract. Pass this value to
    # operations such as `GetContractInformation`,
    # `ListContractualInvestmentSummaries`, and `AssociateContract`.
    member contract_arn : ::String, "contractArn", required: true

    # **Required.**
    # The contract term period of the contract, expressed as an interval
    # with an inclusive start date and an inclusive end date.
    member contract_term : AWS::Billing::Interval, "contractTerm", required: true

    # **Required.**
    # Indicates whether the contract is currently associated with your
    # account. Valid values are `ASSOCIATED` and `NOT_ASSOCIATED`.
    # `ASSOCIATED` means the contract is associated with your account.
    # `NOT_ASSOCIATED` means the contract is not associated with your
    # account.
    member association_status : (AWS::Billing::AssociationStatus | ::String), "associationStatus", converter: AWS::Billing::Converters::AssociationStatus, required: true

    # The classification of the contract. Valid values are `Cross-Service`,
    # `Service-Specific`, and `Other`. `Cross-Service` applies across
    # multiple Amazon Web Services services. `Service-Specific` applies to a
    # specific Amazon Web Services service. `Other` applies to other
    # arrangements.
    member contract_type : (AWS::Billing::ContractType | ::String), "contractType", converter: AWS::Billing::Converters::ContractType

    # The time when the contract was last associated with your account.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The classification of a private pricing contract. A value of
  # `Cross-Service` indicates that the contract terms apply across multiple
  # Amazon Web Services services. A value of `Service-Specific` indicates
  # that the contract terms apply to a specific Amazon Web Services service.
  # A value of `Other` indicates that the contract terms apply to other
  # arrangements.
  ::AWS::Core.define_aws_enum(::AWS::Billing::ContractType, ContractType,
    {CrossService, "Cross-Service", ""},
    {ServiceSpecific, "Service-Specific", ""},
    {Other, "Other", ""},
  )

  # The Cost Categories values used for filtering the costs.
  class CostCategoryValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the Cost Category.
    member key : ::String, "key", required: true

    # **Required.**
    # The specific value of the Cost Category.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  class CreateBillingViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the billing view.
    member name : ::String, "name", required: true

    # The description of the billing view.
    member description : ::String, "description"

    # **Required.**
    # A list of billing views used as the data source for the custom billing
    # view. Source views can be of the following types:
    #
    # - `PRIMARY` - The billing view that contains all cost management data
    #   associated with an account.
    # - `CUSTOM` - A billing view that a customer creates from one or more
    #   source views.
    # - `BILLING_GROUP` - The billing view for an Billing Conductor billing
    #   group.
    # - `BILLING_TRANSFER` - The billing view for the billing data that a
    #   bill transfer account is financially responsible for.
    # - `BILLING_TRANSFER_SHOWBACK` - The billing view for billing data
    #   configured for showback or chargeback purposes.
    member source_views : ::Array(::String), "sourceViews", required: true

    # See
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_billing_Expression.html).
    # Billing view only supports `LINKED_ACCOUNT`, `Tags`, and
    # `CostCategories`.
    member data_filter_expression : AWS::Billing::Expression, "dataFilterExpression"

    # A unique, case-sensitive identifier you specify to ensure idempotency
    # of the request. Idempotency ensures that an API request completes no
    # more than one time. If the original request completes successfully,
    # any subsequent retries complete successfully without performing any
    # further actions with an idempotent request.
    member client_token : ::String, "clientToken"

    # A list of key value map specifying tags associated to the billing view
    # being created.
    member resource_tags : ::Array(AWS::Billing::ResourceTag), "resourceTags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", source_views="
      @source_views.inspect(io)
      io << ", data_filter_expression="
      @data_filter_expression.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", resource_tags="
      @resource_tags.inspect(io)
      io << ">"
    end
  end

  class CreateBillingViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that can be used to uniquely identify
    # the billing view.
    member arn : ::String, "arn", required: true

    # The time when the billing view was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateContractualInvestmentAttestationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contract that contains the
    # investment being attested.
    member contract_arn : ::String, "contractArn", required: true

    # **Required.**
    # The identifier of the investment summary being attested. This is the
    # parent to the investmentId.
    member investment_summary_id : ::String, "investmentSummaryId", required: true

    # **Required.**
    # The identifier of the investment (outcome) being attested.
    member investment_id : ::String, "investmentId", required: true

    # **Required.**
    # The contract ID from the contract document, located in the top-right
    # corner of the private pricing contract pages. This value confirms that
    # you have access to the contract.
    member contract_document_id : ::String, "contractDocumentId", required: true

    # **Required.**
    # The details of the executive who authorized the attestation, under the
    # terms of the private pricing contract. The executive receives a
    # click-to-accept email to confirm the attestation.
    member approver_details : AWS::Billing::ApproverDetails, "approverDetails", required: true

    # The date on which the investment is disbursed to the investment
    # accounts. The disbursement date is subject to review timelines.
    member investment_disbursed_at : ::Time, "investmentDisbursedAt", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # The details of the attestation, including the value being claimed and
    # how the resulting investment is distributed across investment
    # accounts.
    member attestation_details : AWS::Billing::AttestationDetails, "attestationDetails", required: true

    # The email addresses to copy as viewers on the executive approval
    # request.
    member additional_recipients : ::Array(AWS::Billing::AdditionalRecipient), "additionalRecipients"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you retry a request that completed
    # successfully using the same client token and parameters, the retry
    # completes without performing any further actions.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contract_arn="
      @contract_arn.inspect(io)
      io << ", investment_summary_id="
      @investment_summary_id.inspect(io)
      io << ", investment_id="
      @investment_id.inspect(io)
      io << ", contract_document_id="
      io << "[REDACTED]"
      io << ", approver_details="
      io << "[REDACTED]"
      io << ", investment_disbursed_at="
      @investment_disbursed_at.inspect(io)
      io << ", attestation_details="
      @attestation_details.inspect(io)
      io << ", additional_recipients="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateContractualInvestmentAttestationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the submitted attestation.
    member attestation_id : ::String, "attestationId", required: true

    define_shape_methods
  end

  # A single entry in the credit allocation history, representing how a
  # credit was applied to a specific service during a billing month.
  class CreditAllocationHistoryEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the credit that was applied.
    member credit_id : ::String, "creditId", required: true

    # **Required.**
    # The amount of credit applied. Negative values represent credits that
    # reduced the bill.
    member credit_amount : AWS::Billing::Amount, "creditAmount", required: true

    # **Required.**
    # The Amazon Web Services account the credit was applied to.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The Amazon Web Services service the credit was applied to.
    member applied_service_name : ::String, "appliedServiceName", required: true

    # **Required.**
    # The billing month of the application in `YYYY-MM` format.
    member billing_month : ::String, "billingMonth", required: true

    # **Required.**
    # `true` when the entry was applied to an in-flight bill that has not
    # yet been finalized.
    member is_estimated_bill : ::Bool, "isEstimatedBill", required: true

    # A human-readable description of the credit allocation.
    member description : ::String, "description"

    define_shape_methods
  end

  # Detailed information about an Amazon Web Services credit, including its
  # identifier, type, monetary amounts, applicable products, sharing
  # configuration, and current enabled status.
  class CreditData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the credit.
    member credit_id : ::String, "creditId", required: true

    # **Required.**
    # The Amazon Web Services account ID that owns the credit.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The type of credit. Examples: `Promotion`, `Refund`, `TrueUp`.
    member credit_type : ::String, "creditType", required: true

    # **Required.**
    # The initial amount of the credit when it was issued.
    member initial_amount : AWS::Billing::Amount, "initialAmount", required: true

    # **Required.**
    # The unused balance of the credit.
    member remaining_amount : AWS::Billing::Amount, "remainingAmount", required: true

    # **Required.**
    # A human-readable description of the credit.
    member description : ::String, "description", required: true

    # **Required.**
    # The date the credit becomes valid, as Unix epoch seconds.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The estimated remaining balance, including in-flight (open) bills that
    # have not yet been finalized.
    member estimated_amount : AWS::Billing::Amount, "estimatedAmount"

    # The names of Amazon Web Services services this credit applies to.
    member applicable_product_names : ::Array(::String), "applicableProductNames"

    # The date the credit expires, as Unix epoch seconds.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the credit balance reached zero, as Unix epoch seconds.
    member exhaust_date : ::Time, "exhaustDate", converter: AWS::JSON::EpochSecondsConverter

    # When the credit is applied during bill computation. Valid values:
    # `BEFORE_CROSS_SERVICE_DISCOUNTS`, `AFTER_DISCOUNTS`.
    member application_type : (AWS::Billing::ApplicationType | ::String), "applicationType", converter: AWS::Billing::Converters::ApplicationType

    # The Amazon Web Services account IDs entitled to apply this credit.
    member shareable_accounts : ::Array(::String), "shareableAccounts"

    # Whether the owning account has account-level credit sharing turned on.
    member account_has_credit_sharing_enabled : ::Bool, "accountHasCreditSharingEnabled"

    # The display configuration for the credit in the Amazon Web Services
    # Billing console.
    member credit_console_visibility : ::String, "creditConsoleVisibility"

    # The sharing configuration for the credit. Valid values: `DEFAULT`,
    # `DISABLED`, `CUSTOM`, `COST_CATEGORY_RULE`.
    member credit_sharing_type : (AWS::Billing::CreditSharingType | ::String), "creditSharingType", converter: AWS::Billing::Converters::CreditSharingType

    # The Amazon Resource Name (ARN) of the Cost Category controlling the
    # credit's sharing scope. Present only when `creditSharingType` is
    # `COST_CATEGORY_RULE`.
    member cost_category_arn : ::String, "costCategoryArn"

    # The rule name within the Cost Category. Present only when
    # `creditSharingType` is `COST_CATEGORY_RULE`.
    member rule_name : ::String, "ruleName"

    # Whether the credit participates in billing runs. Valid values:
    # `ENABLED`, `DISABLED`.
    member credit_status : (AWS::Billing::CreditStatus | ::String), "creditStatus", converter: AWS::Billing::Converters::CreditStatus

    # Restricts which purchase types this credit applies to. When `null` or
    # omitted, the credit applies to all purchase types.
    member purchase_type_applications : ::Array(::String), "purchaseTypeApplications"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Billing::CreditSharingType, CreditSharingType,
    {Default, "DEFAULT", ""},
    {Disabled, "DISABLED", ""},
    {Custom, "CUSTOM", ""},
    {CostCategoryRule, "COST_CATEGORY_RULE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Billing::CreditStatus, CreditStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  class DeleteBillingViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that can be used to uniquely identify
    # the billing view.
    member arn : ::String, "arn", required: true

    # If set to true, forces deletion of the billing view even if it has
    # derived resources (e.g. other billing views or budgets). Use with
    # caution as this may break dependent resources.
    member force : ::Bool, "force"

    define_shape_methods
  end

  class DeleteBillingViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that can be used to uniquely identify
    # the billing view.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Billing::Dimension, Dimension,
    {LinkedAccount, "LINKED_ACCOUNT", ""},
  )

  # The metadata that you can use to filter and group your results.
  class DimensionValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of the metadata types that you can use to filter and group
    # your results.
    member key : (AWS::Billing::Dimension | ::String), "key", converter: AWS::Billing::Converters::Dimension, required: true

    # **Required.**
    # The metadata values that you can use to filter and group your results.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  class DisassociateContractRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contract to disassociate from
    # your account.
    member contract_arn : ::String, "contractArn", required: true

    define_shape_methods
  end

  class DisassociateContractResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateSourceViewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing view to disassociate
    # source views from.
    member arn : ::String, "arn", required: true

    # **Required.**
    # A list of ARNs of the source billing views to disassociate.
    member source_views : ::Array(::String), "sourceViews", required: true

    define_shape_methods
  end

  class DisassociateSourceViewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the billing view that the source views were disassociated
    # from.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # A time period for Enterprise Support billing.
  class EnterpriseSupportTimePeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The begin date of the time period.
    member begin_date : ::Time, "beginDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The end date of the time period.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # See
  # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_billing_Expression.html).
  # Billing view only supports `LINKED_ACCOUNT`, `Tags`, and
  # `CostCategories`.
  class Expression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The specific `Dimension` to use for `Expression`.
    member dimensions : AWS::Billing::DimensionValues, "dimensions"

    # The specific `Tag` to use for `Expression`.
    member tags : AWS::Billing::TagValues, "tags"

    # The filter that's based on `CostCategory` values.
    member cost_categories : AWS::Billing::CostCategoryValues, "costCategories"

    # Specifies a time range filter for the billing view data.
    member time_range : AWS::Billing::TimeRange, "timeRange"

    define_shape_methods
  end

  class GetBillingPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pagination token from a previous response. Pass the value returned in
    # `nextToken` to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of records to return per page. Range: 1 to 50.
    # Default: 50.
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # The feature to retrieve. Specify exactly one value. Valid values:
    # `BILLING_ALERTS`, `RI_SHARING`, `RI_SHARING_HISTORY`,
    # `CREDIT_SHARING`, `CREDIT_SHARING_HISTORY`, `CREDIT_LEVEL_SHARING`,
    # `CREDIT_PREFERENCE_OPTIONS`, `BENEFIT_LEVEL_SHARING`.
    member features : ::Array((AWS::Billing::BillingFeature | ::String)), "features", converter: ::JSON::ArrayConverter(AWS::Billing::Converters::BillingFeature), required: true

    # Filters to narrow results. Specify exactly one filter when supplied.
    # The supported filter name is `PREFERENCE_KEY`, which accepts 1 to 10
    # values to match preference keys.
    #
    # For `BENEFIT_LEVEL_SHARING`, this filter is required. Specify exactly
    # one value that identifies the Reserved Instance (RI) or Savings Plan
    # (SP), in the form `benefit/{ri|sp}/{benefitId}`.
    member filters : ::Array(AWS::Billing::BillingFeatureFilter), "filters"

    define_shape_methods
  end

  class GetBillingPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of preference entries matching the request.
    member billing_preferences : ::Array(AWS::Billing::BillingPreferenceSummary), "billingPreferences", required: true

    # Pagination token. Present when more pages are available; `null` when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetBillingViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that can be used to uniquely identify
    # the billing view.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  class GetBillingViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The billing view element associated with the specified ARN.
    member billing_view : AWS::Billing::BillingViewElement, "billingView", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " billing_view="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetContractInformationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contract to retrieve information
    # about.
    member contract_arn : ::String, "contractArn", required: true

    define_shape_methods
  end

  class GetContractInformationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The contract details such as term (duration), eligible payer accounts,
    # investment accounts, and legal entities.
    member contract : AWS::Billing::ContractDetails::Type, "contract", converter: AWS::Billing::ContractDetails, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contract="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetCreditAllocationHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID whose allocation history to
    # retrieve. Must be a 12-digit numeric string.
    member account_id : ::String, "accountId", required: true

    # Filters the result to a single credit. When omitted, returns
    # allocation entries for all credits.
    member credit_id : ::Int64, "creditId"

    # **Required.**
    # The inclusive start date of the range, in Unix epoch seconds. This
    # value must be earlier than `endDate`. You get credit allocations for
    # bills whose billing period starts on or after `startDate` and before
    # `endDate`. If `startDate` is in the middle of a billing period, that
    # period isn't included. The range can't exceed 24 calendar months.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The exclusive end date of the range, in Unix epoch seconds. To get one
    # billing month, set `startDate` to the first day of that month. Then
    # set `endDate` to the first day of the next month. Use 00:00 UTC for
    # both.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Pagination token from a previous response. Pass the value returned in
    # `nextToken` to retrieve the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of records to return per page. Range: 1 to 1000.
    # Default: 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetCreditAllocationHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # `true` when data could not be retrieved for one or more billing
    # months. The `failedMonths` field lists which months are missing.
    member partial_results : ::Bool, "partialResults", required: true

    # Allocation entries sorted by `billingMonth` in descending order.
    member credit_allocation_history_list : ::Array(AWS::Billing::CreditAllocationHistoryEntry), "creditAllocationHistoryList"

    # Billing months in `YYYY-MM` format that failed to return data.
    # Non-empty only when `partialResults` is `true`.
    member failed_months : ::Array(::String), "failedMonths"

    # Pagination token. Present when more pages are available; `null` when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetCreditsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services account ID. Must be a 12-digit numeric string.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The start date for the credit period as Unix epoch seconds. Must be a
    # past date that is not more than one year before the current date.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The end date for the credit period as Unix epoch seconds. Must not be
    # a future date and must be on or after `startDate`. Defaults to the
    # current date when omitted.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter

    # When `true` and the caller is the management account, the response
    # aggregates credits across the entire consolidated billing family. When
    # `false` or omitted, returns only credits for the specified
    # `accountId`.
    member payer_account_flag : ::Bool, "payerAccountFlag"

    define_shape_methods
  end

  class GetCreditsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of credits matching the request. Returns an empty list when
    # no credits exist.
    member credits : ::Array(AWS::Billing::CreditData), "credits"

    define_shape_methods
  end

  # The request structure for GetEnterpriseSupportChargeSummary.
  class GetEnterpriseSupportChargeSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The billing month in YYYY-MM format. This must be a month in the past.
    member billing_month : ::String, "billingMonth", required: true

    define_shape_methods
  end

  # The response structure for GetEnterpriseSupportChargeSummary.
  class GetEnterpriseSupportChargeSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payer account ID that is authorized to view Enterprise Support
    # data for all accounts in its Support profile.
    member payer_account_id : ::String, "payerAccountId", required: true

    # **Required.**
    # The billing month in YYYY-MM format. This must be a month in the past.
    member billing_month : ::String, "billingMonth", required: true

    # **Required.**
    # The start date of the billing period.
    member billing_period_start_date : ::Time, "billingPeriodStartDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end date of the billing period.
    member billing_period_end_date : ::Time, "billingPeriodEndDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies whether the Support charge amount is estimated. When false,
    # the charge amount is finalized.
    member is_estimated : ::Bool, "isEstimated", required: true

    # **Required.**
    # The date the bill was generated.
    member bill_date : ::Time, "billDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Support charge amount for the account.
    member support_charge : ::String, "supportCharge", required: true

    # **Required.**
    # The total Support charge amount for all accounts in the Support
    # profile.
    member total_support_charge : ::String, "totalSupportCharge", required: true

    # **Required.**
    # The support discount amount.
    member support_discount : ::String, "supportDiscount", required: true

    # **Required.**
    # The total Support-eligible Spend from all accounts in the Support
    # profile. This includes eligible spend from usage of Amazon Web
    # Services, Reserved Instances, and Savings Plans.
    member total_support_eligible_spend : ::String, "totalSupportEligibleSpend", required: true

    # **Required.**
    # The total Support-eligible spend from usage of Amazon Web Services
    # from all accounts in the Support profile.
    member total_support_eligible_usage_spend : ::String, "totalSupportEligibleUsageSpend", required: true

    # **Required.**
    # The total Support-eligible Reserved Instance spend from all accounts
    # in the Support profile.
    member total_support_eligible_reserved_instance_spend : ::String, "totalSupportEligibleReservedInstanceSpend", required: true

    # **Required.**
    # The total Support-eligible Savings Plan spend from all accounts in the
    # Support profile.
    member total_support_eligible_savings_plan_spend : ::String, "totalSupportEligibleSavingsPlanSpend", required: true

    # **Required.**
    # The percentage applied to the total Support-eligible spend to
    # calculate the total Support charge across all accounts in the Support
    # profile.
    member support_charge_percentage : ::String, "supportChargePercentage", required: true

    # **Required.**
    # The effective pricing plan used for the support charge calculation.
    member support_effective_pricing_plan : AWS::Billing::PricingPlan, "supportEffectivePricingPlan", required: true

    define_shape_methods
  end

  # The request structure for GetEnterpriseSupportContractDetails.
  class GetEnterpriseSupportContractDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The billing month in YYYY-MM format. This must be a month in the past.
    member billing_month : ::String, "billingMonth", required: true

    define_shape_methods
  end

  # The response structure for GetEnterpriseSupportContractDetails.
  class GetEnterpriseSupportContractDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The method used to distribute the total Support charge amount across
    # each account in the Support profile. Valid values: Proportional,
    # Fixed_Percentage. Proportional means support charges are distributed
    # to each account in proportion to its eligible Spend. Fixed_Percentage
    # means support charges are distributed across accounts according to
    # pre-configured percentages from the contract.
    member support_allocation_method : ::String, "supportAllocationMethod", required: true

    # **Required.**
    # The list of accounts covered by the Enterprise Support contract.
    member contract_payer_account_ids : ::Array(AWS::Billing::ContractAccount), "contractPayerAccountIds", required: true

    # **Required.**
    # The list of payer accounts and their charge allocation percentages.
    member charged_payer_account_ids : ::Array(AWS::Billing::ChargeAccount), "chargedPayerAccountIds", required: true

    # **Required.**
    # The pricing plans associated with this Enterprise Support contract.
    member pricing_plans : ::Array(AWS::Billing::PricingPlan), "pricingPlans", required: true

    # When true, the Enterprise Support contract is active. When false, the
    # Enterprise Support Contract is inactive.
    member is_contract_active : ::Bool, "isContractActive"

    # When supportReservedInstanceTreatmentMethod = AmortizedCustom, only
    # amortized fees for Reserved Instances purchased on or after this date
    # are included in the calculation. This field is Null for all other
    # treatment methods.
    member support_reserved_instance_amortization_start_date : ::Time, "supportReservedInstanceAmortizationStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The method used to include Reserved Instance (RI) fees in the
    # Enterprise Support charge calculation. Valid values: None (RI fees
    # excluded from Support-eligible spend), Upfront (full upfront RI fees
    # included in month of purchase), Amortized (RI fees spread over
    # commitment term for RIs purchased on or after Support subscription
    # start date), AmortizedCustom (same as Amortized but only for RIs
    # purchased on or after a specified custom start date), AmortizedAll (RI
    # fees amortized for all active RIs including those purchased before
    # Support subscription started).
    member support_reserved_instance_treatment_method : ::String, "supportReservedInstanceTreatmentMethod"

    # This is applicable when supportSavingsPlansTreatmentMethod = Amortized
    # and is Null for all other methods. It shows the start date from which
    # Savings Plan fees are included in Support Eligible Spend.
    member support_savings_plans_amortization_start_date : ::Time, "supportSavingsPlansAmortizationStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The method used to include Savings Plans fees in Enterprise Support
    # charge calculations. Valid values: None (Savings Plan fees excluded
    # from Support-eligible spend), Upfront (full upfront Savings Plan fees
    # included in month of purchase), Amortized (Savings Plan fees spread
    # over commitment term for Savings Plans purchased on or after Support
    # subscription start date), AmortizedCustom (same as Amortized but only
    # for Savings Plans purchased on or after a specified custom start
    # date), AmortizedAll (Savings Plan fees amortized for all active
    # Savings Plans including those purchased before Support subscription
    # started).
    member support_savings_plans_treatment_method : ::String, "supportSavingsPlansTreatmentMethod"

    # The start date for accounts subscribed or unsubscribed to Support
    # billing during the billing month.
    member support_prorate_start_date : ::Time, "supportProrateStartDate", converter: AWS::JSON::EpochSecondsConverter

    # Any Additional support charges applied to the contract.
    member additional_support_charge : ::Array(AWS::Billing::AdditionalCharge), "additionalSupportCharge"

    # Any Additional support-eligible usage spend charges.
    member additional_support_eligible_usage_spend : ::Array(AWS::Billing::AdditionalCharge), "additionalSupportEligibleUsageSpend"

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing view resource to which
    # the policy is attached to.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the billing view resource to which
    # the policy is attached to.
    member resource_arn : ::String, "resourceArn", required: true

    # The resource-based policy document attached to the resource in `JSON`
    # format.
    member policy : ::String, "policy"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing failed because of an unknown error, exception, or
  # failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # A time period bounded by an inclusive start date and an inclusive end
  # date.
  class Interval
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start date of the interval. This date is included in the interval.
    member start_date_inclusive : ::Time, "startDateInclusive", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end date of the interval. This date is included in the interval.
    member end_date_inclusive : ::Time, "endDateInclusive", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # An investment within an investment summary. This is a union in which
  # exactly one member is set. The `milestoneBasedInvestment` member
  # represents a fixed, scheduled investment. The `outcomeBasedInvestment`
  # member represents an attestable investment awarded upon completion of a
  # defined outcome. Check which member is present to determine the investment
  # type.
  module Investment
    module Readers
      define_variant_readers(
        {as_milestone_based_investment, Variants::MilestoneBasedInvestment, AWS::Billing::MilestoneBasedInvestment},
        {as_outcome_based_investment, Variants::OutcomeBasedInvestment, AWS::Billing::OutcomeBasedInvestment},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An investment with a fixed value that is disbursed on a schedule. This
      # member is set for a milestone-based investment and corresponds to the
      # `MILESTONE_BASED` investment type.
      class MilestoneBasedInvestment
        getter value : AWS::Billing::MilestoneBasedInvestment

        def initialize(@value : AWS::Billing::MilestoneBasedInvestment)
        end

        include Readers
        override_variant_reader(as_milestone_based_investment, AWS::Billing::MilestoneBasedInvestment)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Billing::MilestoneBasedInvestment.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An investment that is awarded upon completion of a defined outcome.
      # This member is set for an outcome-based (attestable) investment and
      # corresponds to the `OUTCOME_BASED` investment type.
      class OutcomeBasedInvestment
        getter value : AWS::Billing::OutcomeBasedInvestment

        def initialize(@value : AWS::Billing::OutcomeBasedInvestment)
        end

        include Readers
        override_variant_reader(as_outcome_based_investment, AWS::Billing::OutcomeBasedInvestment)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Billing::OutcomeBasedInvestment.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::MilestoneBasedInvestment | Variants::OutcomeBasedInvestment | Unknown

    define_variant_factories(
      {milestone_based_investment, MilestoneBasedInvestment, AWS::Billing::MilestoneBasedInvestment},
      {outcome_based_investment, OutcomeBasedInvestment, AWS::Billing::OutcomeBasedInvestment},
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
                 when "milestoneBasedInvestment" then Variants::MilestoneBasedInvestment.new(pull)
                 when "outcomeBasedInvestment"   then Variants::OutcomeBasedInvestment.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Investment",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Investment",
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
              in Variants::MilestoneBasedInvestment then "milestoneBasedInvestment"
              in Variants::OutcomeBasedInvestment   then "outcomeBasedInvestment"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Billing::Investment::Unknown"))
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
        pull.read_array { arr << ::AWS::Billing::Investment.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Billing::Investment.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Billing::Investment.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Billing::Investment.to_json(__v, json) } }
        end
      end
    end
  end

  # A summary of a submitted investment attestation, as returned by
  # `ListContractualInvestmentAttestations`.
  class InvestmentAttestation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the attestation. This value is returned by
    # `CreateContractualInvestmentAttestation` and is used to cancel the
    # attestation with `CancelContractualInvestmentAttestation`. This value
    # is 1–36 characters.
    member attestation_id : ::String, "attestationId", required: true

    # **Required.**
    # The name of the investment summary that contains the attested outcome.
    # This value is 1–400 characters.
    member investment_name : ::String, "investmentName", required: true

    # **Required.**
    # The description of the attested outcome. This value is 1–2048
    # characters.
    member outcome_description : ::String, "outcomeDescription", required: true

    # **Required.**
    # The identifier of the investment summary that was attested, as
    # returned by `ListContractualInvestmentSummaries`.
    member investment_summary_id : ::String, "investmentSummaryId", required: true

    # **Required.**
    # The identifier of the investment that was attested, as returned by
    # `ListContractualInvestments`.
    member investment_id : ::String, "investmentId", required: true

    # **Required.**
    # The date on which the attestation was submitted.
    member attested_at : ::Time, "attestedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date on which the attestation was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of the attestation. Valid values are
    # `PENDING_REVIEW`, `PENDING_C_LEVEL_APPROVAL`, `PENDING_CANCELLATION`,
    # `REJECTED`, `CANCELLED`, and `DISBURSED`. The values `DISBURSED`,
    # `REJECTED`, and `CANCELLED` are terminal. The other values indicate
    # the attestation is still in progress.
    member attestation_status : (AWS::Billing::InvestmentAttestationStatus | ::String), "attestationStatus", converter: AWS::Billing::Converters::InvestmentAttestationStatus, required: true

    # The start date on which the investment is disbursed to the investment
    # accounts. This is not the same as the time of disbursement, but
    # reflects the date you submitted with the attestation.
    member investment_disbursed_at : ::Time, "investmentDisbursedAt", converter: AWS::JSON::EpochSecondsConverter

    # The monetary value attested.
    member attested_value : AWS::Billing::Amount, "attestedValue"

    # The distribution of the attested investment across the eligible
    # investment accounts. The list contains at most 200 distributions.
    member investment_distributions : ::Array(AWS::Billing::InvestmentDistribution), "investmentDistributions"

    # The reasons the attestation was rejected. This value is present only
    # when `attestationStatus` is `REJECTED`. The list contains at most 30
    # reasons.
    member rejection_reasons : ::Array(::String), "rejectionReasons"

    # Indicates whether the attestation can be canceled with
    # `CancelContractualInvestmentAttestation`.
    member is_cancellable : ::Bool, "isCancellable"

    define_shape_methods
  end

  # The current state of a submitted investment attestation in its
  # lifecycle. Valid values are `PENDING_REVIEW`,
  # `PENDING_C_LEVEL_APPROVAL`, `PENDING_CANCELLATION`, `REJECTED`,
  # `CANCELLED`, and `DISBURSED`. The values `DISBURSED`, `REJECTED`, and
  # `CANCELLED` are terminal. The values `PENDING_REVIEW`,
  # `PENDING_C_LEVEL_APPROVAL`, and `PENDING_CANCELLATION` indicate the
  # attestation is still in progress.
  ::AWS::Core.define_aws_enum(::AWS::Billing::InvestmentAttestationStatus, InvestmentAttestationStatus,
    {PendingReview, "PENDING_REVIEW", ""},
    {PendingCLevelApproval, "PENDING_C_LEVEL_APPROVAL", ""},
    {PendingCancellation, "PENDING_CANCELLATION", ""},
    {Rejected, "REJECTED", ""},
    {Cancelled, "CANCELLED", ""},
    {Disbursed, "DISBURSED", ""},
  )

  # An allocation of an investment disbursement to a specific recipient
  # account. The account is the target account that receives the investment,
  # not your account.
  class InvestmentDistribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The recipient Amazon Web Services account ID that receives this
    # portion of the investment. This must be one of the eligible investment
    # accounts on the contract.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The monetary value allocated to the recipient account.
    member investment_amount : AWS::Billing::Amount, "investmentAmount", required: true

    define_shape_methods
  end

  # A multiplier used to convert attestation input into an investment value.
  class InvestmentMultiplier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The multiplier value, expressed as a decimal string to preserve
    # precision. The value is digits with an optional decimal point and is
    # 1–1000 characters. The terms of the contract define this value.
    member value : ::String, "value", required: true

    # **Required.**
    # The unit of the attestation input that the multiplier applies to, such
    # as `workloads migrated`. This value is 1–1000 characters. The terms
    # of the contract define this value.
    member investment_attestation_input_unit : ::String, "investmentAttestationInputUnit", required: true

    # **Required.**
    # The type of the multiplier. A value of `PERCENTAGE` applies a
    # percentage of a value. A value of `CURRENCY_AMOUNT` applies a currency
    # amount per unit of attestation input. The terms of the contract define
    # this value.
    member multiplier_type : (AWS::Billing::MultiplierType | ::String), "multiplierType", converter: AWS::Billing::Converters::MultiplierType, required: true

    define_shape_methods
  end

  # A restriction that caps the value that can be disbursed for an
  # investment. The cap applies for each attestation window.
  class InvestmentRestriction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The maximum monetary amount allowed under the restriction.
    member amount : AWS::Billing::Amount, "amount", required: true

    define_shape_methods
  end

  # Detailed information about an investment summary within a contract or a
  # private pricing addendum.
  class InvestmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the investment summary. Pass this value to
    # `ListContractualInvestments` to list the investments within the
    # summary, and to `CreateContractualInvestmentAttestation` to attest an
    # investment. This value is 1–36 characters.
    member investment_summary_id : ::String, "investmentSummaryId", required: true

    # **Required.**
    # The name of the investment summary, used to reference the investment
    # against a term in the physical contract. This value is 1–400
    # characters.
    member investment_name : ::String, "investmentName", required: true

    # **Required.**
    # The type of the investment summary. Valid values are `MILESTONE_BASED`
    # and `OUTCOME_BASED`. `OUTCOME_BASED` investments can be attested to,
    # upon completion of outcomes. `MILESTONE_BASED` are automatically
    # triggered by Amazon Web Services, based on the time schedule in the
    # contract.
    member investment_type : (AWS::Billing::InvestmentType | ::String), "investmentType", converter: AWS::Billing::Converters::InvestmentType, required: true

    # The maximum monetary value that can be disbursed against the
    # investment summary, inclusive of all outcomes combined under the
    # summary.
    member max_allowed_investment_disbursement_value : AWS::Billing::Amount, "maxAllowedInvestmentDisbursementValue"

    define_shape_methods
  end

  # The type of an investment summary. A value of `MILESTONE_BASED`
  # indicates a fixed investment amount disbursed on a schedule. A value of
  # `OUTCOME_BASED` indicates an investment awarded based on the completion
  # of a defined outcome or milestone.
  ::AWS::Core.define_aws_enum(::AWS::Billing::InvestmentType, InvestmentType,
    {MilestoneBased, "MILESTONE_BASED", ""},
    {OutcomeBased, "OUTCOME_BASED", ""},
  )

  # A legal entity on a private pricing contract. It can be found on your
  # contract's signature page.
  class LegalEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the legal entity as it appears on the contract document.
    # This value can be up to 256 characters.
    member legal_entity_name : ::String, "legalEntityName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " legal_entity_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Enterprise Support charges for a linked account.
  class LinkedAccountCharge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The linked account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The payer account ID that is authorized to view Enterprise Support
    # data for all accounts in its Support profile.
    member payer_account_id : ::String, "payerAccountId", required: true

    # **Required.**
    # The number of billable seconds in the billing period based on when the
    # account was subscribed to Enterprise Support.
    member billable_seconds : ::Int64, "billableSeconds", required: true

    # **Required.**
    # The total number of seconds in the billing period.
    member total_seconds : ::Int64, "totalSeconds", required: true

    # **Required.**
    # The total support-eligible spend for this account.
    member total_support_eligible_spend : ::String, "totalSupportEligibleSpend", required: true

    # **Required.**
    # The prorated total support-eligible spend based on when the account
    # was subscribed to Enterprise Support.
    member prorated_total_support_eligible_spend : ::String, "proratedTotalSupportEligibleSpend", required: true

    # The type of account.
    member account_type : ::String, "accountType"

    # The time periods during which this account was linked.
    member linked_time_periods : ::Array(AWS::Billing::EnterpriseSupportTimePeriod), "linkedTimePeriods"

    # The subscription time periods for this account.
    member subscription_time_periods : ::Array(AWS::Billing::EnterpriseSupportTimePeriod), "subscriptionTimePeriods"

    # The total support-eligible Reserved Instance spend for this account.
    member total_support_eligible_reserved_instance_spend : ::String, "totalSupportEligibleReservedInstanceSpend"

    # The total support-eligible Savings Plan spend for this account.
    member total_support_eligible_savings_plan_spend : ::String, "totalSupportEligibleSavingsPlanSpend"

    # The support-eligible spend broken down by service.
    member support_eligible_spend_by_service : ::Array(AWS::Billing::ServiceLevelAccountUsage), "supportEligibleSpendByService"

    define_shape_methods
  end

  class ListBillingViewSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The billing period to query. If you don't provide a time range, the
    # current billing period, which is the calendar month in UTC, is used.
    member time_range : AWS::Billing::BillingViewSegmentTimeRange, "timeRange"

    # The Amazon Resource Name (ARN) of the billing view to query. If you
    # don't provide an ARN, the request uses your `PRIMARY` billing view.
    # The billing view must be one of the following valid types:
    #
    # - `PRIMARY` - The billing view that contains all cost management data
    #   associated with an account.
    # - `BILLING_GROUP` - The billing view for an Billing Conductor billing
    #   group.
    # - `BILLING_TRANSFER` - The billing view for the billing data that a
    #   bill transfer account is financially responsible for.
    # - `BILLING_TRANSFER_SHOWBACK` - The billing view for billing data
    #   configured for showback or chargeback purposes.
    #
    # `CUSTOM` billing views aren't supported.
    #
    # In a billing transfer, the bill transfer account pays the bill of
    # another organization, the bill source. The bill transfer account reads
    # the bill source's segments from its own `BILLING_TRANSFER` and
    # `BILLING_TRANSFER_SHOWBACK` views. It can't read the bill source's
    # `PRIMARY` view.
    member arn : ::String, "arn"

    # The number of entries a paginated response contains. Valid values
    # range from 1 to 100. The default is 100.
    member max_results : ::Int32, "maxResults"

    # The pagination token that is used on subsequent calls to list billing
    # view segments.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBillingViewSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of billing view segments. Each segment covers a portion of the
    # requested time period. The response omits hidden segments, so the
    # segments it returns might not cover the entire requested time period.
    member items : ::Array(AWS::Billing::BillingViewSegmentsListElement), "items", required: true

    # The pagination token that is used on subsequent calls to list billing
    # view segments.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBillingViewsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time range for the billing views listed. `PRIMARY` billing view is
    # always listed. `BILLING_GROUP` billing views are listed for time
    # ranges when the associated billing group resource in Billing Conductor
    # is active. The time range must be within one calendar month.
    member active_time_range : AWS::Billing::ActiveTimeRange, "activeTimeRange"

    # The Amazon Resource Name (ARN) that can be used to uniquely identify
    # the billing view.
    member arns : ::Array(::String), "arns"

    # The type of billing view.
    member billing_view_types : ::Array((AWS::Billing::BillingViewType | ::String)), "billingViewTypes", converter: ::JSON::ArrayConverter(AWS::Billing::Converters::BillingViewType)

    # Filters the list of billing views by name. You can specify search
    # criteria to match billing view names based on the search option
    # provided.
    member names : ::Array(AWS::Billing::StringSearch), "names"

    # The list of owners of the billing view.
    member owner_account_id : ::String, "ownerAccountId"

    # Filters the results to include only billing views that use the
    # specified account as a source.
    member source_account_id : ::String, "sourceAccountId"

    # The maximum number of billing views to retrieve. Default is 100.
    member max_results : ::Int32, "maxResults"

    # The pagination token that is used on subsequent calls to list billing
    # views.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBillingViewsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `BillingViewListElement` retrieved.
    member billing_views : ::Array(AWS::Billing::BillingViewListElement), "billingViews", required: true

    # The pagination token to use on subsequent calls to list billing views.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " billing_views="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the billing month and optional filters used to retrieve
  # Business Support charges broken down by linked account.
  class ListBusinessSupportAccountChargesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The billing month to retrieve Business Support charges for, in YYYY-MM
    # format. You can request the current month (charges will be estimated)
    # or a past month (charges will be finalized).
    member billing_month : ::String, "billingMonth", required: true

    # The linked account ID to filter results to a specific account. If you
    # don't specify a value, the response includes charges for all linked
    # accounts.
    member account_id : ::String, "accountId"

    # The maximum number of results to return per page. Default is 100.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains the Business Support charges broken down by linked account for
  # the specified billing month, along with account and spend totals.
  class ListBusinessSupportAccountChargesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The billing month for the returned charges, in YYYY-MM format.
    member billing_month : ::String, "billingMonth", required: true

    # **Required.**
    # Specifies whether the Support charge amount is estimated. When false,
    # the charge amount is finalized.
    member is_estimated : ::Bool, "isEstimated", required: true

    # **Required.**
    # The total Business Support charge amount for all accounts in the
    # billing month.
    member total_support_charge : ::String, "totalSupportCharge", required: true

    # **Required.**
    # The total Support-eligible spend from all accounts in the billing
    # month. This includes eligible spend from usage of Amazon Web Services.
    member total_support_eligible_spend : ::String, "totalSupportEligibleSpend", required: true

    # **Required.**
    # The total number of linked accounts with Business Support charges in
    # the billing month.
    member account_count : ::Int32, "accountCount", required: true

    # **Required.**
    # The list of Business Support charges per linked account.
    member account_charges : ::Array(AWS::Billing::BusinessSupportAccountCharge), "accountCharges", required: true

    # The pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains the optional filters used to retrieve the history of Business
  # Support subscription contracts across accounts.
  class ListBusinessSupportSubscriptionHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The billing month to retrieve subscription contracts for, in YYYY-MM
    # format. If you don't specify a value, defaults to the current month.
    member billing_month : ::String, "billingMonth"

    # The account ID to filter results to a specific account. If you don't
    # specify a value, the response includes subscription history for all
    # accounts.
    member account_id : ::String, "accountId"

    # The start date to filter subscription contracts from.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter

    # The end date to filter subscription contracts to.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of results to return per page. Default is 100.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Contains the list of Business Support subscription contracts that match
  # the request filters.
  class ListBusinessSupportSubscriptionHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Business Support subscription contracts.
    member subscription_contracts : ::Array(AWS::Billing::BusinessSupportSubscriptionContract), "subscriptionContracts", required: true

    # The pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListContractsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    # The maximum number of contracts to return in a single call. Minimum
    # value of 1, maximum value of 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListContractsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of contracts that your Amazon Web Services account is an
    # eligible payer account of.
    member items : ::Array(AWS::Billing::ContractSummary), "items", required: true

    # The pagination token to use on subsequent calls to retrieve the next
    # set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListContractualInvestmentAttestationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contract whose attestations you
    # want to list.
    member contract_arn : ::String, "contractArn", required: true

    # The identifier of a specific investment summary to filter the
    # attestations by. If omitted, attestations for all investment summaries
    # in the contract are returned.
    member investment_summary_id : ::String, "investmentSummaryId"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    # The maximum number of attestations to return in a single call. Minimum
    # value of 1, maximum value of 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListContractualInvestmentAttestationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of investment attestations submitted under the contract.
    member items : ::Array(AWS::Billing::InvestmentAttestation), "items", required: true

    # The pagination token to use on subsequent calls to retrieve the next
    # set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListContractualInvestmentSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contract whose investment
    # summaries you want to list.
    member contract_arn : ::String, "contractArn", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    # The maximum number of investment summaries to return in a single call.
    # Minimum value of 1, maximum value of 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListContractualInvestmentSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of investment summaries under the contract. It includes the
    # investment name, maximum investment amount, and investment type. It
    # does not provide investment details. Use this to know if the contract
    # has investment terms and what type.
    member items : ::Array(AWS::Billing::InvestmentSummary), "items", required: true

    # The pagination token to use on subsequent calls to retrieve the next
    # set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListContractualInvestmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contract that contains the
    # investment summary.
    member contract_arn : ::String, "contractArn", required: true

    # **Required.**
    # The identifier of the investment summary whose investments you want to
    # list.
    member investment_summary_id : ::String, "investmentSummaryId", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    # The maximum number of investments to return in a single call. Minimum
    # value of 1, maximum value of 100.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListContractualInvestmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of investments for the investment summary.
    member items : ::Array(AWS::Billing::Investment::Type), "items", converter: AWS::Billing::Investment::JSONArrayConverter, required: true

    # The pagination token to use on subsequent calls to retrieve the next
    # set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request structure for ListEnterpriseSupportLinkedAccountCharges.
  class ListEnterpriseSupportLinkedAccountChargesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The billing month in YYYY-MM format. This must be a month in the past.
    member billing_month : ::String, "billingMonth", required: true

    # The linked account ID to filter results to a specific account. If you
    # don't specify a value, the response includes charges for all linked
    # accounts.
    member account_id : ::String, "accountId"

    # The maximum number of results to return per page. Default is 100.
    member max_results : ::Int32, "maxResults"

    # The pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The response structure for ListEnterpriseSupportLinkedAccountCharges.
  class ListEnterpriseSupportLinkedAccountChargesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Enterprise Support charges per linked account.
    member linked_account : ::Array(AWS::Billing::LinkedAccountCharge), "linkedAccount", required: true

    # The pagination token for the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSourceViewsForBillingViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that can be used to uniquely identify
    # the billing view.
    member arn : ::String, "arn", required: true

    # The number of entries a paginated response contains.
    member max_results : ::Int32, "maxResults"

    # The pagination token that is used on subsequent calls to list billing
    # views.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSourceViewsForBillingViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of billing views used as the data source for the custom billing
    # view.
    member source_views : ::Array(::String), "sourceViews", required: true

    # The pagination token that is used on subsequent calls to list billing
    # views.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tag key value pairs that are associated with the resource.
    member resource_tags : ::Array(AWS::Billing::ResourceTag), "resourceTags"

    define_shape_methods
  end

  # An investment with a fixed value that is disbursed on a schedule. This
  # corresponds to the `MILESTONE_BASED` investment type.
  class MilestoneBasedInvestment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the investment, as returned by
    # `ListContractualInvestments`. This value is 1–36 characters.
    member investment_id : ::String, "investmentId", required: true

    # **Required.**
    # The total value of the investment, including its currency and amount.
    member investment_value : AWS::Billing::Amount, "investmentValue", required: true

    # **Required.**
    # The date on which the investment is disbursed to the investment
    # accounts.
    member investment_disbursed_at : ::Time, "investmentDisbursedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The type of an investment multiplier. A value of `PERCENTAGE` applies a
  # percentage of a value, expressed as a decimal string. A value of
  # `CURRENCY_AMOUNT` applies a currency amount per unit of attestation
  # input.
  ::AWS::Core.define_aws_enum(::AWS::Billing::MultiplierType, MultiplierType,
    {Percentage, "PERCENTAGE", ""},
    {CurrencyAmount, "CURRENCY_AMOUNT", ""},
  )

  # An investment that is awarded upon completion of a defined outcome. This
  # corresponds to the `OUTCOME_BASED` investment type and is claimed
  # through `CreateContractualInvestmentAttestation`.
  class OutcomeBasedInvestment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the investment, as returned by
    # `ListContractualInvestments`. This value is 1–36 characters.
    member investment_id : ::String, "investmentId", required: true

    # **Required.**
    # The description of what must be completed to attest the outcome. This
    # value is 1–2048 characters.
    member outcome_description : ::String, "outcomeDescription", required: true

    # **Required.**
    # The time window, expressed as an interval with inclusive start and end
    # dates, during which outcomes can be attested to.
    member attestation_window : AWS::Billing::Interval, "attestationWindow", required: true

    # **Required.**
    # The total value already disbursed against the investment. This value
    # can be distributed among the investment accounts distribution.
    member disbursed_value : AWS::Billing::Amount, "disbursedValue", required: true

    # The restrictions that cap the value that can be disbursed for the
    # investment. The list contains at most 10 restrictions.
    member investment_restrictions : ::Array(AWS::Billing::InvestmentRestriction), "investmentRestrictions"

    # The multipliers used to compute the investment value from the
    # attestation input. The list contains at most 200 multipliers.
    # Multipliers are derived from the terms of the private pricing
    # contract.
    member investment_multipliers : ::Array(AWS::Billing::InvestmentMultiplier), "investmentMultipliers"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Billing::PreferenceValue, PreferenceValue,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # A pricing plan for Enterprise Support billing.
  class PricingPlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pricing tiers within this plan.
    member tiers : ::Array(AWS::Billing::PricingPlanTier), "tiers", required: true

    # The unique identifier for the pricing plan.
    member pricing_plan_id : ::String, "pricingPlanId"

    # The name of the pricing plan.
    member name : ::String, "name"

    # A description of the pricing plan.
    member description : ::String, "description"

    # The start date of the pricing plan.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter

    # The end date of the pricing plan.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter

    # The discount percentage applied by this pricing plan.
    member plan_discount_percent : ::String, "planDiscountPercent"

    # Whether the discount applies to the minimum Support charge.
    member discount_applies_to_minimum_charge : ::Bool, "discountAppliesToMinimumCharge"

    # The minimum Support charge amount for this pricing plan.
    member minimum_charge : ::String, "minimumCharge"

    # Whether the pricing plan uses tiered pricing.
    member tiered : ::String, "tiered"

    define_shape_methods
  end

  # A tier within an Enterprise Support pricing plan.
  class PricingPlanTier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The minimum spend threshold for this tier.
    member tier_minimum : ::String, "tierMinimum", required: true

    # **Required.**
    # The base charge for this tier.
    member base_charge : ::String, "baseCharge", required: true

    # **Required.**
    # The additional percentage applied to aggregate charges in this tier.
    member additional_percentage_of_aggregate_charges : ::String, "additionalPercentageOfAggregateCharges", required: true

    # **Required.**
    # The adjustment applied to aggregate charges.
    member aggregate_charges_adjustment : ::String, "aggregateChargesAdjustment", required: true

    # **Required.**
    # Whether the tier charges are calculated incrementally.
    member incremental : ::Bool, "incremental", required: true

    # The maximum spend threshold for this tier.
    member tier_maximum : ::String, "tierMaximum"

    # The increment amount for incremental tier calculations.
    member increment : ::String, "increment"

    # The charge per increment.
    member increment_charge : ::String, "incrementCharge"

    define_shape_methods
  end

  # The details of a private pricing addendum contract.
  class PrivatePricingAddendum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the private pricing addendum.
    member contract_arn : ::String, "contractArn", required: true

    # **Required.**
    # The contract term period of the private pricing addendum, expressed as
    # an interval with an inclusive start date and an inclusive end date.
    member contract_term : AWS::Billing::Interval, "contractTerm", required: true

    # **Required.**
    # The payer accounts that are eligible under the private pricing
    # addendum. The list contains at most 100 account IDs.
    member eligible_payer_accounts : ::Array(::String), "eligiblePayerAccounts", required: true

    # **Required.**
    # The accounts that are eligible to receive investments under the
    # private pricing addendum. An `InvestmentDistribution` must target one
    # of these accounts. The list contains at most 100 account IDs.
    member investment_accounts : ::Array(::String), "investmentAccounts", required: true

    # **Required.**
    # The legal entities on the private pricing addendum. The list contains
    # at most 10 legal entities.
    member legal_entities : ::Array(AWS::Billing::LegalEntity), "legalEntities", required: true

    # The restrictions that limit the self-service actions you can take on
    # the private pricing addendum. An empty or absent value indicates that
    # no restrictions apply. The list contains at most 10 restrictions.
    member contract_restrictions : ::Array((AWS::Billing::ContractRestriction | ::String)), "contractRestrictions", converter: ::JSON::ArrayConverter(AWS::Billing::Converters::ContractRestriction)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contract_arn="
      @contract_arn.inspect(io)
      io << ", contract_term="
      @contract_term.inspect(io)
      io << ", eligible_payer_accounts="
      @eligible_payer_accounts.inspect(io)
      io << ", investment_accounts="
      @investment_accounts.inspect(io)
      io << ", legal_entities="
      io << "[REDACTED]"
      io << ", contract_restrictions="
      @contract_restrictions.inspect(io)
      io << ">"
    end
  end

  class RedeemCreditsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The promotional credit code to redeem.
    member promo_code : ::String, "promoCode", required: true

    define_shape_methods
  end

  class RedeemCreditsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Value is a list of resource IDs that were not found.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Value is the type of resource that was not found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The specified ARN in the request doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The tag structure that contains a tag key and value.
  class ResourceTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key that's associated with the tag.
    member key : ::String, "key", required: true

    # The value that's associated with the tag.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Billing::SearchOption, SearchOption,
    {StartsWith, "STARTS_WITH", ""},
  )

  # Service-level usage details by account.
  class ServiceLevelAccountUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service code for which to return Support-eligible spend data.
    member service_code : ::String, "serviceCode"

    # The total support-eligible spend for the service.
    member total_support_eligible_spend : ::String, "totalSupportEligibleSpend"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The ID of the resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # The type of Amazon Web Services resource.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # The container for the `serviceCode`.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # The container for the `quotaCode`.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # You've reached the limit of resources you can create, or exceeded the
  # size of an individual resource.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class SplitCreditRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the credit to split.
    member credit_id : ::String, "creditId", required: true

    # **Required.**
    # The new credits to create, one for each portion, in the order listed.
    member portions : ::Array(AWS::Billing::SplitPortion), "portions", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a
    # successful request with the same client token and parameters, the
    # retry completes without performing any further actions. If you reuse a
    # client token with different parameters, the request fails with a
    # `ValidationException`.
    member client_token : ::String, "clientToken"

    # Specifies whether to validate the request and return the result
    # without changing any credit.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class SplitCreditResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the credit that was split.
    member parent_credit_id : ::String, "parentCreditId", required: true

    # **Required.**
    # The new credits, in the order of the requested portions.
    member child_credits : ::Array(AWS::Billing::ChildCredit), "childCredits", required: true

    # **Required.**
    # Specifies whether the request was a dry run. If `true`, the operation
    # didn't change any credit.
    member dry_run : ::Bool, "dryRun", required: true

    define_shape_methods
  end

  # One new credit to create from a split.
  class SplitPortion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount of the new credit, in the currency of the credit that you
    # split. The amount must be at least 100.00 in that currency. For
    # example, if the credit is in USD, the amount must be at least USD
    # $100.00.
    member amount : ::String, "amount", required: true

    # The description of the new credit. If you omit it, the new credit gets
    # the original credit's description followed by its position in the
    # request, for example `MAP credit - 1/3`. If you split that credit
    # again, the name extends, for example `MAP credit - 1/3 - 2/2`. A
    # generated name is at most 93 characters. If it would be longer, the
    # name keeps only the beginning of the original description.
    member description : ::String, "description"

    define_shape_methods
  end

  # A structure that defines how to search for string values. You can
  # specify a search option and the value to search for.
  class StringSearch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of search operation to perform on the string value.
    # Determines how the search value is matched against the target field.
    member search_option : (AWS::Billing::SearchOption | ::String), "searchOption", converter: AWS::Billing::Converters::SearchOption, required: true

    # **Required.**
    # The string value to use in the search operation. This value is
    # compared against the target field using the specified search option.
    member search_value : ::String, "searchValue", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of tag key value pairs that are associated with the resource.
    member resource_tags : ::Array(AWS::Billing::ResourceTag), "resourceTags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The values that are available for a tag.
  class TagValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key for the tag.
    member key : ::String, "key", required: true

    # **Required.**
    # The specific value of the tag.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Specifies a time range with inclusive begin and end dates.
  class TimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The inclusive start date of the time range.
    member begin_date_inclusive : ::Time, "beginDateInclusive", converter: AWS::JSON::EpochSecondsConverter

    # The inclusive end date of the time range.
    member end_date_inclusive : ::Time, "endDateInclusive", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class TransferCreditRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the credit to transfer.
    member credit_id : ::String, "creditId", required: true

    # **Required.**
    # The Amazon Web Services account ID that becomes the owner of the
    # credit. The account must be in your consolidated billing family and
    # must not be the current owner.
    member destination_account_id : ::String, "destinationAccountId", required: true

    # A unique, case-sensitive identifier that you provide to ensure that
    # the operation completes no more than one time. If you retry a
    # successful request with the same client token and parameters, the
    # retry completes without performing any further actions. If you reuse a
    # client token with different parameters, the request fails with a
    # `ValidationException`.
    member client_token : ::String, "clientToken"

    # Specifies whether to validate the request and return the result
    # without changing the credit.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class TransferCreditResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the transferred credit. The credit keeps this ID.
    member source_credit_id : ::String, "sourceCreditId", required: true

    # **Required.**
    # The Amazon Web Services account ID that owns the credit after the
    # transfer.
    member destination_account_id : ::String, "destinationAccountId", required: true

    # **Required.**
    # The available balance of the credit, which is its remaining balance
    # minus any amount reserved for a bill that isn't finalized.
    member amount : ::String, "amount", required: true

    # **Required.**
    # Specifies whether the request was a dry run. If `true`, the operation
    # didn't change the credit.
    member dry_run : ::Bool, "dryRun", required: true

    # Always the same as `sourceCreditId`, because a transfer moves the
    # credit and creates no new one. A dry run omits this field.
    member new_credit_id : ::String, "newCreditId"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of tag key value pairs that are associated with the resource.
    member resource_tag_keys : ::Array(::String), "resourceTagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateBillingPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The feature to update. Valid values: `BILLING_ALERTS`, `RI_SHARING`,
    # `CREDIT_SHARING`, `CREDIT_LEVEL_SHARING`, `CREDIT_PREFERENCE_OPTIONS`,
    # `BENEFIT_LEVEL_SHARING`. The history features (`RI_SHARING_HISTORY`
    # and `CREDIT_SHARING_HISTORY`) are read-only and cannot be updated.
    member feature : (AWS::Billing::BillingFeature | ::String), "feature", converter: AWS::Billing::Converters::BillingFeature, required: true

    # **Required.**
    # Key/value pairs to apply. All keys in a single request must be valid
    # for the specified `feature` and must not be duplicated. For
    # `CREDIT_PREFERENCE_OPTIONS`, all keys must reference the same
    # `creditId`.
    #
    # For `BENEFIT_LEVEL_SHARING`, all keys must reference the same Reserved
    # Instance or Savings Plan. To share it with the accounts in one Cost
    # Category rule, send these three keys with the value `ENABLED`:
    #
    # - `benefit/{ri|sp}/{benefitId}/sharing/costCategoryArn/{costCategoryArn}`
    # - `benefit/{ri|sp}/{benefitId}/sharing/ruleName/{ruleName}`
    # - `benefit/{ri|sp}/{benefitId}/sharing/mode/{prioritized|restricted}`
    #
    # With `prioritized`, any benefit that the rule's accounts don't use
    # goes to the rest of your consolidated billing family, following your
    # family sharing settings. With `restricted`, only the owner and the
    # rule's accounts receive it. The Cost Category must belong to your
    # account. To stop sharing, send the same three keys with the value
    # `DISABLED`.
    #
    # For `RI_SHARING` and `CREDIT_SHARING`, you can share benefits by
    # account group. Each rule in a Cost Category is one group. Send exactly
    # one of these group keys with the value `ENABLED`:
    #
    # - `open-sharing` - Share across the whole consolidated billing family,
    #   with no groups.
    # - `costcategory-prioritized/{costCategoryArn}` - Share within each
    #   group first, then with the rest of the family.
    # - `costcategory-restricted/{costCategoryArn}` - An account in a group
    #   shares only with accounts in the same group.
    #
    # For `RI_SHARING`, the `costcategory-` keys use a Cost Category that
    # supports the `billing:rispgroupsharing` resource type. To use a Cost
    # Category that supports the `billing:benefitgroupsharing` resource
    # type, use the `benefitgroup-prioritized/` or
    # `benefitgroup-restricted/` prefix instead. For `CREDIT_SHARING`, the
    # Cost Category must support the `billing:benefitgroupsharing` resource
    # type. The Cost Category must belong to your account.
    # `GetBillingPreferences` returns the group key that is in effect.
    member billing_preferences_per_key : ::Array(AWS::Billing::BillingPreferenceForKey), "billingPreferencesPerKey", required: true

    define_shape_methods
  end

  class UpdateBillingPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateBillingViewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that can be used to uniquely identify
    # the billing view.
    member arn : ::String, "arn", required: true

    # The name of the billing view.
    member name : ::String, "name"

    # The description of the billing view.
    member description : ::String, "description"

    # See
    # [Expression](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_billing_Expression.html).
    # Billing view only supports `LINKED_ACCOUNT`, `Tags`, and
    # `CostCategories`.
    member data_filter_expression : AWS::Billing::Expression, "dataFilterExpression"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", data_filter_expression="
      @data_filter_expression.inspect(io)
      io << ">"
    end
  end

  class UpdateBillingViewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that can be used to uniquely identify
    # the billing view.
    member arn : ::String, "arn", required: true

    # The time when the billing view was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The input fails to satisfy the constraints specified by an Amazon Web
    # Services service.
    member reason : (AWS::Billing::ValidationExceptionReason | ::String), "reason", converter: AWS::Billing::Converters::ValidationExceptionReason

    # The input fails to satisfy the constraints specified by an Amazon Web
    # Services service.
    member field_list : ::Array(AWS::Billing::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The field's information of a request that resulted in an exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field.
    member name : ::String, "name", required: true

    # **Required.**
    # The message describing why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Billing::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )
end
