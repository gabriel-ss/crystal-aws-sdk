require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AppMonetization
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Human-readable description of the access-denied condition.
    member message : ::String, "message"

    define_shape_methods
  end

  # The caller does not have sufficient permission to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Whether a payment registration can take a further app, and if not, why.
  # A registration with no app bound can always take its first one whatever
  # this value; it governs the second and later apps.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::AdditionalAppEligibility, AdditionalAppEligibility,
    {Eligible, "ELIGIBLE", "The registration can be shared with more apps."},
    {OnboardingIncomplete, "ONBOARDING_INCOMPLETE", "Onboarding has not completed (status PENDING)."},
    {IdentityPending, "IDENTITY_PENDING", "The registration can't be shared with more apps yet. Try again later."},
    {RegistrationFailed, "REGISTRATION_FAILED", "Onboarding failed (status FAILED). No other app can be bound to this\nregistration."},
  )

  # Aggregation function applied when computing a metric.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::AggregationFunction, AggregationFunction,
    {Sum, "SUM", "Sum the values of functionField across matching events."},
    {Count, "COUNT", "Count matching events."},
    {Max, "MAX", "Take the maximum value of functionField across matching events."},
  )

  # What customers could use instead of the app. Comparables that agree,
  # with `costs.source` LIVE or ACTUALS, are needed for HIGH confidence;
  # MEDIUM needs none.
  class AlternativeInputs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The developer's explicit answer to whether comparable apps' public
    # prices may be used. Required when `comparables` is sent. Absent
    # otherwise: OPTED_OUT. Never inferred as OPTED_IN.
    member comparables_opt_in : (AWS::AppMonetization::ComparablesOptIn | ::String), "comparablesOptIn", converter: AWS::AppMonetization::Converters::ComparablesOptIn

    # Comparable apps, each read from its public pricing page, used only
    # when `comparablesOptIn` is OPTED_IN. Each usable one becomes an
    # alternative customers weigh against the app. At most 5 are used, best
    # quality first; the rest, and any that cannot be used, are returned in
    # `alternatives.comparablesDropped` with the reason. With OPTED_OUT they
    # are still validated, but not used and not listed there. Absent: no
    # comparables.
    member comparables : ::Array(AWS::AppMonetization::Comparable), "comparables"

    # What customers do today without any product, such as doing the task by
    # hand. Each one is an alternative customers weigh against the app, at
    # its `monthlyCost`. These are not products, so they need no
    # `comparablesOptIn`. Absent: none.
    member outside_options : ::Array(AWS::AppMonetization::OutsideOption), "outsideOptions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comparables_opt_in="
      @comparables_opt_in.inspect(io)
      io << ", comparables="
      io << "[REDACTED]"
      io << ", outside_options="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Which comparable apps were used and which were not.
  class AlternativesOutcome
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Names of the comparable apps whose prices were used.
    member comparables_used : ::Array(::String), "comparablesUsed", required: true

    # **Required.**
    # Comparable apps that were not used, with the reason.
    member comparables_dropped : ::Array(AWS::AppMonetization::DroppedComparable), "comparablesDropped", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " comparables_used="
      io << "[REDACTED]"
      io << ", comparables_dropped="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A monetizable application. Apps are the top-level resource that own
  # plans, metrics, subscriptions, and usage data.
  class App
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-assigned identifier for the app.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # A human-readable display name for the app.
    member name : ::String, "name", required: true

    # **Required.**
    # The lifecycle status of the app.
    member status : (AWS::AppMonetization::AppStatus | ::String), "status", converter: AWS::AppMonetization::Converters::AppStatus, required: true

    # A longer description of what the app does.
    member description : ::String, "description"

    # The time the app was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The resource ARN of this app.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # An app's seller payment and tax registration, including onboarding
  # status and the seller's legal, tax, and contact details. The seller
  # profile fields are personally identifiable information.
  class AppPaymentRegistration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app this registration belongs to.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The onboarding status of the payment registration for this app
    # (ACTIVE, PENDING, or FAILED).
    member status : (AWS::AppMonetization::AppPaymentRegistrationStatus | ::String), "status", converter: AWS::AppMonetization::Converters::AppPaymentRegistrationStatus, required: true

    # The payment registration the app is bound to. Pass it to
    # UpdateAppPaymentRegistration on another app to bind that app to the
    # same registration. Absent if the app uses a payment registration
    # created before registrations could be shared.
    member payment_registration_id : ::String, "paymentRegistrationId"

    # The onboarding status of this app's payment registration. It has the
    # same value as `status`. Present exactly when `paymentRegistrationId`
    # is.
    member payment_registration_status : (AWS::AppMonetization::PaymentRegistrationStatus | ::String), "paymentRegistrationStatus", converter: AWS::AppMonetization::Converters::PaymentRegistrationStatus

    # Whether a further app may bind to the app's payment registration, and
    # if not, why. Present exactly when paymentRegistrationId is.
    member additional_app_eligibility : (AWS::AppMonetization::AdditionalAppEligibility | ::String), "additionalAppEligibility", converter: AWS::AppMonetization::Converters::AdditionalAppEligibility

    # The seller's registered legal name.
    member legal_name : ::String, "legalName"

    # The seller's postal address.
    member developer_address : AWS::AppMonetization::DeveloperAddress, "developerAddress"

    # The seller's tax registration number (for example, VAT, GST, or EIN).
    member tax_registration_number : ::String, "taxRegistrationNumber"

    # Whether the seller registered as an individual or a registered
    # business.
    member business_type : (AWS::AppMonetization::BusinessType | ::String), "businessType", converter: AWS::AppMonetization::Converters::BusinessType

    # The seller's primary contact email, read from the seller profile.
    member email : ::String, "email"

    # The seller's support email address, displayed in the invoice footer.
    member support_email : ::String, "supportEmail"

    # Customer-facing name (doing-business-as) shown to buyers on invoices,
    # read from the seller profile.
    member display_name : ::String, "displayName"

    # Customer-facing support phone number, read from the seller profile.
    member support_phone : ::String, "supportPhone"

    # The jurisdictions where the seller is registered to collect tax.
    member tax_registrations : ::Array(AWS::AppMonetization::TaxRegistration), "taxRegistrations"

    # The time the payment registration was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the payment registration was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", payment_registration_id="
      @payment_registration_id.inspect(io)
      io << ", payment_registration_status="
      @payment_registration_status.inspect(io)
      io << ", additional_app_eligibility="
      @additional_app_eligibility.inspect(io)
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", developer_address="
      io << "[REDACTED]"
      io << ", tax_registration_number="
      io << "[REDACTED]"
      io << ", business_type="
      @business_type.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", support_email="
      io << "[REDACTED]"
      io << ", display_name="
      io << "[REDACTED]"
      io << ", support_phone="
      io << "[REDACTED]"
      io << ", tax_registrations="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Onboarding status of an app's payment registration.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::AppPaymentRegistrationStatus, AppPaymentRegistrationStatus,
    {Active, "ACTIVE", "Onboarding completed; the registration can collect payments."},
    {Pending, "PENDING", "Onboarding has not yet completed."},
    {Failed, "FAILED", "Onboarding failed; the registration cannot collect payments."},
  )

  # A flat metric grant on a plan: a free allowance plus an optional overage
  # policy for usage beyond it. The flat arm of AppQuotaConfig.
  class AppQuota
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The free allowance included with the plan for this metric.
    member included_quantity : ::Int64, "includedQuantity", required: true

    # How usage beyond the included allowance is handled.
    member overage_policy : (AWS::AppMonetization::OveragePolicy | ::String), "overagePolicy", converter: AWS::AppMonetization::Converters::OveragePolicy

    # The per-unit price charged for usage beyond the included allowance
    # under a fixed overage policy.
    member overage_price : AWS::AppMonetization::Price, "overagePrice"

    # The tiered overage schedule applied to usage beyond the included
    # allowance under a tiered overage policy.
    member tiered_overage : AWS::AppMonetization::TieredOverage, "tieredOverage"

    # Usage at which further entitlement checks for this metric are denied,
    # in whole units per billing period, counting the included allowance.
    # Must be at least includedQuantity (equal is a hard stop at the
    # allowance) and is allowed only on a grant that charges past its
    # allowance. Checked at entitlement time against usage already recorded;
    # one allowed action's quantity is not clamped. Prepaid usage-pack units
    # sit outside it. One cap per billing period. Absent means no cap.
    member max_quantity : ::Int64, "maxQuantity"

    define_shape_methods
  end

  # How one metric is priced on a plan: exactly one of a flat grant or a
  # tiered-priced grant. Both arms carry the free allowance
  # (`includedQuantity`) with the same meaning.
  module AppQuotaConfig
    module Readers
      define_variant_readers(
        {as_flat, Variants::Flat, AWS::AppMonetization::AppQuota},
        {as_tiered, Variants::Tiered, AWS::AppMonetization::AppTieredQuota},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A flat grant: free allowance plus an optional overage policy.
      class Flat
        getter value : AWS::AppMonetization::AppQuota

        def initialize(@value : AWS::AppMonetization::AppQuota)
        end

        include Readers
        override_variant_reader(as_flat, AWS::AppMonetization::AppQuota)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMonetization::AppQuota.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A tiered-priced grant: free allowance plus a tier-ladder price
      # schedule.
      class Tiered
        getter value : AWS::AppMonetization::AppTieredQuota

        def initialize(@value : AWS::AppMonetization::AppTieredQuota)
        end

        include Readers
        override_variant_reader(as_tiered, AWS::AppMonetization::AppTieredQuota)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMonetization::AppTieredQuota.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Flat | Variants::Tiered | Unknown

    define_variant_factories(
      {flat, Flat, AWS::AppMonetization::AppQuota},
      {tiered, Tiered, AWS::AppMonetization::AppTieredQuota},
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
                 when "flat"   then Variants::Flat.new(pull)
                 when "tiered" then Variants::Tiered.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AppQuotaConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AppQuotaConfig",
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
              in Variants::Flat   then "flat"
              in Variants::Tiered then "tiered"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMonetization::AppQuotaConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::AppMonetization::AppQuotaConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMonetization::AppQuotaConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMonetization::AppQuotaConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMonetization::AppQuotaConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Lifecycle status of an app.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::AppStatus, AppStatus,
    {Active, "ACTIVE", "The app is active and usable."},
    {Deleted, "DELETED", "The app has been deleted."},
  )

  # A metric grant priced by a tiered schedule (the `tiered` arm of
  # `AppQuotaConfig`). The free allowance (`includedQuantity`) is set
  # separately from the price schedule and may be 0 (tier-priced from the
  # first charged unit). Carries no overage members: a tiered grant is
  # priced by its tiers, never by an overage policy. See TieredPrice.
  class AppTieredQuota
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The free allowance included with the plan for this metric. May be 0,
    # in which case the metric is tier-priced from the first charged unit.
    member included_quantity : ::Int64, "includedQuantity", required: true

    # **Required.**
    # The tiered price schedule applied to charged usage for this metric.
    member tiered_price : AWS::AppMonetization::TieredPrice, "tieredPrice", required: true

    # Usage at which further entitlement checks for this metric are denied,
    # in whole units per billing period, counting the included allowance.
    # Must be at least includedQuantity (equal is a hard stop at the
    # allowance) and is allowed only on a grant that charges past its
    # allowance. Checked at entitlement time against usage already recorded;
    # one allowed action's quantity is not clamped. Prepaid usage-pack units
    # sit outside it. One cap per billing period. Absent means no cap.
    member max_quantity : ::Int64, "maxQuantity"

    define_shape_methods
  end

  # Input for ArchiveMetric. This operation carries no scope selector:
  # metric authoring always addresses the live app. Metrics in the sandbox
  # are read-only through this API. Read them with GetMetric or ListMetrics
  # using scope=sandbox or stage=DRAFT.
  class ArchiveMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the metric to archive.
    member metric_id : ::String, "metricId", ignore_serialize: true, required: true, http: {location: :label, wire: "metricId"}

    define_shape_methods
  end

  # Output for ArchiveMetric. Echoes the archived metric's identifiers.
  class ArchiveMetricResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app the archived metric belonged to.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The ID of the archived metric.
    member metric_id : ::String, "metricId", required: true

    define_shape_methods
  end

  # Input for ArchivePlan. This operation carries no scope selector: plan
  # authoring always addresses the live app. Plans in the sandbox are
  # read-only through this API. Read them with GetPlan or ListPlans using
  # scope=sandbox or stage=DRAFT.
  class ArchivePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The identifier of the plan. We generate this value when you create the
    # plan. It is unique within the app and is never reused. Treat it as
    # opaque.
    member plan_id : ::String, "planId", ignore_serialize: true, required: true, http: {location: :label, wire: "planId"}

    define_shape_methods
  end

  # Output for ArchivePlan. Echoes the archived plan's identifiers.
  class ArchivePlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app the archived plan belonged to.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The server-generated identifier of the archived plan.
    member plan_id : ::String, "planId", required: true

    define_shape_methods
  end

  # One billable action: something a user does that costs money to serve and
  # can be charged for.
  class BillableAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Typical number of units one user consumes per month.
    member typical_monthly_usage : ::Float64, "typicalMonthlyUsage", converter: AWS::JSON::Float64Converter, required: true

    # Action name, used as the metric key in `plans`, `unitPrices` and
    # `creditPacks`. Unique within the request. Required when there is more
    # than one action. Absent with exactly one action: `usage`.
    member name : ::String, "name"

    # Unit the action is counted in, for example `lesson` or `report`.
    # Defaults to `name`.
    member unit : ::String, "unit"

    # Cost to serve one unit, in USD. Give it on every action or on none:
    # required when another action has `unitCost`, and when `costs.source`
    # is ACTUALS, LIVE or ESTIMATE. Absent on every action: cost to serve is
    # not checked (`costs.source` NONE). When any action's `unitCost` is 0,
    # `costs.source` is required.
    member unit_cost : ::Float64, "unitCost", converter: AWS::JSON::Float64Converter

    # Minutes one unit saves a customer compared with doing the task by
    # hand. Sets the value of one use, together with `hourlyRate` (required
    # with it): `minutesSaved` / 60 x `hourlyRate` x the value share that
    # `valueShare` describes. Give at most one of `minutesSaved`,
    # `moneySaved` and `valuePerUse` per action: a request that gives two on
    # the same action is rejected. Rejected with `valueKind` EXPERIENTIAL,
    # as are `moneySaved` and `valuePerUse`. Absent: this action's value, if
    # any, is `moneySaved` or `valuePerUse` (see `valuePerUse` for no
    # value).
    member minutes_saved : ::Float64, "minutesSaved", converter: AWS::JSON::Float64Converter

    # Money one use saves the buyer, in USD: what they would otherwise spend
    # on it (a service, a contractor, compute or paid staff time). The
    # server values one use at a share of it; the share is set server-side,
    # not an input (`valueShare` does not apply). Give at most one of
    # `minutesSaved`, `moneySaved` and `valuePerUse` per action: a request
    # that gives two on the same action is rejected. Use `valuePerUse` when
    # you have already worked out the dollar value of one use. Rejected with
    # `valueKind` EXPERIENTIAL. Absent: this action's value, if any, is
    # `minutesSaved` or `valuePerUse` (see `valuePerUse` for no value).
    member money_saved : ::Float64, "moneySaved", converter: AWS::JSON::Float64Converter

    # Value of one unit to a typical customer, in USD: the final dollar
    # value of one use (`valueShare` does not apply), for an action that
    # saves no time or money but has a dollar value (for example a lead
    # worth 2 USD). Give at most one of `minutesSaved`, `moneySaved` and
    # `valuePerUse` per action: a request that gives two on the same action
    # is rejected. One of them is required when another action has a value
    # basis (0 is allowed). When no action has a value basis and there is no
    # experiential estimate (see `valueKind`), the price is based on cost
    # (and comparables, if opted in, or `planOptions.publishedPrice`) and
    # the confidence is LOW. For an action whose value is the time it saves,
    # give `minutesSaved` instead; say how the figures were worked out in
    # `context.valueBasis`. Rejected with `valueKind` EXPERIENTIAL.
    member value_per_use : ::Float64, "valuePerUse", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " typical_monthly_usage="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", unit="
      io << "[REDACTED]"
      io << ", unit_cost="
      io << "[REDACTED]"
      io << ", minutes_saved="
      io << "[REDACTED]"
      io << ", money_saved="
      io << "[REDACTED]"
      io << ", value_per_use="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # How often a plan or subscription bills.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::BillingCycle, BillingCycle,
    {Monthly, "MONTHLY", "Charged every month."},
    {Annual, "ANNUAL", "Charged every year."},
    {OneTime, "ONE_TIME", "Charged once."},
  )

  # Cost to serve one payer at one modeled scale.
  class BreakEvenPoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Monthly cost to serve one payer, including the payer's share of fixed
    # cost and free users. Up to 4 decimal places.
    member cost_per_payer : AWS::AppMonetization::Price, "costPerPayer", required: true

    # **Required.**
    # Modeled number of payers, as a whole number.
    member payers : ::Float64, "payers", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Cost to serve one payer at the expected number of payers, at one tenth
  # and at ten times.
  class BreakEvenRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Cost to serve one payer at the expected number of payers.
    member expected : AWS::AppMonetization::BreakEvenPoint, "expected", required: true

    # **Required.**
    # Cost to serve one payer at one tenth the expected number of payers.
    member low : AWS::AppMonetization::BreakEvenPoint, "low", required: true

    # **Required.**
    # Cost to serve one payer at ten times the expected number of payers.
    member high : AWS::AppMonetization::BreakEvenPoint, "high", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " expected="
      io << "[REDACTED]"
      io << ", low="
      io << "[REDACTED]"
      io << ", high="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Whether a seller is an individual or a registered business.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::BusinessType, BusinessType,
    {Individual, "INDIVIDUAL", "An individual seller."},
    {RegisteredBusiness, "REGISTERED_BUSINESS", "A registered business entity."},
  )

  # Input for CancelSubscription.
  class CancelSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # An opaque identifier that you assign to an end user. Do not include
    # personally identifiable or otherwise sensitive data in this value.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # **Required.**
    # The subscription's current effective time, as returned by
    # GetSubscription, used as an optimistic-concurrency check. If
    # GetSubscription returns a pending change, pass
    # `pendingChange.effectiveAt`; otherwise pass
    # `subscription.effectiveAt`. This value does not choose when the
    # cancellation takes effect: a new cancellation takes effect at the end
    # of the current billing period, returned as `cancellationEffectiveAt`.
    # If the subscription's effective time has changed since you read it
    # (for example, because another plan change was made), the value no
    # longer matches and the request fails with ConflictException; call
    # GetSubscription again and retry with the new value. If the
    # subscription is already cancelled or a cancellation is already
    # scheduled, the request returns its current state and does not compare
    # this value.
    member effective_at : ::Time, "effectiveAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for CancelSubscription.
  class CancelSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The subscription as it stands after the cancellation is scheduled.
    member subscription : AWS::AppMonetization::Subscription, "subscription", required: true

    # **Required.**
    # The time when the cancellation takes effect, at the end of the current
    # billing period. The subscription remains active until this time.
    member cancellation_effective_at : ::Time, "cancellationEffectiveAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Replacement checkout drop-off rates, by pricing model: the share of
  # buyers who start a checkout but don't finish. Each member replaces the
  # service's benchmark for that pricing model.
  class CheckoutDropOff
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Share of buyers who start signing up for a Free plan but don't finish.
    # In [0, 1); 1 is rejected. Absent: the service's benchmark for that
    # pricing model.
    member free_plan : ::Float64, "freePlan", converter: AWS::JSON::Float64Converter

    # Share of buyers who start a checkout for a flat plan but don't finish.
    # In [0, 1); 1 is rejected. Absent: the service's benchmark for that
    # pricing model.
    member flat : ::Float64, "flat", converter: AWS::JSON::Float64Converter

    # Share of buyers who start a checkout for per-use pricing but don't
    # finish. In [0, 1); 1 is rejected. Absent: the service's benchmark for
    # that pricing model.
    member per_use : ::Float64, "perUse", converter: AWS::JSON::Float64Converter

    # Share of buyers who start a checkout for a tiered plan but don't
    # finish. In [0, 1); 1 is rejected. Absent: the service's benchmark for
    # that pricing model.
    member tiered : ::Float64, "tiered", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " free_plan="
      io << "[REDACTED]"
      io << ", flat="
      io << "[REDACTED]"
      io << ", per_use="
      io << "[REDACTED]"
      io << ", tiered="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A single line in a one-time purchase cart: the one-time price to buy and
  # how many units.
  class CheckoutItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the one-time price to buy.
    member one_time_price_id : ::String, "oneTimePriceId", required: true

    # The number of units of the one-time price to buy.
    member quantity : ::Int32, "quantity", default: 1

    define_shape_methods
  end

  # The outcome of a subscription checkout. Exactly one member is set.
  module CheckoutOutcome
    module Readers
      define_variant_readers(
        {as_payment_required, Variants::PaymentRequired, AWS::AppMonetization::CheckoutRedirect},
        {as_payment_not_required, Variants::PaymentNotRequired, AWS::AppMonetization::SubscriptionChange},
        {as_plan_selection_required, Variants::PlanSelectionRequired, AWS::AppMonetization::PlanSelectionRedirect},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The money must be collected (an upgrade with an amount due now, or a
      # paid target that needs a card captured). Redirect the buyer to
      # checkoutUrl.
      class PaymentRequired
        getter value : AWS::AppMonetization::CheckoutRedirect

        def initialize(@value : AWS::AppMonetization::CheckoutRedirect)
        end

        include Readers
        override_variant_reader(as_payment_required, AWS::AppMonetization::CheckoutRedirect)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMonetization::CheckoutRedirect.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The plan change needs no payment: a scheduled downgrade (effectiveAt
      # is the next period boundary) or a change applied immediately or a
      # no-op (effectiveAt is now).
      class PaymentNotRequired
        getter value : AWS::AppMonetization::SubscriptionChange

        def initialize(@value : AWS::AppMonetization::SubscriptionChange)
        end

        include Readers
        override_variant_reader(as_payment_not_required, AWS::AppMonetization::SubscriptionChange)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMonetization::SubscriptionChange.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The buyer must select a plan on the hosted pricing page at pricingUrl
      # before checkout can proceed, because no planId was supplied.
      class PlanSelectionRequired
        getter value : AWS::AppMonetization::PlanSelectionRedirect

        def initialize(@value : AWS::AppMonetization::PlanSelectionRedirect)
        end

        include Readers
        override_variant_reader(as_plan_selection_required, AWS::AppMonetization::PlanSelectionRedirect)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AppMonetization::PlanSelectionRedirect.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PaymentRequired | Variants::PaymentNotRequired | Variants::PlanSelectionRequired | Unknown

    define_variant_factories(
      {payment_required, PaymentRequired, AWS::AppMonetization::CheckoutRedirect},
      {payment_not_required, PaymentNotRequired, AWS::AppMonetization::SubscriptionChange},
      {plan_selection_required, PlanSelectionRequired, AWS::AppMonetization::PlanSelectionRedirect},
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
                 when "paymentRequired"       then Variants::PaymentRequired.new(pull)
                 when "paymentNotRequired"    then Variants::PaymentNotRequired.new(pull)
                 when "planSelectionRequired" then Variants::PlanSelectionRequired.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CheckoutOutcome",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CheckoutOutcome",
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
              in Variants::PaymentRequired       then "paymentRequired"
              in Variants::PaymentNotRequired    then "paymentNotRequired"
              in Variants::PlanSelectionRequired then "planSelectionRequired"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AppMonetization::CheckoutOutcome::Unknown"))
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
        pull.read_array { arr << ::AWS::AppMonetization::CheckoutOutcome.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AppMonetization::CheckoutOutcome.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AppMonetization::CheckoutOutcome.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AppMonetization::CheckoutOutcome.to_json(__v, json) } }
        end
      end
    end
  end

  # A hosted checkout the buyer must complete to pay for a plan.
  class CheckoutRedirect
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An absolute HTTP or HTTPS URL the buyer's browser is redirected to in
    # order to complete payment.
    member checkout_url : ::String, "checkoutUrl", required: true

    # **Required.**
    # The time when the checkout session expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A comparable app, read from its public pricing page. Give `quality` or
  # `features`: one of them is required.
  class Comparable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The public pricing page the price was read from.
    member url : ::String, "url", required: true

    # **Required.**
    # How the comparable charges.
    member mechanism : (AWS::AppMonetization::ComparableMechanism | ::String), "mechanism", converter: AWS::AppMonetization::Converters::ComparableMechanism, required: true

    # **Required.**
    # Its price: per month for PAID_SUB, per use for PER_REQUEST, 0 for
    # FREE_CAPPED and FREEMIUM, the one-time price for ONE_TIME. USD only:
    # another currencyCode is rejected.
    member price : AWS::AppMonetization::Price, "price", required: true

    # Short name of the comparable app. Absent: the host of `url`,
    # lowercased, without a leading `www.`; when two comparables get the
    # same name, the later ones get ` (2)`, ` (3)`.
    member name : ::String, "name"

    # Monthly usage cap of the free tier, for FREE_CAPPED and FREEMIUM. A
    # free tier without a cap is not used.
    member cap : ::Float64, "cap", converter: AWS::JSON::Float64Converter

    # For PAID_SUB: units of this app's billable action the plan includes
    # per month. With `overageRate`, a customer pays the plan price plus
    # overage at their own usage; without it, the plan stops at this
    # allowance. Absent: the plan price covers any usage.
    member included_units : ::Float64, "includedUnits", converter: AWS::JSON::Float64Converter

    # For PAID_SUB with `includedUnits`: price per unit past the allowance,
    # in USD. Absent: the plan stops at `includedUnits` (no overage).
    member overage_rate : ::Float64, "overageRate", converter: AWS::JSON::Float64Converter

    # How good it is compared with this app, where this app is 1.
    member quality : ::Float64, "quality", converter: AWS::JSON::Float64Converter

    # Its scores on the characteristics in `features`, instead of `quality`.
    # Required when `quality` is absent.
    member features : ::Hash(::String, ::Float64), "features", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url="
      io << "[REDACTED]"
      io << ", mechanism="
      io << "[REDACTED]"
      io << ", price="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", cap="
      io << "[REDACTED]"
      io << ", included_units="
      io << "[REDACTED]"
      io << ", overage_rate="
      io << "[REDACTED]"
      io << ", quality="
      io << "[REDACTED]"
      io << ", features="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # How a comparable app charges.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::ComparableMechanism, ComparableMechanism,
    {PaidSub, "PAID_SUB", "A paid monthly subscription."},
    {PerRequest, "PER_REQUEST", "A price per use."},
    {FreeCapped, "FREE_CAPPED", "A free tier with a monthly usage cap."},
    {Freemium, "FREEMIUM", "A free tier with paid plans above it, modeled by its free tier and cap."},
    {OneTime, "ONE_TIME", "A one-time purchase, compared as an equivalent monthly price."},
  )

  # The developer's answer to whether comparable apps' public prices may be
  # used.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::ComparablesOptIn, ComparablesOptIn,
    {OptedIn, "OPTED_IN", "The developer agreed: comparable apps' public prices may be used."},
    {OptedOut, "OPTED_OUT", "The developer declined: `alternatives.comparables` is not used."},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Human-readable description of the conflict.
    member message : ::String, "message"

    # Identifier of the resource in a conflicting state.
    member resource_id : ::String, "resourceId"

    # Type of the resource in a conflicting state.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource, such as a
  # duplicate identifier or a version mismatch. Retrieve the current state
  # of the resource and retry the request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The price that covers cost to serve at one margin.
  class CostCover
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The target margin this price covers.
    member margin : ::Float64, "margin", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Up to 4 decimal places.
    member price : AWS::AppMonetization::Price, "price", required: true

    define_shape_methods
  end

  # How the recommended price relates to cost to serve.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::CostCoverStatus, CostCoverStatus,
    {Modeled, "MODELED", "The modeled price covers cost to serve."},
    {Covered, "COVERED", "The modeled price did not cover cost to serve, so it was raised until it\ndid."},
    {Arithmetic, "ARITHMETIC", "No modeled price covers cost to serve. The price shown is the arithmetic\nbreak-even and the verdict is NOT_MONETIZABLE."},
    {NotChecked, "NOT_CHECKED", "Costs were not checked (`costs.status` NOT_CHECKED, verdict\nCOST_NOT_CHECKED), so nothing is said about covering cost to serve."},
  )

  # A cost total for a single value of the groupBy dimension.
  class CostGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the groupBy dimension for this row.
    member key : ::String, "key", required: true

    # **Required.**
    # The cost attributed to this group.
    member cost : ::String, "cost", required: true

    define_shape_methods
  end

  # Cost inputs beyond each action's `unitCost`. Couplings outside this
  # group: `margins` sets the lowest credit-pack and overage price per unit;
  # `fixedMonthlyCost` with `market.expectedUsers` sets the fixed cost per
  # payer; HIGH confidence needs `source` LIVE or ACTUALS plus comparables
  # in `alternatives` that agree.
  class CostInputs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Where the cost figures came from. Required when any
    # `actions[].unitCost` is 0. Absent: NONE when no action has `unitCost`,
    # ESTIMATE when every action has it. ACTUALS, LIVE and ESTIMATE need
    # `unitCost` on every action.
    member source : (AWS::AppMonetization::CostSource | ::String), "source", converter: AWS::AppMonetization::Converters::CostSource

    # Costs the developer knows exist but could not price, for example
    # `email provider`. Omitted: the costs count as complete but
    # unconfirmed, and the rendered text asks the developer to add any that
    # are missing. Empty (`[]`): the developer confirmed there are no other
    # costs. One or more items: the costs are incomplete, so `costs.status`
    # in the response is INCOMPLETE and the confidence is LOW, and the
    # rendered text names each item. With `source` NONE the items are only
    # shown.
    member unknown : ::Array(::String), "unknown"

    # Fixed monthly cost to run the app in USD, including non-AWS fixed
    # costs. Defaults to 0. It raises break-even (fixed cost per payer, with
    # `market.expectedUsers`), so it can change the verdict and the price.
    member fixed_monthly_cost : ::Float64, "fixedMonthlyCost", converter: AWS::JSON::Float64Converter

    # Margins the developer named, each in [0, 1). `costs.coverPrices` in
    # the response shows the price that covers cost to serve at each margin
    # above 0. The lowest margin also sets the lowest overage and
    # credit-pack price per unit; order does not matter. With no value basis
    # and no experiential estimate (see `valueKind`) the price is cost to
    # serve at the lowest margin; omitted means a default margin of 0,
    # labelled as a default, which prices at cost, the same as `[0]`.
    # Omitted, or only 0: `costs.coverPrices` in the response is empty.
    member margins : ::Array(::Float64), "margins", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source="
      @source.inspect(io)
      io << ", unknown="
      io << "[REDACTED]"
      io << ", fixed_monthly_cost="
      io << "[REDACTED]"
      io << ", margins="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # How the recommended price relates to cost to serve.
  class CostOutcome
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether the costs behind `verdict` and `costs.breakEven` are complete.
    member status : (AWS::AppMonetization::PlanRecommendationCostStatus | ::String), "status", converter: AWS::AppMonetization::Converters::PlanRecommendationCostStatus, required: true

    # **Required.**
    # Whether the recommended price covers cost to serve as modeled, was
    # raised to cover it, or could not cover it at any price.
    member cover_status : (AWS::AppMonetization::CostCoverStatus | ::String), "coverStatus", converter: AWS::AppMonetization::Converters::CostCoverStatus, required: true

    # **Required.**
    # The price that covers cost to serve at each margin above 0 in the
    # request's `costs.margins`. Reference only.
    member cover_prices : ::Array(AWS::AppMonetization::CostCover), "coverPrices", required: true

    # Cost to serve one payer at the expected number of payers, at one tenth
    # and at ten times.
    member break_even : AWS::AppMonetization::BreakEvenRange, "breakEven"

    # Share of revenue left after cost to serve at the recommended price and
    # expected scale, to 2 decimal places.
    member implied_margin : ::Float64, "impliedMargin", converter: AWS::JSON::Float64Converter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status="
      io << "[REDACTED]"
      io << ", cover_status="
      io << "[REDACTED]"
      io << ", cover_prices="
      io << "[REDACTED]"
      io << ", break_even="
      io << "[REDACTED]"
      io << ", implied_margin="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Where the cost figures in the request came from.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::CostSource, CostSource,
    {Actuals, "ACTUALS", "Billed actuals."},
    {Live, "LIVE", "Live measurements."},
    {Estimate, "ESTIMATE", "An estimate."},
    {None, "NONE", "No cost data. The price is a placeholder and the verdict is\nCOST_NOT_CHECKED."},
  )

  # Cost-tracking configuration sent on CreateApp or UpdateApp.
  class CostTrackingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of an IAM role that AWS App Monetization assumes in your
    # account to create and manage the AWS Data Exports export for this app.
    # The role must be in your account and partition, and its name (after
    # any path) must start with AppMonetizationCostTracking. You need
    # iam:PassRole on it. Its trust policy must allow
    # appmonetization.amazonaws.com to assume it, with conditions that pin
    # aws:SourceAccount to your account ID and aws:SourceArn to your
    # account's apps (arn:aws:appmonetization:::apps/*). The setup runs in
    # the background after the call returns, and cost data starts arriving
    # within 24-48 hours. Calling UpdateApp with a role again re-runs the
    # setup. A CreateApp retry with the same clientToken must carry the same
    # role: a different role, or a role added or dropped, fails with
    # IdempotencyConflictException.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # Specifies which infrastructure cost data a summary reflects.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::CostType, CostType,
    {Estimate, "ESTIMATE", "Modeled cost estimated from usage, before actual billing is available."},
    {Actual, "ACTUAL", "Actual billed cost."},
  )

  # Input for CreateAppPaymentRegistration. Carries the seller's legal, tax,
  # and contact details used to set up payment collection. Several fields
  # are personally identifiable.
  class CreateAppPaymentRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app being registered for payment.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # Your registered legal name.
    member legal_name : ::String, "legalName"

    # Your business address.
    member developer_address : AWS::AppMonetization::DeveloperAddress, "developerAddress"

    # Your tax registration number (for example, VAT, GST, or EIN).
    member tax_registration_number : ::String, "taxRegistrationNumber"

    # Whether the seller is an individual or a registered business.
    member business_type : (AWS::AppMonetization::BusinessType | ::String), "businessType", converter: AWS::AppMonetization::Converters::BusinessType

    # Your primary contact email for this registration, distinct from
    # supportEmail (the address shown to customers). If you omit it, AWS App
    # Monetization uses supportEmail.
    member email : ::String, "email"

    # Your support email address, displayed in the invoice footer.
    member support_email : ::String, "supportEmail"

    # Customer-facing name (doing-business-as) shown to buyers on invoices,
    # distinct from legalName.
    member display_name : ::String, "displayName"

    # Customer-facing support phone number shown to buyers on invoices.
    member support_phone : ::String, "supportPhone"

    # Logo printed on the seller's invoices: raw PNG or JPEG bytes, up to
    # 100 KiB. The image type is detected from the bytes. Write-only: the
    # logo is not returned by GetAppPaymentRegistration.
    member invoice_logo : ::Bytes, "invoiceLogo", converter: AWS::JSON::Base64Converter

    # The jurisdictions where the seller is registered to collect tax.
    member tax_registrations : ::Array(AWS::AppMonetization::TaxRegistration), "taxRegistrations"

    # **Required.**
    # The URL the seller's browser is redirected to after completing hosted
    # registration.
    member return_url : ::String, "returnUrl", required: true

    # **Required.**
    # The URL the seller's browser is redirected to if the hosted
    # registration session expires.
    member refresh_url : ::String, "refreshUrl", required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", developer_address="
      io << "[REDACTED]"
      io << ", tax_registration_number="
      io << "[REDACTED]"
      io << ", business_type="
      @business_type.inspect(io)
      io << ", email="
      io << "[REDACTED]"
      io << ", support_email="
      io << "[REDACTED]"
      io << ", display_name="
      io << "[REDACTED]"
      io << ", support_phone="
      io << "[REDACTED]"
      io << ", invoice_logo="
      io << "[REDACTED]"
      io << ", tax_registrations="
      io << "[REDACTED]"
      io << ", return_url="
      @return_url.inspect(io)
      io << ", refresh_url="
      @refresh_url.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ">"
    end
  end

  # Output for CreateAppPaymentRegistration.
  class CreateAppPaymentRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The hosted URL the seller opens to finish entering payment and tax
    # details.
    member registration_url : ::String, "registrationUrl", required: true

    # **Required.**
    # The time the registration URL expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Input for CreateApp.
  class CreateAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A human-readable display name for the app.
    member name : ::String, "name", required: true

    # A longer description of what the app does.
    member description : ::String, "description"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken"

    # Optional tags to add to the app when it is created. To add tags when
    # you create the app, you must also have permission for
    # appmonetization:TagResource.
    member tags : ::Hash(::String, ::String), "tags"

    # Optional cost-tracking configuration: the IAM role AWS App
    # Monetization uses to track this app's AWS costs. To pass a role, you
    # must have permission for iam:PassRole on it.
    member cost_tracking : AWS::AppMonetization::CostTrackingConfiguration, "costTracking"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for CreateApp.
  class CreateAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The created app, carrying its service-assigned appId and initial
    # status. On an idempotent replay with the same clientToken, this is the
    # app the original call created.
    member app : AWS::AppMonetization::App, "app", required: true

    define_shape_methods
  end

  # Input for CreateBillingPortalSession.
  class CreateBillingPortalSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the portal is for.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the end user the portal is for. Do not include personally
    # identifiable or otherwise sensitive data in this value.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # **Required.**
    # A URL in your app. A plan checkout started from the portal doesn't
    # redirect here: after payment, the buyer returns to the portal's My
    # subscription page. Bound into the session and reused for every
    # checkout the buyer launches from the portal.
    member return_url : ::String, "returnUrl", required: true

    # **Required.**
    # A URL in your app. A plan checkout started from the portal doesn't
    # redirect here: if the buyer cancels, they return to the portal's plans
    # page. Bound into the session alongside returnUrl.
    member refresh_url : ::String, "refreshUrl", required: true

    # The lifetime of the hosted session, in seconds, counted from this
    # call. Omit to use the service default. It does not set how long
    # billingPortalUrl works; see expiresAt.
    member session_duration_seconds : ::Int32, "sessionDurationSeconds"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for CreateBillingPortalSession.
  class CreateBillingPortalSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the billing portal page to redirect the end user's browser
    # to. The URL carries a short-lived session token or a single-use link
    # in its fragment. The link works once, until expiresAt or the end of
    # the session if sooner.
    member billing_portal_url : ::String, "billingPortalUrl", required: true

    # **Required.**
    # The time when the single-use link in `billingPortalUrl` expires, 10
    # minutes after it was created. After this time the URL no longer works
    # and you must create a new session.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The billing portal session token carried in the fragment of
    # billingPortalUrl. Absent when billingPortalUrl carries a single-use
    # link instead.
    member session_token : ::String, "sessionToken"

    # A short-lived token that authorizes updates to the buyer profile from
    # the billing portal. Returned only with sessionToken.
    member manage_token : ::String, "manageToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " billing_portal_url="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", session_token="
      io << "[REDACTED]"
      io << ", manage_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for CreateMetric. This operation carries no scope selector: metric
  # authoring always addresses the live app. The sandbox always runs the
  # live app's draft, so its metrics are read-only through this API. Read
  # them with GetMetric or ListMetrics using scope=sandbox or stage=DRAFT.
  class CreateMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the metric belongs to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # A human-readable display name for the metric (for example, `Riddles
    # Solved`).
    member name : ::String, "name", required: true

    # **Required.**
    # A description of what the metric measures.
    member description : ::String, "description", required: true

    # **Required.**
    # The event type this metric aggregates. Must match the eventType sent
    # on PutEvent.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # The unit of measure for the metric (for example, "requests" or
    # "tokens").
    member unit_name : ::String, "unitName", required: true

    # **Required.**
    # The aggregation definition: filters, aggregation function, grouping,
    # and period.
    member definition : AWS::AppMonetization::MetricDefinition, "definition", required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "clientToken"

    # Optional tags to add to the metric when it is created. Tagging on
    # create also requires permission for appmonetization:TagResource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for CreateMetric.
  class CreateMetricResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The newly created metric, in the app's draft. It goes live on the next
    # app-level PublishDraft.
    member metric : AWS::AppMonetization::Metric, "metric", required: true

    define_shape_methods
  end

  # Input for CreateOneTimeCheckoutSession.
  class CreateOneTimeCheckoutSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the purchase is for.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the end user making the purchase. Do not include personally
    # identifiable or otherwise sensitive data in this value.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # **Required.**
    # The purchasables to buy. Each line is a usage pack or add-on and the
    # number of units to buy.
    member items : ::Array(AWS::AppMonetization::CheckoutItem), "items", required: true

    # **Required.**
    # The URL the buyer's browser is sent to after they complete payment at
    # checkout (the checkout page's success-redirect target). A one-time
    # purchase always requires payment, so there is no cancel-redirect field
    # on this operation.
    member return_url : ::String, "returnUrl", required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for CreateOneTimeCheckoutSession. A one-time purchase always
  # requires payment, so the response always carries a checkout URL.
  class CreateOneTimeCheckoutSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An absolute HTTP or HTTPS URL the buyer's browser is redirected to in
    # order to complete payment.
    member checkout_url : ::String, "checkoutUrl", required: true

    # **Required.**
    # The time when the checkout session expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The ID of the created checkout session.
    member checkout_session_id : ::String, "checkoutSessionId", required: true

    define_shape_methods
  end

  # Input for CreateOneTimePrice.
  class CreateOneTimePriceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the one-time price belongs to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The definition of the one-time price to create, including its display
    # name, price, metric, and credited capacity.
    member definition : AWS::AppMonetization::OneTimePriceDefinition, "definition", required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "clientToken"

    # Optional tags to add to the one-time price when it is created. Tagging
    # on create also requires permission for appmonetization:TagResource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for CreateOneTimePrice.
  class CreateOneTimePriceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The newly created one-time price.
    member one_time_price : AWS::AppMonetization::OneTimePrice, "oneTimePrice", required: true

    define_shape_methods
  end

  # Input for CreatePlan. This operation carries no scope selector: plan
  # authoring always addresses the live app. The sandbox always runs the
  # live app's draft, so its plans are read-only through this API. Read them
  # with GetPlan or ListPlans using scope=sandbox or stage=DRAFT.
  class CreatePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the plan belongs to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The pricing and packaging definition for the plan. The plan's
    # identifier is not supplied here: CreatePlan mints a server-generated
    # planId and returns it on the created plan.
    member definition : AWS::AppMonetization::PlanDefinition, "definition", required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "clientToken"

    # Optional tags to add to the plan when it is created. Tagging on create
    # also requires permission for appmonetization:TagResource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for CreatePlan.
  class CreatePlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The newly created plan, carrying its server-generated planId. It
    # exists on the draft (DRAFT) offering until it is published.
    member plan : AWS::AppMonetization::Plan, "plan", required: true

    define_shape_methods
  end

  # Input for CreateSubscriptionCheckoutSession.
  class CreateSubscriptionCheckoutSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the subscription is for.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the end user being subscribed. Do not include personally
    # identifiable or otherwise sensitive data in this value.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # The plan to subscribe to or change to. Absent to open the hosted
    # pricing page for the buyer to choose; the response then carries
    # planSelectionRequired.pricingUrl.
    member plan_id : ::String, "planId"

    # **Required.**
    # The URL the buyer's browser is sent to after they complete payment at
    # checkout. If the buyer is sent to a hosted checkout page, this is that
    # page's success-redirect target. If you omit `planId`, the buyer
    # chooses a plan on a hosted pricing page. After that checkout, the
    # buyer returns to the hosted pages, not to this URL.
    member return_url : ::String, "returnUrl", required: true

    # **Required.**
    # The URL the buyer's browser is sent to if they cancel or abandon the
    # hosted checkout page without completing payment (the checkout page's
    # cancel-redirect target). Point it at a page where the buyer can retry.
    # If you omit `planId`, the buyer chooses a plan on a hosted pricing
    # page. After that checkout, the buyer returns to the hosted pages, not
    # to this URL.
    member refresh_url : ::String, "refreshUrl", required: true

    # The lifetime of the hosted session, in seconds, counted from this
    # call. Omit to use the service default. It does not set how long
    # pricingUrl works; see expiresAt.
    member session_duration_seconds : ::Int32, "sessionDurationSeconds"

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "clientToken"

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for CreateSubscriptionCheckoutSession.
  class CreateSubscriptionCheckoutSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The outcome of the request. Exactly one member of the union is set.
    member outcome : AWS::AppMonetization::CheckoutOutcome::Type, "outcome", converter: AWS::AppMonetization::CheckoutOutcome, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " outcome="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The currency a monetary amount is denominated in.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::Currency, Currency,
    {Usd, "USD", "United States dollar."},
  )

  # One developer-computed charge.
  class CustomCharge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Caller-chosen stable id for THIS charge. It is the idempotency and
    # replace key: re-submitting the same chargeId within its assigned
    # period upserts the charge in place. A chargeId is bound to the first
    # period it is accepted into; re-submitting it after that period rolls
    # over is refused (ConflictException) rather than billing it again, so
    # it must be unique per charge for this user across all periods — use
    # a UUID or your own invoice-line id (the caller does not know the
    # billing period, so it cannot be encoded in the id).
    member charge_id : ::String, "chargeId", required: true

    # **Required.**
    # Human-readable description, surfaced on the invoice line.
    member description : ::String, "description", required: true

    # **Required.**
    # The charge, as a decimal string in major currency units (for example,
    # "12.50").
    member amount : ::String, "amount", required: true

    # **Required.**
    # The ISO 4217 currency of the amount. Only USD is supported; a non-USD
    # value is rejected.
    member currency : ::String, "currency", required: true

    # Optional metric this charge derives from. Omitted for a charge not
    # tied to a metric (a flat or custom fee).
    member metric_id : ::String, "metricId"

    # Optional product tax code; defaults to the service default when
    # omitted.
    member tax_code : ::String, "taxCode"

    define_shape_methods
  end

  # Who buys the app.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::CustomerSegment, CustomerSegment,
    {Consumer, "CONSUMER", "Individuals paying for themselves, for personal use."},
    {Prosumer, "PROSUMER", "Individuals paying for their own work: freelancers, creators and indie\ndevelopers on a self-serve plan."},
    {Enterprise, "ENTERPRISE", "A company buying the app for its people."},
  )

  # One type of customer. Usage and value per use are relative to an
  # ordinary user of the app, and independent of each other: a heavy user
  # can be worth less per use.
  class CustomerType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Short name of the customer type, for example `solo devs`.
    member name : ::String, "name", required: true

    # **Required.**
    # Share of users of this type. Shares are relative: they are scaled to
    # sum to 100.
    member share : ::Float64, "share", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Uses per month as a multiple of each action's `typicalMonthlyUsage` (2
    # = twice as many).
    member usage_multiplier : ::Float64, "usageMultiplier", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Value of one use as a multiple of an ordinary user's (0.5 = half, 2 =
    # twice).
    member value_per_use_multiplier : ::Float64, "valuePerUseMultiplier", converter: AWS::JSON::Float64Converter, required: true

    # How similar customers of this type are in how much they use the app.
    # Absent: the segment's default.
    member usage_spread : (AWS::AppMonetization::UsageSpread | ::String), "usageSpread", converter: AWS::AppMonetization::Converters::UsageSpread

    # How much each characteristic in `features` matters to this type, when
    # it differs from the shared `features.weights`. Absent:
    # `features.weights` (equal weights when that is absent too). Used only
    # when a comparable or an outside option in `alternatives` is scored by
    # `features`; sent otherwise, it is rejected.
    member feature_weights : ::Hash(::String, ::Float64), "featureWeights", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", share="
      io << "[REDACTED]"
      io << ", usage_multiplier="
      io << "[REDACTED]"
      io << ", value_per_use_multiplier="
      io << "[REDACTED]"
      io << ", usage_spread="
      io << "[REDACTED]"
      io << ", feature_weights="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for DeleteApp.
  class DeleteAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app to delete. You can identify the app by either its ID
    # or its Amazon Resource Name (ARN). If you provide both, they must
    # refer to the same app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The Amazon Resource Name (ARN) of the app. You can identify the app by
    # either its ID or its ARN. If you provide both, they must refer to the
    # same app. A sandbox ARN names the app's sandbox; if you also send
    # scope, the two must name the same environment.
    member identifier : ::String, "identifier", ignore_serialize: true, http: {location: :header, wire: "x-amz-monetization-resource-arn"}

    # The environment to act on: live or sandbox. Optional. You can name the
    # environment with this member, with a sandbox resource ARN, or both; if
    # you send both they must name the same environment, or the request is
    # rejected.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for DeleteApp.
  class DeleteAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deleted app.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The resource status after deletion.
    member status : (AWS::AppMonetization::AppStatus | ::String), "status", converter: AWS::AppMonetization::Converters::AppStatus, required: true

    # The resource ARN of the deleted app.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # Input for DeleteOneTimePrice.
  class DeleteOneTimePriceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the one-time price belongs to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the one-time price to delete.
    member one_time_price_id : ::String, "oneTimePriceId", ignore_serialize: true, required: true, http: {location: :label, wire: "oneTimePriceId"}

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods
  end

  # Output for DeleteOneTimePrice.
  class DeleteOneTimePriceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for DeleteThirdPartyCost. This operation carries no scope
  # selector: it always addresses the live app. Third-party cost is
  # app-level configuration and is not scoped to the sandbox.
  class DeleteThirdPartyCostRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the cost to remove.
    member cost_id : ::String, "costId", ignore_serialize: true, required: true, http: {location: :label, wire: "costId"}

    define_shape_methods
  end

  # Output for DeleteThirdPartyCost.
  class DeleteThirdPartyCostResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A seller's postal address. All street, city, state, and postal fields
  # are personally identifiable.
  class DeveloperAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The first line of the street address.
    member street1 : ::String, "street1", required: true

    # **Required.**
    # The city of the street address.
    member city : ::String, "city", required: true

    # **Required.**
    # The state or province.
    member state : ::String, "state", required: true

    # **Required.**
    # The postal or ZIP code.
    member postal_code : ::String, "postalCode", required: true

    # **Required.**
    # The ISO 3166-1 alpha-2 country code.
    member country : ::String, "country", required: true

    # The second line of the street address.
    member street2 : ::String, "street2"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " street1="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", state="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", country="
      @country.inspect(io)
      io << ", street2="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A comparable app that was not used.
  class DroppedComparable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the comparable app.
    member name : ::String, "name", required: true

    # **Required.**
    # The comparable app's price.
    member price : AWS::AppMonetization::Price, "price", required: true

    # **Required.**
    # Why the comparable app was not used.
    member reason : ::String, "reason", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", price="
      @price.inspect(io)
      io << ", reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The outcome of an entitlement check.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::EntitlementDecision, EntitlementDecision,
    {Allow, "ALLOW", "The user may perform the action."},
    {Deny, "DENY", "The user may not perform the action."},
  )

  # The quota status of a single metric for the period.
  class EntitlementMetricStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the metric.
    member metric_id : ::String, "metricId", required: true

    # **Required.**
    # The quantity of the metric already used in the current period.
    member used_quantity : ::Int64, "usedQuantity", required: true

    # **Required.**
    # The quantity included for the period, prorated after a mid-period plan
    # change. Only metrics with a limit are listed.
    member included_quantity : ::Int64, "includedQuantity", required: true

    # **Required.**
    # max(0, includedQuantity - usedQuantity).
    member remaining_quantity : ::Int64, "remainingQuantity", required: true

    define_shape_methods
  end

  # The reason behind an entitlement decision.
  class EntitlementReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The category of the reason for the decision.
    member category : (AWS::AppMonetization::EntitlementReasonCategory | ::String), "category", converter: AWS::AppMonetization::Converters::EntitlementReasonCategory, required: true

    # **Required.**
    # The specific reason code for the decision.
    member code : (AWS::AppMonetization::EntitlementReasonCode | ::String), "code", converter: AWS::AppMonetization::Converters::EntitlementReasonCode, required: true

    define_shape_methods
  end

  # The category of reason for an entitlement decision.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::EntitlementReasonCategory, EntitlementReasonCategory,
    {Capability, "CAPABILITY", "Decision driven by plan capability gating (whether the action is included\nin the plan)."},
    {Usage, "USAGE", "Decision driven by usage quota."},
    {System, "SYSTEM", "Decision produced by the service itself rather than a plan gate: a\nfail-open ALLOW on an internal or data-integrity fault (see\nSERVICE_DEGRADED)."},
  )

  # The reason code for an entitlement decision.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::EntitlementReasonCode, EntitlementReasonCode,
    {Allowed, "ALLOWED", "Allowed; the action is permitted."},
    {WithinQuota, "WITHIN_QUOTA", "Allowed; usage is within the applicable quota."},
    {NoQuotaRestriction, "NO_QUOTA_RESTRICTION", "Allowed; no quota restriction applies to the action."},
    {OverageAccruing, "OVERAGE_ACCRUING", "Allowed; usage is past the included quota and the plan charges overage, so\neach further unit is billed."},
    {ServiceDegraded, "SERVICE_DEGRADED", "Allowed; the service could not fully evaluate the request (for example,\nthe user's plan could not be read) and failed open. The decision is ALLOW;\napply your own stricter policy if your action is costly. Category is\nSYSTEM."},
    {PaymentPastDue, "PAYMENT_PAST_DUE", "Allowed; the subscription's last payment failed and the buyer is inside\nthe grace period. Access is retained; show the buyer a prompt to update\ntheir payment method."},
    {CoveredByPurchasedUnits, "COVERED_BY_PURCHASED_UNITS", "Allowed; the buyer has no subscription and this action is covered by\nprepaid usage-pack units."},
    {NoSubscription, "NO_SUBSCRIPTION", "Denied; the user has no subscription."},
    {SubscriptionInactive, "SUBSCRIPTION_INACTIVE", "Denied; the user's subscription is not active."},
    {CapabilityNotIncluded, "CAPABILITY_NOT_INCLUDED", "Denied; the action is not included in the user's plan."},
    {QuotaExceeded, "QUOTA_EXCEEDED", "Denied; the applicable usage quota is exhausted."},
    {SubscriptionSuspended, "SUBSCRIPTION_SUSPENDED", "Denied; the subscription is suspended for non-payment after the grace\nperiod. Cured when the outstanding invoice is paid or the payment method\nis updated."},
    {OutOfUnits, "OUT_OF_UNITS", "Denied; the buyer has no subscription and the prepaid usage-pack units for\nthis action's metric are exhausted. This is the buy-more-units signal."},
  )

  # Modeled monthly outcome of one price in the request's
  # `planOptions.planPrices`.
  class EvaluatedPlanPrice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The plan code this price was evaluated for.
    member plan_code : ::String, "planCode", required: true

    # **Required.**
    # The price evaluated: for `pay_as_you_go` with an `actionName` in the
    # request, that action's rate.
    member price : AWS::AppMonetization::Price, "price", required: true

    # **Required.**
    # Modeled monthly profit at this price, which can be negative.
    member monthly_profit : ::String, "monthlyProfit", required: true

    # **Required.**
    # Modeled share of potential customers who pay, to 2 decimal places.
    member paid_share : ::Float64, "paidShare", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # Viability verdict at this price.
    member verdict : (AWS::AppMonetization::RecommendationVerdict | ::String), "verdict", converter: AWS::AppMonetization::Converters::RecommendationVerdict, required: true

    # The recommended plans rebuilt at this price by the same rules, in the
    # same form as the response's `plans`: a `pro` price sets Pro's overage
    # rates and the annual plan, and a `pay_as_you_go` rate sets that
    # action's rate. At the recommended price, equal to `plans`.
    member plans : ::Array(AWS::AppMonetization::RecommendedPlan), "plans"

    # The credit packs at this price, in the same form as the response's
    # `creditPacks`. At the recommended price, equal to `creditPacks`.
    member credit_packs : ::Array(AWS::AppMonetization::RecommendedCreditPack), "creditPacks"

    define_shape_methods
  end

  # This app's scores on the characteristics customers decide on, and the
  # weight of each.
  class FeatureScores
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This app's score on each characteristic, from 0 to 1 against the best
    # in class.
    member app_scores : ::Hash(::String, ::Float64), "appScores", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter), required: true

    # How much each characteristic matters, shared by every customer type
    # that has no `featureWeights` of its own; they also rank the
    # comparables when more than 5 are usable. Weights are relative. Absent:
    # equal weights.
    member weights : ::Hash(::String, ::Float64), "weights", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_scores="
      io << "[REDACTED]"
      io << ", weights="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Comparison operator for a metric filter.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::FilterOperator, FilterOperator,
    {Equals, "EQUALS", "Field equals the (single) value."},
    {NotEquals, "NOT_EQUALS", "Field does not equal the (single) value."},
    {In, "IN", "Field is one of the values."},
    {NotIn, "NOT_IN", "Field is none of the values."},
  )

  # The Free plan's modeled outcome. Absent when `plans` has no Free plan
  # and no free trial is suggested, for example when the request's
  # `planOptions.freeTierInclusion` is EXCLUDE, or is absent for ENTERPRISE
  # with no `planOptions.pricingModelPreference`, or absent with a
  # `pricingModelPreference` other than TIERED. One case is NOT_INCLUDED
  # instead of absent: a per-use model the service chose, with no
  # `pricingModelPreference`, for a segment whose default considers a Free
  # plan (`statusSource` SEGMENT_DEFAULT). `planOptions.freeTierInclusion`
  # INCLUDE never gives a per-use model: with no preference it limits the
  # choice to TIERED, and with a PER_USE or PER_USE_SPLIT preference it is
  # rejected.
  class FreeTierOutcome
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether a Free plan is included, or what is suggested instead.
    member status : (AWS::AppMonetization::FreeTierStatus | ::String), "status", converter: AWS::AppMonetization::Converters::FreeTierStatus, required: true

    # Whether `status` follows the request's `planOptions.freeTierInclusion`
    # or the segment's default.
    member status_source : (AWS::AppMonetization::FreeTierStatusSource | ::String), "statusSource", converter: AWS::AppMonetization::Converters::FreeTierStatusSource

    # Length of the suggested free trial. TRIAL_SUGGESTED only.
    member trial_days : ::Int32, "trialDays"

    # Modeled number of free users, as a whole number. INCLUDED, or
    # NOT_INCLUDED with what a Free plan would cost.
    member free_users : ::Float64, "freeUsers", converter: AWS::JSON::Float64Converter

    # Modeled share of free users who convert to the paid plan. Not
    # returned.
    member conversion : ::Float64, "conversion", converter: AWS::JSON::Float64Converter

    # Monthly cost of serving the free users: for INCLUDED, the Free plan's
    # cost; for TRIAL_SUGGESTED and NOT_INCLUDED, what a Free plan at the
    # default quota would cost. Up to 4 decimal places.
    member monthly_cost : AWS::AppMonetization::Price, "monthlyCost"

    define_shape_methods
  end

  # Whether a Free plan is included, and if not, what is suggested instead.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::FreeTierStatus, FreeTierStatus,
    {Included, "INCLUDED", "A Free plan is in `plans`."},
    {TrialSuggested, "TRIAL_SUGGESTED", "No Free plan: one would cost too much per payer for the paid plan's price,\nso a free trial is suggested instead."},
    {NotIncluded, "NOT_INCLUDED", "No Free plan."},
  )

  # Where `FreeTierOutcome.status` came from.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::FreeTierStatusSource, FreeTierStatusSource,
    {Requested, "REQUESTED", "The request's `planOptions.freeTierInclusion`."},
    {SegmentDefault, "SEGMENT_DEFAULT", "The customer segment's default, because the request had no\n`planOptions.freeTierInclusion`."},
  )

  # Input for GetAppInfraCostSummary.
  class GetAppInfraCostSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # Start of the reporting window.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # End of the reporting window. Must be after startedAt, at most 720
    # hours after it, and not in the future.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies which cost data to return.
    member cost_type : (AWS::AppMonetization::CostType | ::String), "costType", converter: AWS::AppMonetization::Converters::CostType, required: true

    # The breakdown dimension. Defaults to SERVICE when omitted.
    member group_by : (AWS::AppMonetization::InfraCostSummaryDimension | ::String), "groupBy", converter: AWS::AppMonetization::Converters::InfraCostSummaryDimension

    # Filter constraints keyed by dimension. A filter dimension may differ
    # from groupBy.
    member filter_by : ::Hash((AWS::AppMonetization::InfraCostSummaryDimension | ::String), ::Array(::String)), "filterBy", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::AppMonetization::InfraCostSummaryDimension, AWS::JSON::IdentityConverter(::Array(::String)))

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetAppInfraCostSummary.
  class GetAppInfraCostSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The cost data that this summary reflects (echoes the request).
    member cost_type : (AWS::AppMonetization::CostType | ::String), "costType", converter: AWS::AppMonetization::Converters::CostType, required: true

    # **Required.**
    # The ISO 4217 currency code of the cost amounts.
    member currency : (AWS::AppMonetization::Currency | ::String), "currency", converter: AWS::AppMonetization::Converters::Currency, required: true

    # **Required.**
    # The dimension that the summary is grouped by.
    member group_by : (AWS::AppMonetization::InfraCostSummaryDimension | ::String), "groupBy", converter: AWS::AppMonetization::Converters::InfraCostSummaryDimension, required: true

    # **Required.**
    # The total cost for the window.
    member total : ::String, "total", required: true

    # **Required.**
    # One row per value of the groupBy dimension (cost per service, user, or
    # UTC day).
    member groups : ::Array(AWS::AppMonetization::CostGroup), "groups", required: true

    # **Required.**
    # Start of the reporting window the summary covers.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # End of the reporting window the summary covers.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the summary was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Input for GetAppPaymentRegistration.
  class GetAppPaymentRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetAppPaymentRegistration.
  class GetAppPaymentRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The app's current payment registration.
    member app_payment_registration : AWS::AppMonetization::AppPaymentRegistration, "appPaymentRegistration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_payment_registration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for GetApp.
  class GetAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app to read. You can identify the app by either its ID
    # or its Amazon Resource Name (ARN). If you provide both, they must
    # refer to the same app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The Amazon Resource Name (ARN) of the app. You can identify the app by
    # either its ID or its ARN. If you provide both, they must refer to the
    # same app. A sandbox ARN names the app's sandbox; if you also send
    # scope, the two must name the same environment.
    member identifier : ::String, "identifier", ignore_serialize: true, http: {location: :header, wire: "x-amz-monetization-resource-arn"}

    # The environment to act on: live or sandbox. Optional. You can name the
    # environment with this member, with a sandbox resource ARN, or both; if
    # you send both they must name the same environment, or the request is
    # rejected.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetApp.
  class GetAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested app.
    member app : AWS::AppMonetization::App, "app", required: true

    define_shape_methods
  end

  # Input for GetAppRevenueSummary.
  class GetAppRevenueSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The billing period, in "YYYY-MM" form. Defaults to the current month
    # when omitted.
    member period : ::String, "period"

    # The breakdown dimension. Defaults to PLAN when omitted.
    member group_by : (AWS::AppMonetization::RevenueSummaryDimension | ::String), "groupBy", converter: AWS::AppMonetization::Converters::RevenueSummaryDimension

    # Filter constraints keyed by dimension. A filter dimension may differ
    # from groupBy.
    member filter_by : ::Hash((AWS::AppMonetization::RevenueSummaryDimension | ::String), ::Array(::String)), "filterBy", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::AppMonetization::RevenueSummaryDimension, AWS::JSON::IdentityConverter(::Array(::String)))

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetAppRevenueSummary.
  class GetAppRevenueSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The billing period, in "YYYY-MM" form, that the summary covers.
    member period : ::String, "period", required: true

    # **Required.**
    # The ISO 4217 currency code of the revenue amounts.
    member currency : (AWS::AppMonetization::Currency | ::String), "currency", converter: AWS::AppMonetization::Converters::Currency, required: true

    # **Required.**
    # The dimension that the summary is grouped by.
    member group_by : (AWS::AppMonetization::RevenueSummaryDimension | ::String), "groupBy", converter: AWS::AppMonetization::Converters::RevenueSummaryDimension, required: true

    # **Required.**
    # The total revenue for the period, as the sum of subscription and usage
    # revenue.
    member total_revenue : ::String, "totalRevenue", required: true

    # **Required.**
    # The subscription revenue for the period.
    member subscription_revenue : ::String, "subscriptionRevenue", required: true

    # **Required.**
    # The usage-based revenue for the period.
    member usage_revenue : ::String, "usageRevenue", required: true

    # **Required.**
    # One row per value of the groupBy dimension (revenue per plan).
    member groups : ::Array(AWS::AppMonetization::RevenueGroup), "groups", required: true

    # **Required.**
    # The time the summary was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Input for GetAppSubscriptionSummary.
  class GetAppSubscriptionSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The breakdown dimension. Defaults to STATUS when omitted.
    member group_by : (AWS::AppMonetization::SubscriptionSummaryDimension | ::String), "groupBy", converter: AWS::AppMonetization::Converters::SubscriptionSummaryDimension

    # Filter constraints keyed by dimension. A filter dimension may differ
    # from groupBy.
    member filter_by : ::Hash((AWS::AppMonetization::SubscriptionSummaryDimension | ::String), ::Array(::String)), "filterBy", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::AppMonetization::SubscriptionSummaryDimension, AWS::JSON::IdentityConverter(::Array(::String)))

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetAppSubscriptionSummary.
  class GetAppSubscriptionSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The dimension that the summary is grouped by.
    member group_by : (AWS::AppMonetization::SubscriptionSummaryDimension | ::String), "groupBy", converter: AWS::AppMonetization::Converters::SubscriptionSummaryDimension, required: true

    # **Required.**
    # The total number of subscribers across the app.
    member total_subscribers : ::Int32, "totalSubscribers", required: true

    # **Required.**
    # One row per value of the groupBy dimension (subscriber count per
    # status or per plan).
    member groups : ::Array(AWS::AppMonetization::SubscriptionGroup), "groups", required: true

    # **Required.**
    # The time the summary was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Input for GetAppUsageSummary.
  class GetAppUsageSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # Start of the reporting window.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # End of the reporting window. Must be after startedAt, at most 720
    # hours after it, and not in the future.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The breakdown dimension. Defaults to METRIC when omitted.
    member group_by : (AWS::AppMonetization::UsageSummaryDimension | ::String), "groupBy", converter: AWS::AppMonetization::Converters::UsageSummaryDimension

    # Filter constraints keyed by dimension. A filter dimension may differ
    # from groupBy.
    member filter_by : ::Hash((AWS::AppMonetization::UsageSummaryDimension | ::String), ::Array(::String)), "filterBy", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::AppMonetization::UsageSummaryDimension, AWS::JSON::IdentityConverter(::Array(::String)))

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetAppUsageSummary.
  class GetAppUsageSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The dimension that the summary is grouped by.
    member group_by : (AWS::AppMonetization::UsageSummaryDimension | ::String), "groupBy", converter: AWS::AppMonetization::Converters::UsageSummaryDimension, required: true

    # **Required.**
    # The total number of usage events counted across the window.
    member total_events : ::Int64, "totalEvents", required: true

    # **Required.**
    # One row per value of the groupBy dimension (usage per metric, user, or
    # UTC day).
    member groups : ::Array(AWS::AppMonetization::UsageGroup), "groups", required: true

    # **Required.**
    # Start of the reporting window the summary covers.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # End of the reporting window the summary covers.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the summary was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Input for GetEntitlementDecision.
  class GetEntitlementDecisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # An opaque identifier that you assign to an end user. Do not include
    # personally identifiable or otherwise sensitive data in this value.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The type of action the user is attempting, used to determine the
    # applicable plan capability and quota. Use the same event type you will
    # send on the event.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # The environment of the app that this operation applies to. Specify
    # live to use the live app, or sandbox to use the app's isolated test
    # environment.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, required: true

    # **Required.**
    # The number of units the pending action will consume, as a non-negative
    # decimal string (the same Quantity shape PutEvent uses). Send the real
    # amount if known, otherwise your best upper estimate (for example a
    # request's max tokens). Used when a metric counts events or sums or
    # maxes the event quantity itself. The decision is DENY when usage
    # already reached the limit, or when folding this event in would push it
    # past (SUM and COUNT add the increment; MAX takes the larger of current
    # usage and the increment).
    member quantity : ::String, "quantity", required: true

    # The same event properties you will send on the event. Each metric's
    # filter is applied to them, and a summed or maxed field value is read
    # from them. Omit them or send {} when the event has none; a metric that
    # sums or maxes a property then rejects the check, as PutEvent rejects
    # the event. Do not include personally identifiable or otherwise
    # sensitive data in these values.
    member properties : ::Hash(::String, ::String), "properties"

    define_shape_methods
  end

  # Output for GetEntitlementDecision.
  class GetEntitlementDecisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The decision indicating whether the user may perform the action.
    member decision : (AWS::AppMonetization::EntitlementDecision | ::String), "decision", converter: AWS::AppMonetization::Converters::EntitlementDecision, required: true

    # **Required.**
    # The reason behind the decision.
    member reason : AWS::AppMonetization::EntitlementReason, "reason", required: true

    # The ID of the plan the decision was evaluated against, when the user
    # has a subscription.
    member plan_id : ::String, "planId"

    # The per-metric quota status relevant to the decision.
    member metrics : ::Array(AWS::AppMonetization::EntitlementMetricStatus), "metrics"

    define_shape_methods
  end

  # Input for GetMetric.
  class GetMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the metric to retrieve.
    member metric_id : ::String, "metricId", ignore_serialize: true, required: true, http: {location: :label, wire: "metricId"}

    # The offering stage to read the metric from: DRAFT (the latest draft)
    # or PUBLISHED (the offering customers see). Absent: PUBLISHED when
    # scope=live, DRAFT when scope=sandbox.
    member stage : (AWS::AppMonetization::PlanStage | ::String), "stage", converter: AWS::AppMonetization::Converters::PlanStage, ignore_serialize: true, http: {location: :query, wire: "stage"}

    # **Required.**
    # Required. The environment: live or sandbox. live reads the published
    # offering by default; sandbox reads the app's draft.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetMetric.
  class GetMetricResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested metric.
    member metric : AWS::AppMonetization::Metric, "metric", required: true

    define_shape_methods
  end

  # Input for GetMetricUsage.
  class GetMetricUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The end user whose usage is read. Do not include personally
    # identifiable or otherwise sensitive data in this value.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # **Required.**
    # Inclusive start of the reporting window (half-open [startedAt,
    # endedAt)).
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startedAt"}

    # **Required.**
    # Exclusive end of the reporting window. Must be after startedAt; the
    # window may span at most 744 hours (31 days, the longest monthly
    # billing period). Must not be in the future beyond a small clock-skew
    # allowance.
    member ended_at : ::Time, "endedAt", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endedAt"}

    # **Required.**
    # Required. The environment: live or sandbox. sandbox reads the app's
    # isolated test environment. Usage is kept separately per environment.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    # Maximum number of per-metric usage entries to return in this page
    # (1-25, default 25).
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Opaque continuation token from a prior response. The window
    # (startedAt/endedAt) must be unchanged across a pagination sequence.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for GetMetricUsage.
  class GetMetricUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One entry per metric in this page, carrying its usage over the window.
    # A metric with no events in the window is returned with usage = 0.
    member usage : ::Array(AWS::AppMonetization::MetricUsage), "usage", required: true

    # Opaque continuation token. Present when more metrics remain; pass it
    # back (with the same window) to read the next page. Absent on the last
    # page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for GetOneTimePrice.
  class GetOneTimePriceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the one-time price belongs to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the one-time price to return.
    member one_time_price_id : ::String, "oneTimePriceId", ignore_serialize: true, required: true, http: {location: :label, wire: "oneTimePriceId"}

    # **Required.**
    # Required. The environment: live or sandbox. live reads the published
    # offering; sandbox reads the app's draft (what the sandbox runs).
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetOneTimePrice.
  class GetOneTimePriceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested one-time price.
    member one_time_price : AWS::AppMonetization::OneTimePrice, "oneTimePrice", required: true

    define_shape_methods
  end

  # Input for GetPlanRecommendation. Only `segment`, `appType` and `actions`
  # are required. The optional inputs are grouped by what they describe:
  # `costs`, `alternatives`, `market` and `planOptions`. Each optional
  # member's doc says what its absence means. The service checks the inputs
  # against each other itself and rejects, with a ValidationException naming
  # the member, the combinations stated on `valueKind`, `hourlyRate`,
  # `valueShare`, `features`, a customer type's `featureWeights` and the
  # `planOptions` inclusion members, each an input the rest of the request
  # leaves unused or contradicts. Members this structure does not define are
  # ignored. Smallest call that returns MEDIUM confidence:
  # `{"segment":"CONSUMER","appType":"DAILY_WORKFLOW","actions":[{"unitCost":0.02,"typicalMonthlyUsage":30,"valuePerUse":0.40}]}`.
  class GetPlanRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Display name of the app, used in the rendered text. Absent: `your
    # app`.
    member app_name : ::String, "appName"

    # **Required.**
    # Who buys the app.
    member segment : (AWS::AppMonetization::CustomerSegment | ::String), "segment", converter: AWS::AppMonetization::Converters::CustomerSegment, required: true

    # **Required.**
    # Kind of app. It sets the service's usage and value benchmarks for this
    # kind of app.
    member app_type : (AWS::AppMonetization::PlanRecommendationAppType | ::String), "appType", converter: AWS::AppMonetization::Converters::PlanRecommendationAppType, required: true

    # What kind of value the app gives its users. Absent: PRODUCTIVITY. An
    # experiential app has no time or money value, so with EXPERIENTIAL each
    # of `actions[].minutesSaved`, `actions[].moneySaved`,
    # `actions[].valuePerUse`, `hourlyRate` and `valueShare` that is sent is
    # rejected. With EXPERIENTIAL, no `planOptions.publishedPrice` and no
    # comparables used, a CONSUMER app is valued at the typical monthly
    # price of public apps of its `appType` (there is none for API_WRAPPER),
    # shown as an estimate. That estimate is not used when it is too close
    # to a typical user's usage cost, so the estimate alone never makes the
    # verdict NOT_MONETIZABLE. The estimate exists only for CONSUMER: a
    # PROSUMER or ENTERPRISE experiential app with no
    # `planOptions.publishedPrice` and no usable comparables is priced from
    # cost (verdict COST_ONLY, or COST_NOT_CHECKED when costs are not
    # checked: no `unitCost`, or `costs.source` NONE; confidence LOW).
    member value_kind : (AWS::AppMonetization::ValueKind | ::String), "valueKind", converter: AWS::AppMonetization::Converters::ValueKind

    # **Required.**
    # The things that your app charges for, each with its cost to serve,
    # typical usage, and value to a customer. Names must be unique. Give a
    # value basis (`minutesSaved`, `moneySaved` or `valuePerUse`, one per
    # action) on every action or on none: when no action has a value basis
    # and there is no experiential estimate (see `valueKind`), the price is
    # based on cost (and comparables, if opted in, or
    # `planOptions.publishedPrice`) and the confidence is LOW. Give
    # `unitCost` on every action or on none.
    member actions : ::Array(AWS::AppMonetization::BillableAction), "actions", required: true

    # What one hour of a customer's time is worth, in USD: the hourly rate
    # of the person whose time the app saves. Required when any action has
    # `minutesSaved`. There is no default. It is used only with
    # `actions[].minutesSaved`: sent when no action has `minutesSaved`, or
    # with `valueKind` EXPERIENTIAL, it is rejected.
    member hourly_rate : ::Float64, "hourlyRate", converter: AWS::JSON::Float64Converter

    # The most a typical customer would pay for the app, as a share of the
    # time value it saves them (`minutesSaved` / 60 times `hourlyRate`).
    # Above 1 when the minutes understate the value. The value of one use of
    # an action with `minutesSaved` is `minutesSaved` / 60 times
    # `hourlyRate` times the share; the share does not apply to `moneySaved`
    # or `valuePerUse`. When an action's value is above 0, each outside
    # option's `monthlyCost` is also weighed at this share (see
    # `OutsideOption`). Absent: the service's benchmark share. For PROSUMER
    # this value scales the service's benchmark share instead of replacing
    # it. With usable comparables the recommended price uses the service's
    # benchmark share for comparables instead, but this value still sets the
    # price from the app's value alone, which the confidence and the texts
    # compare with. Rejected unless an action's `minutesSaved`, `moneySaved`
    # or `valuePerUse` is above 0 and, besides, an action has `minutesSaved`
    # (0 counts) or an outside option's `monthlyCost` is above 0: otherwise
    # it changes nothing (with no value above 0 there is no value estimate,
    # and an outside option counts in full). Rejected with `valueKind`
    # EXPERIENTIAL.
    member value_share : ::Float64, "valueShare", converter: AWS::JSON::Float64Converter

    # How this app scores on the characteristics customers decide on, and
    # how much each one matters. Required when a comparable or an outside
    # option in `alternatives` is scored by `features`, and used only then:
    # sent when no comparable and no outside option is scored by `features`,
    # it is rejected. A comparable with `alternatives.comparablesOptIn`
    # OPTED_OUT is validated but not used, so `features` scored only against
    # such comparables is validated with them and changes nothing. Absent:
    # every comparable and outside option is scored by its `quality`.
    member features : AWS::AppMonetization::FeatureScores, "features"

    # Cost inputs beyond each action's `unitCost`: where the costs came
    # from, any costs that could not be priced, fixed monthly cost and
    # target margins. Absent: `costs.source` is inferred from
    # `actions[].unitCost`, and the costs count as complete but unconfirmed
    # (see `costs.unknown`).
    member costs : AWS::AppMonetization::CostInputs, "costs"

    # What customers could use instead of the app: comparable apps and what
    # they do without any product. Absent: no comparables
    # (`comparablesOptIn` OPTED_OUT) and no outside options.
    member alternatives : AWS::AppMonetization::AlternativeInputs, "alternatives"

    # Who the customers are, how many there are and, for a deployed app, how
    # many pay today; and any checkout drop-off rates to use instead of the
    # benchmarks. Absent: each member's default (see `MarketInputs`).
    member market : AWS::AppMonetization::MarketInputs, "market"

    # The pricing model and optional plans to consider, prices to evaluate,
    # and the developer's own price (`publishedPrice`). Absent: each
    # member's default (see `PlanOptions`); the service chooses the pricing
    # model and plans.
    member plan_options : AWS::AppMonetization::PlanOptions, "planOptions"

    # Where the inputs came from, and notes on them. Changes no price, plan,
    # verdict or confidence label: only how `summary` and `details` label
    # and word the inputs. Absent: the rendered text uses default labels.
    member context : AWS::AppMonetization::RequestContext, "context"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_name="
      @app_name.inspect(io)
      io << ", segment="
      @segment.inspect(io)
      io << ", app_type="
      @app_type.inspect(io)
      io << ", value_kind="
      @value_kind.inspect(io)
      io << ", actions="
      io << "[REDACTED]"
      io << ", hourly_rate="
      io << "[REDACTED]"
      io << ", value_share="
      io << "[REDACTED]"
      io << ", features="
      io << "[REDACTED]"
      io << ", costs="
      io << "[REDACTED]"
      io << ", alternatives="
      io << "[REDACTED]"
      io << ", market="
      io << "[REDACTED]"
      io << ", plan_options="
      io << "[REDACTED]"
      io << ", context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Output for GetPlanRecommendation. The recommendation is at the top
  # level; `costs`, `alternatives`, `planOptions` and `analysis` hold what
  # backs it. `summary` and `details` are always returned.
  class GetPlanRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The recommended pricing model. Equals the request's
    # `planOptions.pricingModelPreference` when
    # `planOptions.preferenceOutcome` is HONORED.
    member pricing_model : (AWS::AppMonetization::PricingModel | ::String), "pricingModel", converter: AWS::AppMonetization::Converters::PricingModel, required: true

    # **Required.**
    # The recommended plans. To create them, map each `actionName` to the
    # app's metric ID.
    member plans : ::Array(AWS::AppMonetization::RecommendedPlan), "plans", required: true

    # **Required.**
    # One-time credit packs sold alongside the plans. Empty unless the
    # request's `planOptions.creditPackInclusion` was INCLUDE.
    member credit_packs : ::Array(AWS::AppMonetization::RecommendedCreditPack), "creditPacks", required: true

    # **Required.**
    # Viability verdict.
    member verdict : (AWS::AppMonetization::RecommendationVerdict | ::String), "verdict", converter: AWS::AppMonetization::Converters::RecommendationVerdict, required: true

    # **Required.**
    # Confidence in the recommendation.
    member confidence : (AWS::AppMonetization::RecommendationConfidence | ::String), "confidence", converter: AWS::AppMonetization::Converters::RecommendationConfidence, required: true

    # **Required.**
    # Why the confidence is what it is.
    member confidence_reason : ::String, "confidenceReason", required: true

    # **Required.**
    # What the price is based on: modeled demand, or, without a value
    # estimate, cost or comparables.
    member basis : ::String, "basis", required: true

    # **Required.**
    # How the recommended price relates to cost to serve.
    member costs : AWS::AppMonetization::CostOutcome, "costs", required: true

    # **Required.**
    # Which comparable apps were used and which were not.
    member alternatives : AWS::AppMonetization::AlternativesOutcome, "alternatives", required: true

    # **Required.**
    # What became of the request's `planOptions`: the pricing-model
    # preference, the Free and Max plans and the evaluated plan prices.
    member plan_options : AWS::AppMonetization::PlanOptionsOutcome, "planOptions", required: true

    # **Required.**
    # How the recommendation compares with other pricing models.
    member analysis : AWS::AppMonetization::PricingAnalysis, "analysis", required: true

    # **Required.**
    # Identifies the recommendation model and benchmark data behind this
    # answer, for support. It changes when either changes.
    member recommendation_version : ::String, "recommendationVersion", required: true

    # **Required.**
    # The recommendation as text for the developer: the price, the plans,
    # the reasons and the assumptions behind them.
    member summary : ::String, "summary", required: true

    # **Required.**
    # The same text as `summary` with a Details section on how the
    # recommendation was worked out, for a developer who asks for details.
    # Some figures appear only in `summary` and `details`.
    member details : ::String, "details", required: true

    # Recommended monthly price of the main paid plan, for FLAT and TIERED.
    # When an annual plan is recommended, it is in `plans` with
    # `billingCycle` ANNUAL; this is still the monthly price.
    member recommended_price : AWS::AppMonetization::Price, "recommendedPrice"

    # Prices whose modeled profit is within a few percent of the best, when
    # the profit curve is flat near its top. `recommendedPrice` is the
    # middle of this range.
    member recommended_price_range : AWS::AppMonetization::PriceRange, "recommendedPriceRange"

    # Price per use of each action, for PER_USE and PER_USE_SPLIT.
    member unit_prices : ::Array(AWS::AppMonetization::UnitPrice), "unitPrices"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pricing_model="
      @pricing_model.inspect(io)
      io << ", plans="
      @plans.inspect(io)
      io << ", credit_packs="
      @credit_packs.inspect(io)
      io << ", verdict="
      @verdict.inspect(io)
      io << ", confidence="
      @confidence.inspect(io)
      io << ", confidence_reason="
      io << "[REDACTED]"
      io << ", basis="
      io << "[REDACTED]"
      io << ", costs="
      io << "[REDACTED]"
      io << ", alternatives="
      io << "[REDACTED]"
      io << ", plan_options="
      io << "[REDACTED]"
      io << ", analysis="
      io << "[REDACTED]"
      io << ", recommendation_version="
      @recommendation_version.inspect(io)
      io << ", summary="
      io << "[REDACTED]"
      io << ", details="
      io << "[REDACTED]"
      io << ", recommended_price="
      @recommended_price.inspect(io)
      io << ", recommended_price_range="
      @recommended_price_range.inspect(io)
      io << ", unit_prices="
      @unit_prices.inspect(io)
      io << ">"
    end
  end

  # Input for GetPlan.
  class GetPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The identifier of the plan. AWS App Monetization generates this value
    # when you create the plan. It is unique within the app and is never
    # reused. Treat it as opaque.
    member plan_id : ::String, "planId", ignore_serialize: true, required: true, http: {location: :label, wire: "planId"}

    # The offering stage to read the plan from: DRAFT (the latest draft) or
    # PUBLISHED (the offering customers see). Absent: PUBLISHED when
    # scope=live, DRAFT when scope=sandbox.
    member stage : (AWS::AppMonetization::PlanStage | ::String), "stage", converter: AWS::AppMonetization::Converters::PlanStage, ignore_serialize: true, http: {location: :query, wire: "stage"}

    # **Required.**
    # Required. The environment: live or sandbox. live reads the published
    # offering by default; sandbox reads the app's draft (what the sandbox
    # runs).
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetPlan.
  class GetPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested plan.
    member plan : AWS::AppMonetization::Plan, "plan", required: true

    define_shape_methods
  end

  # Input for GetSubscriptionHistory.
  class GetSubscriptionHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # An opaque identifier that you assign to an end user. Do not include
    # personally identifiable or otherwise sensitive data in this value.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # Returns records whose effectiveDate is at or after this instant
    # (inclusive).
    member effective_after : ::Time, "effectiveAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "effectiveAfter"}

    # Returns records whose effectiveDate is before this instant
    # (exclusive).
    member effective_before : ::Time, "effectiveBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "effectiveBefore"}

    # The maximum number of items to return in a single page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetSubscriptionHistory.
  class GetSubscriptionHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The page of historical subscription records for the user.
    member items : ::Array(AWS::AppMonetization::Subscription), "items", required: true

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for GetSubscription.
  class GetSubscriptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # An opaque identifier that you assign to an end user. Do not include
    # personally identifiable or otherwise sensitive data in this value.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for GetSubscription.
  class GetSubscriptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user's current subscription.
    member subscription : AWS::AppMonetization::Subscription, "subscription", required: true

    # The scheduled change to the subscription, if one is pending; null
    # otherwise.
    member pending_change : AWS::AppMonetization::PendingChange, "pendingChange"

    # The time when the current billing period ends and the next begins.
    # Pending changes take effect and usage quotas reset at this time. Null
    # for one-time subscriptions.
    member current_period_ends_at : ::Time, "currentPeriodEndsAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Input for GetThirdPartyCost.
  class GetThirdPartyCostRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the cost to return.
    member cost_id : ::String, "costId", ignore_serialize: true, required: true, http: {location: :label, wire: "costId"}

    define_shape_methods
  end

  # Output for GetThirdPartyCost.
  class GetThirdPartyCostResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested third-party cost.
    member item : AWS::AppMonetization::ThirdPartyCostItem, "item", required: true

    define_shape_methods
  end

  struct IdempotencyConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Human-readable description of the token conflict. Names clientToken as
    # the field at fault.
    member message : ::String, "message"

    define_shape_methods
  end

  # The clientToken was reused with a request that differs from the original
  # request. Retry the operation with a new clientToken.
  class IdempotencyConflictException < ServiceError
    json_error IdempotencyConflictExceptionPayload, message: message, message_key: "message"
  end

  # Dimensions GetAppInfraCostSummary can group and filter by. TIME groups
  # by UTC day.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::InfraCostSummaryDimension, InfraCostSummaryDimension,
    {Service, "SERVICE", "Group by AWS service."},
    {User, "USER", "Group by end user."},
    {Time, "TIME", "Group by UTC day."},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Human-readable description of the server error.
    member message : ::String, "message"

    # Advice to clients on when the call can be safely retried.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An unexpected error occurred while processing the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  struct InvalidConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Human-readable description of the invalid configuration.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested configuration is not valid.
  class InvalidConfigurationException < ServiceError
    json_error InvalidConfigurationExceptionPayload, message: message, message_key: "message"
  end

  # Input for ListApps.
  class ListAppsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return in a single page. Valid range: 1
    # to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for ListApps.
  class ListAppsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The page of apps owned by the caller's account.
    member apps : ::Array(AWS::AppMonetization::App), "apps", required: true

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListMetrics.
  class ListMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The offering stage to list metrics from: DRAFT (the latest authored
    # draft) or PUBLISHED (the published offering customers see). Absent:
    # PUBLISHED when scope=live, DRAFT when scope=sandbox. A stage with
    # nothing published lists as empty.
    member stage : (AWS::AppMonetization::PlanStage | ::String), "stage", converter: AWS::AppMonetization::Converters::PlanStage, ignore_serialize: true, http: {location: :query, wire: "stage"}

    # The maximum number of items to return in a single page. Valid range is
    # 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # Required. The environment: live or sandbox. live reads the published
    # offering by default; sandbox reads the app's draft (what the sandbox
    # runs).
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for ListMetrics.
  class ListMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of metrics.
    member metrics : ::Array(AWS::AppMonetization::Metric), "metrics", required: true

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListOneTimePrices.
  class ListOneTimePricesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app whose one-time prices are listed.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The offering stage to list one-time prices from: DRAFT (the latest
    # authored draft) or PUBLISHED (the published offering customers see).
    # Absent: PUBLISHED when scope=live, DRAFT when scope=sandbox.
    member stage : (AWS::AppMonetization::PlanStage | ::String), "stage", converter: AWS::AppMonetization::Converters::PlanStage, ignore_serialize: true, http: {location: :query, wire: "stage"}

    # The maximum number of one-time prices to return in a single call. To
    # retrieve the remaining results, make another call with the nextToken
    # value that is returned in the response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token that is returned by a previous call. Use it to
    # retrieve the next page of results. Omit this parameter on the first
    # call.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # Required. The environment: live or sandbox. live reads the published
    # offering by default; sandbox reads the app's draft (what the sandbox
    # runs).
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for ListOneTimePrices.
  class ListOneTimePricesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The one-time prices for the app.
    member one_time_prices : ::Array(AWS::AppMonetization::OneTimePrice), "oneTimePrices", required: true

    # The pagination token to use in a subsequent call to retrieve the next
    # page of results. This value is absent when there are no more results
    # to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListPlans.
  class ListPlansRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # Which offering stage to list plans from: DRAFT (the latest authored
    # draft) or PUBLISHED (the published offering customers see). Absent:
    # PUBLISHED when scope=live, DRAFT when scope=sandbox. A stage with
    # nothing published yet lists as empty.
    member stage : (AWS::AppMonetization::PlanStage | ::String), "stage", converter: AWS::AppMonetization::Converters::PlanStage, ignore_serialize: true, http: {location: :query, wire: "stage"}

    # The maximum number of items to return in a single page. Valid range is
    # 1 to 100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # Required. The environment: live or sandbox. live reads the published
    # offering by default; sandbox reads the app's draft (what the sandbox
    # runs).
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for ListPlans.
  class ListPlansResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The page of plans for the app; each carries the stage it was read
    # from.
    member plans : ::Array(AWS::AppMonetization::Plan), "plans", required: true

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListSubscriptions.
  class ListSubscriptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The maximum number of items to return in a single page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  # Output for ListSubscriptions.
  class ListSubscriptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The page of subscription summaries for the app.
    member items : ::Array(AWS::AppMonetization::SubscriptionSummary), "items", required: true

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for ListTagsForResource.
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the app, pricing plan, billing metric or one-time price whose
    # tags to list.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  # Output for ListTagsForResource.
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags on the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Input for ListThirdPartyCosts.
  class ListThirdPartyCostsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The maximum number of items to return in a single page. Valid range:
    # 1-100.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # An opaque pagination token. Pass the value returned in a response back
    # on the next request to retrieve the following page; absent when there
    # are no more results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Output for ListThirdPartyCosts.
  class ListThirdPartyCostsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The app's declared third-party costs.
    member items : ::Array(AWS::AppMonetization::ThirdPartyCostItem), "items", required: true

    # The pagination token; absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Who the customers are, how many there are, how many pay today and how
  # many drop out at checkout. Coupling outside this group: `expectedUsers`
  # with `costs.fixedMonthlyCost` sets the fixed cost per payer.
  # `measuredConversion` is used only without a value estimate, and
  # `checkoutDropOff` only with one (see each member).
  class MarketInputs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Market size: the number of potential customers, meaning people who
    # have the problem the app solves and would consider paying for a tool
    # to solve it. Paying users are this number times the modeled paying
    # share. Do not count installs, sign-ups or people who would only try
    # the app. It changes paying users, cost to serve and the verdict, and
    # the price only when fixed cost per paying user decides it. Defaults to
    # the service's pre-launch benchmark.
    member expected_users : ::Int64, "expectedUsers"

    # For a deployed app: how many of its users pay today. It takes effect
    # when at least 30 users pay; with fewer, it is ignored with no error
    # and the segment's benchmark conversion is used. `payingUsers` must not
    # exceed `users`. Used only without a value estimate (no action has
    # `minutesSaved`, `moneySaved` or `valuePerUse`, and there is no
    # experiential estimate, see `valueKind`): then paying users are the
    # market size (`expectedUsers`, or its benchmark) times `payingUsers` /
    # `users` instead of times the segment's benchmark conversion, which
    # sets the fixed and Free-plan cost per paying user behind the
    # cost-based price, the Free plan's quota (or a trial instead), and the
    # what-if results in `planOptions.evaluatedPlanPrices`. With a value
    # estimate the modeled demand sets the paying share, and the measured
    # conversion is shown in the rendered text but not used. Absent: the
    # segment's benchmark conversion.
    member measured_conversion : AWS::AppMonetization::MeasuredConversion, "measuredConversion"

    # The types of customer who use the app, from one to three, each with
    # its share of users and how its usage and value per use differ from an
    # ordinary user. Absent: one ordinary type.
    member customer_types : ::Array(AWS::AppMonetization::CustomerType), "customerTypes"

    # The developer's own checkout drop-off rates, one per pricing model, in
    # place of the service's benchmarks. A member that is absent keeps its
    # benchmark; `{}` keeps all four. Used only with a value estimate;
    # without one the price does not depend on them. Absent: every
    # benchmark.
    member checkout_drop_off : AWS::AppMonetization::CheckoutDropOff, "checkoutDropOff"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " expected_users="
      io << "[REDACTED]"
      io << ", measured_conversion="
      io << "[REDACTED]"
      io << ", customer_types="
      io << "[REDACTED]"
      io << ", checkout_drop_off="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The Max plan's modeled outcome. Absent when the request's
  # `planOptions.maxTierInclusion` was EXCLUDE, when `segment` is ENTERPRISE
  # and `planOptions.maxTierInclusion` is not INCLUDE, when there is no
  # value estimate (no action has a value basis and there is no experiential
  # estimate, see `valueKind`; the price is then cost-based), and when
  # `pricingModel` is PER_USE or PER_USE_SPLIT.
  # `planOptions.maxTierInclusion` INCLUDE with a PER_USE or PER_USE_SPLIT
  # `planOptions.pricingModelPreference` is rejected; with no preference, a
  # per-use model the service chooses has no Max plan and this is absent.
  class MaxTierOutcome
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether a Max plan is included, and why.
    member status : (AWS::AppMonetization::MaxTierStatus | ::String), "status", converter: AWS::AppMonetization::Converters::MaxTierStatus, required: true

    # The Max plan's price.
    member price : AWS::AppMonetization::Price, "price"

    define_shape_methods
  end

  # Whether a Max plan is included, and why.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::MaxTierStatus, MaxTierStatus,
    {Included, "INCLUDED", "A Max plan is in `plans`: it improves the recommendation or, on a TIERED\nrecommendation, it is on the default menu and does not clearly lower the\nmodeled profit."},
    {IncludedAsRequested, "INCLUDED_AS_REQUESTED", "A Max plan is in `plans` because the request's\n`planOptions.maxTierInclusion` was INCLUDE, although it does not improve\nthe recommendation."},
    {NotIncluded, "NOT_INCLUDED", "No Max plan: it would not improve the recommendation."},
  )

  # For a deployed app: how many of its users pay today.
  class MeasuredConversion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Users who pay. At most `users`.
    member paying_users : ::Int64, "payingUsers", required: true

    # **Required.**
    # Users of the app.
    member users : ::Int64, "users", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " paying_users="
      io << "[REDACTED]"
      io << ", users="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A usage metric definition for an app. Metrics aggregate raw usage events
  # (by event type) into a metered quantity used for quota enforcement and
  # usage-based billing.
  class Metric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app the metric belongs to.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The ID of the metric. We assign this value when you create the metric;
    # it is unique within the app. Treat it as opaque.
    member metric_id : ::String, "metricId", required: true

    # **Required.**
    # A human-readable display name for the metric.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of what the metric measures.
    member description : ::String, "description", required: true

    # **Required.**
    # The event type this metric aggregates.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # The unit of measure for the metric.
    member unit_name : ::String, "unitName", required: true

    # **Required.**
    # The aggregation definition: filters, aggregation function, grouping,
    # and period.
    member definition : AWS::AppMonetization::MetricDefinition, "definition", required: true

    # The Amazon Resource Name (ARN) of the metric. Output only.
    member arn : ::String, "arn"

    # The offering stage this metric was read from: DRAFT or PUBLISHED.
    # Present on metric reads; absent on write responses.
    member stage : (AWS::AppMonetization::PlanStage | ::String), "stage", converter: AWS::AppMonetization::Converters::PlanStage

    define_shape_methods
  end

  # The definition of how raw events are aggregated into a metric: which
  # events to include (filters), how to combine them (function and
  # functionField), how to group them, and over what period.
  class MetricDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The predicates selecting which events contribute to the metric.
    # Combined with logical AND.
    member filters : ::Array(AWS::AppMonetization::MetricFilter), "filters", required: true

    # **Required.**
    # The aggregation function applied to matching events (SUM, COUNT, or
    # MAX).
    member function : (AWS::AppMonetization::AggregationFunction | ::String), "function", converter: AWS::AppMonetization::Converters::AggregationFunction, required: true

    # **Required.**
    # The event fields to group aggregated results by.
    member group_by : ::Array(::String), "groupBy", required: true

    # **Required.**
    # The reset or rollup period for the aggregation.
    member period : (AWS::AppMonetization::PeriodType | ::String), "period", converter: AWS::AppMonetization::Converters::PeriodType, required: true

    # The event property key the aggregation function operates on. Required
    # for SUM and MAX; ignored for COUNT.
    member function_field : ::String, "functionField"

    define_shape_methods
  end

  # A single predicate that selects which events contribute to a metric.
  class MetricFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The event property key the filter is evaluated against.
    member field : ::String, "field", required: true

    # **Required.**
    # The comparison operator (EQUALS, NOT_EQUALS, IN, or NOT_IN).
    member operator : (AWS::AppMonetization::FilterOperator | ::String), "operator", converter: AWS::AppMonetization::Converters::FilterOperator, required: true

    # **Required.**
    # The values the field is compared against.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  # A single metric's raw usage over the window.
  class MetricUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The metric this usage is for.
    member metric_id : ::String, "metricId", required: true

    # **Required.**
    # The metric's usage over the window, as a plain decimal string (for
    # example, "1500" or "12.5"). For a SUM or COUNT metric this is the
    # total; for a MAX metric it is the largest value recorded. Within a
    # fixed window the value can only grow, as late-arriving events are
    # counted.
    member quantity : ::String, "quantity", required: true

    define_shape_methods
  end

  # Modeled monthly outcome of one pricing model.
  class ModelComparison
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pricing model. With a value estimate a per-use model is listed as
    # PER_USE, also when `pricingModel` is PER_USE_SPLIT; without one the
    # only row is `pricingModel`.
    member pricing_model : (AWS::AppMonetization::PricingModel | ::String), "pricingModel", converter: AWS::AppMonetization::Converters::PricingModel, required: true

    # **Required.**
    # Modeled monthly profit, which can be negative.
    member monthly_profit : ::String, "monthlyProfit", required: true

    # **Required.**
    # Modeled monthly revenue.
    member monthly_revenue : AWS::AppMonetization::Price, "monthlyRevenue", required: true

    # **Required.**
    # Modeled share of potential customers who pay, to 2 decimal places.
    member paid_share : ::Float64, "paidShare", converter: AWS::JSON::Float64Converter, required: true

    # Profit as a share of revenue, to 2 decimal places. Absent when revenue
    # is zero.
    member margin : ::Float64, "margin", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # A one-time price for an app: a usage pack a buyer can purchase once to
  # credit a metric.
  class OneTimePrice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app the one-time price belongs to.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The service-assigned ID of the one-time price.
    member one_time_price_id : ::String, "oneTimePriceId", required: true

    # **Required.**
    # The definition of the one-time price, including its display name,
    # price, metric, and credited capacity.
    member definition : AWS::AppMonetization::OneTimePriceDefinition, "definition", required: true

    # The Amazon Resource Name (ARN) of the one-time price.
    member arn : ::String, "arn"

    # The offering stage the one-time price was read from.
    member stage : (AWS::AppMonetization::PlanStage | ::String), "stage", converter: AWS::AppMonetization::Converters::PlanStage

    define_shape_methods
  end

  # The definition of a one-time price, including its display name, price,
  # and the metric capacity each purchase credits.
  class OneTimePriceDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A human-readable display name for the one-time price.
    member name : ::String, "name", required: true

    # **Required.**
    # The amount and currency charged for one purchase of the one-time
    # price.
    member price : AWS::AppMonetization::Price, "price", required: true

    # **Required.**
    # The metric one purchase credits.
    member metric_id : ::String, "metricId", required: true

    # **Required.**
    # The units of metricId one purchase credits.
    member capacity : ::Int64, "capacity", required: true

    define_shape_methods
  end

  # Something customers do today without any product, such as doing the task
  # by hand. Give `quality` or `features`: one of them is required.
  class OutsideOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Short name, for example `write it by hand`.
    member name : ::String, "name", required: true

    # **Required.**
    # What it costs a typical customer per month, in USD, for example the
    # hours they spend on it times what an hour of their time is worth. Give
    # the full cost: when an action's value is above 0, it is weighed at the
    # value share (see `valueShare`), the same as the hours it stands for.
    member monthly_cost : ::Float64, "monthlyCost", converter: AWS::JSON::Float64Converter, required: true

    # How good it is compared with this app, where this app is 1.
    member quality : ::Float64, "quality", converter: AWS::JSON::Float64Converter

    # Its scores on the characteristics in `features`, instead of `quality`.
    member features : ::Hash(::String, ::Float64), "features", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ", monthly_cost="
      io << "[REDACTED]"
      io << ", quality="
      io << "[REDACTED]"
      io << ", features="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # How usage beyond a plan's included allowance for a metric is handled.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::OveragePolicy, OveragePolicy,
    {NoOverageThrottle, "NO_OVERAGE_THROTTLE", "Usage beyond the included allowance is throttled rather than charged."},
    {ApplyFixedOverage, "APPLY_FIXED_OVERAGE", "Usage beyond the included allowance is charged at a fixed per-unit overage\nprice."},
    {ApplyTieredOverage, "APPLY_TIERED_OVERAGE", "Usage beyond the included allowance is charged according to a tiered\noverage schedule."},
  )

  # How a plan reacts to a failed recurring payment. Each member falls back
  # to the service-wide default when absent.
  class PaymentFailurePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The total number of payment attempts for a failed recurring payment,
    # including the first attempt, before the failure is final. For example,
    # 3 means the first attempt and up to 2 retries.
    member retry_attempts : ::Int32, "retryAttempts"

    # The number of days over which to retry a failed recurring payment.
    member retry_window_days : ::Int32, "retryWindowDays"

    # Plan to move the subscriber to once the attempts are exhausted.
    member downgrade_to_plan_id : ::String, "downgradeToPlanId"

    define_shape_methods
  end

  # Onboarding status of a payment registration. PENDING until hosted
  # onboarding completes, then ACTIVE. FAILED when the registration can't
  # collect payments.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::PaymentRegistrationStatus, PaymentRegistrationStatus,
    {Active, "ACTIVE", "Onboarding completed; the registration can collect payments."},
    {Pending, "PENDING", "Onboarding has not yet completed."},
    {Failed, "FAILED", "Onboarding failed; the registration cannot collect payments."},
  )

  # A scheduled change that has not taken effect yet.
  class PendingChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when the pending change takes effect, at the end of the
    # current billing period.
    member effective_at : ::Time, "effectiveAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The plan the subscription moves to. Absent for a cancellation.
    member plan_id : ::String, "planId"

    # Display name of planId's plan, when known.
    member plan_name : ::String, "planName"

    define_shape_methods
  end

  # Reset/rollup period for a metric's aggregation. MONTHLY is the only
  # period; a metric's totals follow the subscription's billing period.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::PeriodType, PeriodType,
    {Monthly, "MONTHLY", "Aggregate per billing period."},
  )

  # A pricing plan for an app. Users subscribe to published plans; a plan
  # bundles a subscription price and billing cycle with included usage
  # quotas.
  class Plan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app the plan belongs to.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The identifier of the plan. AWS App Monetization generates this value
    # when the plan is created. It is unique within the app and is never
    # reused. Treat it as opaque.
    member plan_id : ::String, "planId", required: true

    # **Required.**
    # The plan's pricing and packaging definition.
    member definition : AWS::AppMonetization::PlanDefinition, "definition", required: true

    # The offering stage the plan was read from.
    member stage : (AWS::AppMonetization::PlanStage | ::String), "stage", converter: AWS::AppMonetization::Converters::PlanStage

    # The time the plan was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time the plan was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the plan.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # What a plan sells: its price, billing cycle and included usage. A plan
  # has no spend limit: overage past the included usage is billed without a
  # cap.
  class PlanDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A human-readable display name for the plan.
    member name : ::String, "name", required: true

    # **Required.**
    # How often the plan bills.
    member billing_cycle : (AWS::AppMonetization::BillingCycle | ::String), "billingCycle", converter: AWS::AppMonetization::Converters::BillingCycle, required: true

    # **Required.**
    # The recurring subscription price charged each billing cycle.
    member subscription_price : AWS::AppMonetization::Price, "subscriptionPrice", required: true

    # A human-readable description of the plan.
    member description : ::String, "description"

    # The usage quotas included with the plan, keyed by metric ID. Each
    # entry prices one metric with either a flat grant or a tiered-priced
    # grant.
    member included_quotas : ::Hash(::String, AWS::AppMonetization::AppQuotaConfig::Type), "includedQuotas", converter: AWS::AppMonetization::AppQuotaConfig::JSONHashValueConverter

    # The product tax code for the plan's price. See ProductTaxCode.
    member tax_code : ::String, "taxCode"

    # How the plan handles a failed recurring payment.
    member payment_failure_policy : AWS::AppMonetization::PaymentFailurePolicy, "paymentFailurePolicy"

    define_shape_methods
  end

  # Whether to include an optional plan in the recommendation.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::PlanInclusion, PlanInclusion,
    {Include, "INCLUDE", "Include it."},
    {Exclude, "EXCLUDE", "Exclude it."},
  )

  # The pricing model and optional plans to consider, prices to evaluate,
  # and the developer's own price. The response's `planOptions.freeTier` and
  # `planOptions.maxTier` report the outcome of the inclusion members. A
  # per-use price has no Free, Max or Annual plan, so `freeTierInclusion`,
  # `maxTierInclusion` or `annualPlanInclusion` INCLUDE together with a
  # `pricingModelPreference` of PER_USE or PER_USE_SPLIT is rejected. A Free
  # plan makes a flat price tiered, so `freeTierInclusion` INCLUDE with FLAT
  # is rejected too: TIERED with `freeTierInclusion` INCLUDE asks for a Free
  # plan.
  class PlanOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Pricing model to use instead of letting the service choose.
    # `planOptions.preferenceOutcome` in the response says whether it was
    # used. Absent: the service chooses (`preferenceOutcome` NOT_REQUESTED).
    # PER_USE_SPLIT needs two or more actions. PER_USE or PER_USE_SPLIT with
    # `freeTierInclusion`, `maxTierInclusion` or `annualPlanInclusion`
    # INCLUDE is rejected, and so is FLAT with `freeTierInclusion` INCLUDE.
    member pricing_model_preference : (AWS::AppMonetization::PricingModel | ::String), "pricingModelPreference", converter: AWS::AppMonetization::Converters::PricingModel

    # Whether to include a Free plan. Absent: the segment's default, which
    # considers a Free plan for CONSUMER and PROSUMER and not for
    # ENTERPRISE; with a `pricingModelPreference`, a Free plan is considered
    # only for TIERED. INCLUDE with no `pricingModelPreference` limits the
    # choice to TIERED; INCLUDE with a PER_USE, PER_USE_SPLIT or FLAT
    # preference is rejected. The response's `planOptions.freeTier` gives
    # the outcome.
    member free_tier_inclusion : (AWS::AppMonetization::PlanInclusion | ::String), "freeTierInclusion", converter: AWS::AppMonetization::Converters::PlanInclusion

    # Whether to include a Max plan for heavy users. On the default menu for
    # CONSUMER and PROSUMER; for ENTERPRISE only when this is INCLUDE. Only
    # with a value estimate: when no action has a value basis
    # (`minutesSaved`, `moneySaved` or `valuePerUse`) and there is no
    # experiential estimate (see `valueKind`), the price is cost-based and
    # this is ignored, with no error: the response has no Max plan and no
    # `planOptions.maxTier` outcome. A Max plan goes with a TIERED or FLAT
    # model, never PER_USE or PER_USE_SPLIT: INCLUDE with a PER_USE or
    # PER_USE_SPLIT preference is rejected, and a per-use model the service
    # chooses has no Max plan. Absent, for CONSUMER and PROSUMER: a TIERED
    # recommendation includes it unless it would clearly lower the modeled
    # profit or almost no paying customer would move up to it; a FLAT one
    # includes it only when it improves the recommendation. Absent, for
    # ENTERPRISE: no Max plan. A TIERED Max is unlimited (`includedQuantity`
    # 1,000,000,000 with NO_OVERAGE_THROTTLE) unless its buyers' usage would
    # cost too much of the Max price; then it has an allowance and overage.
    # A FLAT Max always has an allowance.
    member max_tier_inclusion : (AWS::AppMonetization::PlanInclusion | ::String), "maxTierInclusion", converter: AWS::AppMonetization::Converters::PlanInclusion

    # Whether to add an annual plan (`Annual`). Absent: it is added when a
    # subscription (FLAT or TIERED) is recommended, without changing the
    # pricing model, unless every action is used less than once a month on
    # average (`typicalMonthlyUsage` below 1). INCLUDE adds it at any usage
    # and, when the request sends no `pricingModelPreference`, also limits
    # the choice to subscriptions; INCLUDE with a PER_USE or PER_USE_SPLIT
    # preference is rejected. EXCLUDE leaves it out.
    member annual_plan_inclusion : (AWS::AppMonetization::PlanInclusion | ::String), "annualPlanInclusion", converter: AWS::AppMonetization::Converters::PlanInclusion

    # Whether to add one-time credit packs alongside the plans, the
    # response's `creditPacks`. Absent: EXCLUDE. INCLUDE is allowed with
    # every pricing model, per-use included.
    member credit_pack_inclusion : (AWS::AppMonetization::PlanInclusion | ::String), "creditPackInclusion", converter: AWS::AppMonetization::Converters::PlanInclusion

    # Prices to evaluate instead of the recommended ones, one per plan. Each
    # is evaluated against the same modeled demand and returned in
    # `planOptions.evaluatedPlanPrices`, with the recommended plans and
    # credit packs rebuilt at that price; the recommendation itself does not
    # change. A `pro` price is evaluated with the Max plan as recommended;
    # when that Max would sit too close to the `pro` price, Max is re-priced
    # or left out, as the recommendation does when it moves Pro, and the
    # rendered text says which. A `max` price in the same request does not
    # change this, so a `pro` item is the same as for that `pro` price
    # alone. A `max` price must be above Pro's price, and is evaluated with
    # this request's `pro` price if it has one. Absent: none, and
    # `planOptions.evaluatedPlanPrices` is empty.
    member plan_prices : ::Array(AWS::AppMonetization::PlanPrice), "planPrices"

    # Your current or intended monthly price, in USD (another currencyCode
    # is rejected). Shown for comparison, except when no action has a value
    # basis and no comparables are used: then it is the recommended price,
    # raised to cost to serve at the lowest margin in `costs.margins` (0,
    # which is cost, when margins are omitted) when it is below that.
    # Absent: no price is shown for comparison, and the price comes from the
    # value estimate, comparables or cost.
    member published_price : AWS::AppMonetization::PublishedPrice, "publishedPrice"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pricing_model_preference="
      @pricing_model_preference.inspect(io)
      io << ", free_tier_inclusion="
      @free_tier_inclusion.inspect(io)
      io << ", max_tier_inclusion="
      @max_tier_inclusion.inspect(io)
      io << ", annual_plan_inclusion="
      @annual_plan_inclusion.inspect(io)
      io << ", credit_pack_inclusion="
      @credit_pack_inclusion.inspect(io)
      io << ", plan_prices="
      io << "[REDACTED]"
      io << ", published_price="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # What became of the request's `planOptions`.
  class PlanOptionsOutcome
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether the request's `planOptions.pricingModelPreference` was used.
    member preference_outcome : (AWS::AppMonetization::PricingPreferenceOutcome | ::String), "preferenceOutcome", converter: AWS::AppMonetization::Converters::PricingPreferenceOutcome, required: true

    # **Required.**
    # Modeled outcome of each price in the request's
    # `planOptions.planPrices`.
    member evaluated_plan_prices : ::Array(AWS::AppMonetization::EvaluatedPlanPrice), "evaluatedPlanPrices", required: true

    # The Free plan's modeled outcome, or the free trial suggested instead
    # of it.
    member free_tier : AWS::AppMonetization::FreeTierOutcome, "freeTier"

    # The Max plan's modeled outcome. On the default menu for CONSUMER and
    # PROSUMER; for ENTERPRISE only when the request's
    # `planOptions.maxTierInclusion` is INCLUDE.
    member max_tier : AWS::AppMonetization::MaxTierOutcome, "maxTier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " preference_outcome="
      io << "[REDACTED]"
      io << ", evaluated_plan_prices="
      io << "[REDACTED]"
      io << ", free_tier="
      io << "[REDACTED]"
      io << ", max_tier="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A price to evaluate for one recommended plan, or for one action's rate
  # on the pay-as-you-go plan.
  class PlanPrice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Plan code as returned in `plans`, for example `pro`. Each plan code
    # appears once.
    member plan_code : ::String, "planCode", required: true

    # **Required.**
    # Price per billing cycle, or per use for `pay_as_you_go` (at least
    # 0.01). A whole number of cents. USD only: another currencyCode is
    # rejected.
    member price : AWS::AppMonetization::Price, "price", required: true

    # With `pay_as_you_go` only: the action this rate is for, one of
    # `actions[].name`; the other actions keep their recommended rates.
    # Absent on `pay_as_you_go`: one rate for every charged action, accepted
    # only when `pricingModel` is PER_USE.
    member action_name : ::String, "actionName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan_code="
      io << "[REDACTED]"
      io << ", price="
      io << "[REDACTED]"
      io << ", action_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The kind of app, which sets the usage and value benchmarks used in the
  # recommendation.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::PlanRecommendationAppType, PlanRecommendationAppType,
    {Infrastructure, "INFRASTRUCTURE", "Always-on infrastructure or platform."},
    {DailyWorkflow, "DAILY_WORKFLOW", "A tool used most days as part of a routine."},
    {PeriodicWorkflow, "PERIODIC_WORKFLOW", "A tool used for a recurring task, such as weekly or monthly."},
    {PointUtility, "POINT_UTILITY", "A single-purpose utility used when needed."},
    {Creative, "CREATIVE", "A creative or research tool."},
    {ApiWrapper, "API_WRAPPER", "A thin wrapper over another API or model."},
  )

  # Whether the costs behind the verdict are complete.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::PlanRecommendationCostStatus, PlanRecommendationCostStatus,
    {Complete, "COMPLETE", "Every cost was given."},
    {Incomplete, "INCOMPLETE", "Some cost is unknown (`costs.unknown` named at least one item); the\nverdict says \"cost incomplete\" and the confidence is LOW."},
    {NotChecked, "NOT_CHECKED", "No costs were checked (`costs.source` was NONE, sent or inferred)."},
  )

  # A redirect to the hosted pricing page for the buyer to select a plan.
  class PlanSelectionRedirect
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A hosted pricing page URL that carries a session token or a single-use
    # link in its fragment. The link works once, until expiresAt or the end
    # of the session if sooner.
    member pricing_url : ::String, "pricingUrl", required: true

    # The checkout session token carried in the fragment of pricingUrl.
    # Absent when pricingUrl carries a single-use link instead.
    member session_token : ::String, "sessionToken"

    # The time when the single-use link in `pricingUrl` expires, 10 minutes
    # after it was created.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pricing_url="
      io << "[REDACTED]"
      io << ", session_token="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  # Which offering stage a plan read resolves against, echoed back on the
  # returned plan. Selects whether the read targets the latest authored
  # draft or the published offering customers see.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::PlanStage, PlanStage,
    {Draft, "DRAFT", "The latest authored draft. The default when the read's scope is sandbox or\nabsent."},
    {Published, "PUBLISHED", "The published offering customers see."},
  )

  # A monetary amount in a single currency.
  class Price
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ISO 4217 currency code (three uppercase letters, for example,
    # "USD").
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # An arbitrary-precision decimal represented as a string (for example,
    # "9.99").
    member amount : ::String, "amount", required: true

    define_shape_methods
  end

  # Lowest and highest price in a range.
  class PriceRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lowest price in the range.
    member low : AWS::AppMonetization::Price, "low", required: true

    # **Required.**
    # The highest price in the range.
    member high : AWS::AppMonetization::Price, "high", required: true

    define_shape_methods
  end

  # How the recommendation compares with other pricing models.
  class PricingAnalysis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Modeled outcome of each pricing model compared, under the same modeled
    # demand.
    member model_comparison : ::Array(AWS::AppMonetization::ModelComparison), "modelComparison", required: true

    # **Required.**
    # Caveats on the comparison of pricing models by modeled profit. Empty
    # when none applies or none was checked (see `PricingModelCaveat`).
    member pricing_model_caveats : ::Array((AWS::AppMonetization::PricingModelCaveat | ::String)), "pricingModelCaveats", converter: ::JSON::ArrayConverter(AWS::AppMonetization::Converters::PricingModelCaveat), required: true

    # The pricing model the comparison would pick if every pricing model
    # lost the same share of buyers at checkout. Present when
    # `pricingModelCaveats` has CHECKOUT_DROP_OFF.
    member friction_alternative : (AWS::AppMonetization::PricingModel | ::String), "frictionAlternative", converter: AWS::AppMonetization::Converters::PricingModel

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " model_comparison="
      io << "[REDACTED]"
      io << ", pricing_model_caveats="
      io << "[REDACTED]"
      io << ", friction_alternative="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A pricing model for an app.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::PricingModel, PricingModel,
    {Flat, "FLAT", "One paid plan."},
    {Tiered, "TIERED", "A Free plan and a paid plan."},
    {PerUse, "PER_USE", "One price per use."},
    {PerUseSplit, "PER_USE_SPLIT", "A price per use for each action."},
  )

  # A caveat on the comparison of pricing models by modeled profit, which is
  # made only with a value estimate. The comparison picks the most
  # profitable pricing model it may choose, or the simplest of those close
  # to it. It may choose only FLAT or TIERED when
  # `planOptions.annualPlanInclusion` is INCLUDE and the request sends
  # neither `planOptions.pricingModelPreference` nor
  # `planOptions.freeTierInclusion` INCLUDE. `pricingModel` need not be its
  # pick, for example when the request sends one of those two.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::PricingModelCaveat, PricingModelCaveat,
    {CloseCall, "CLOSE_CALL", "Another pricing model the comparison may choose had a modeled profit close\nto the best one's. The comparison then picked the simplest of them, which\nneed not be the most profitable."},
    {CheckoutDropOff, "CHECKOUT_DROP_OFF", "The comparison would pick another pricing model if every model lost the\nsame share of buyers at checkout: the checkout drop-off rates, which\ndiffer by pricing model (the benchmarks, or `market.checkoutDropOff`),\ndecide it. `frictionAlternative` is the model it would pick. Not checked\nwhen the request sends `planOptions.pricingModelPreference` or\n`planOptions.freeTierInclusion` INCLUDE."},
  )

  # Whether the requested pricing-model preference was used.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::PricingPreferenceOutcome, PricingPreferenceOutcome,
    {Honored, "HONORED", "`pricingModel` equals the request's `planOptions.pricingModelPreference`."},
    {NotHonored, "NOT_HONORED", "`pricingModel` differs from `planOptions.pricingModelPreference`, for\nexample PER_USE_SPLIT when PER_USE was asked for and one per-use rate\ncannot fit every action."},
    {NotRequested, "NOT_REQUESTED", "The request had no `planOptions.pricingModelPreference`."},
  )

  # Input for PublishDraft. This operation carries no scope selector:
  # publishing is a lifecycle transition on the live app. The sandbox always
  # runs the app's draft and is never published to directly, so publish
  # always addresses the live app.
  class PublishDraftRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    define_shape_methods
  end

  # Output for PublishDraft.
  class PublishDraftResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The app after publish. The published draft is now live.
    member app : AWS::AppMonetization::App, "app", required: true

    define_shape_methods
  end

  # The developer's current or intended monthly price.
  class PublishedPrice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The currency of the price. USD only: another currencyCode is rejected.
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The price amount.
    member amount : ::String, "amount", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " currency_code="
      io << "[REDACTED]"
      io << ", amount="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for PutAwsServiceEvent.
  class PutAwsServiceEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken"

    # **Required.**
    # An opaque identifier that you assign to an end user. Do not include
    # personally identifiable or otherwise sensitive data in this value.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The AWS service name that emitted the usage event.
    member service : ::String, "service", required: true

    # **Required.**
    # The AWS operation (API action) that produced the usage event.
    member operation : ::String, "operation", required: true

    # A non-negative decimal quantity represented as a string (for example,
    # "1500" or "12.5").
    member quantity : ::String, "quantity"

    # **Required.**
    # The time the event occurred, as an ISO-8601 date-time in UTC (for
    # example, "2026-07-26T15:04:05Z").
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The AWS Region in which the event occurred.
    member aws_region : ::String, "awsRegion"

    # The key/value properties carried on a usage event. Property values can
    # be referenced by metric filters and grouping.
    member properties : ::Hash(::String, ::String), "properties"

    # **Required.**
    # The environment of the app that this operation applies to. Specify
    # live to use the live app, or sandbox to use the app's isolated test
    # environment.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for PutAwsServiceEvent.
  class PutAwsServiceEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID assigned to the recorded event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The processing status of the accepted event.
    member status : (AWS::AppMonetization::ServiceEventStatus | ::String), "status", converter: AWS::AppMonetization::Converters::ServiceEventStatus, required: true

    define_shape_methods
  end

  class PutCustomChargesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The end user these charges bill.
    member user_id : ::String, "userId", ignore_serialize: true, required: true, http: {location: :label, wire: "userId"}

    # **Required.**
    # The custom charges to add to this user's next invoice. Stored at the
    # submitted grain; the service never splits a charge. Accepted
    # all-or-nothing.
    member charges : ::Array(AWS::AppMonetization::CustomCharge), "charges", required: true

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods
  end

  class PutCustomChargesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The billing period the service assigned these charges to, resolved
    # from the user's current subscription. The caller supplies no window;
    # this reports where the charges landed.
    member billing_period_start_at : ::Time, "billingPeriodStartAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # End of the assigned billing period.
    member billing_period_end_at : ::Time, "billingPeriodEndAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Input for PutEvent.
  class PutEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the event belongs to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The ID of the end user the event is attributed to. Do not include
    # personally identifiable or otherwise sensitive data in this value.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The event type. Correlates with the event type of the metrics that
    # aggregate it.
    member event_type : ::String, "eventType", required: true

    # **Required.**
    # The amount of usage the event represents, as a non-negative decimal
    # string (for example, "1" or "12.5").
    member quantity : ::String, "quantity", required: true

    # **Required.**
    # The time the event occurred.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The key/value properties carried on the event, usable in metric
    # filters and grouping. When a metric sums or takes the max of a
    # property, that property's value must be a plain non-negative decimal
    # (up to 15 digits before the point and 6 after; no sign, exponent,
    # spaces, or commas, for example "1200" or "12.5"), and events that
    # break this are rejected.
    member properties : ::Hash(::String, ::String), "properties"

    # **Required.**
    # The environment of the app that this operation applies to: the live
    # app or the app's isolated sandbox test environment.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for PutEvent.
  class PutEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The server-assigned identifier for the recorded event.
    member event_id : ::String, "eventId", required: true

    # **Required.**
    # The status of the recorded event.
    member status : ::String, "status", required: true

    define_shape_methods
  end

  # Input for PutThirdPartyCost. This operation carries no scope selector:
  # it always addresses the live app. Third-party cost is app-level
  # configuration and is not scoped to the sandbox.
  class PutThirdPartyCostRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the cost belongs to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The ID of the cost. Omit it to create a new cost, or supply an
    # existing cost ID to update that cost in place.
    member cost_id : ::String, "costId"

    # **Required.**
    # A human-readable label for the cost (for example, "Anthropic API").
    member label : ::String, "label", required: true

    # **Required.**
    # A flat monthly amount as a decimal string (for example, "12.50").
    member amount : ::String, "amount", required: true

    # How often the cost recurs. MONTHLY is the only value today.
    member frequency : (AWS::AppMonetization::ThirdPartyCostFrequency | ::String), "frequency", converter: AWS::AppMonetization::Converters::ThirdPartyCostFrequency

    # The currency of the amount. Defaults to USD when omitted (USD is the
    # only supported currency).
    member currency : (AWS::AppMonetization::Currency | ::String), "currency", converter: AWS::AppMonetization::Converters::Currency

    # A free-form description of the cost.
    member description : ::String, "description"

    # First month (YYYY-MM) the cost applies in. Absent means the cost has
    # no start month.
    member effective_from : ::String, "effectiveFrom"

    # Last month (YYYY-MM) the cost applies in. Absent means the cost has no
    # end month. When both are present, effectiveFrom must not be after
    # effectiveTo.
    member effective_to : ::String, "effectiveTo"

    # AWS App Monetization does not use this value for this operation. To
    # retry without creating a duplicate cost, pass the `costId` returned by
    # the first call.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for PutThirdPartyCost.
  class PutThirdPartyCostResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The third-party cost that was created or updated.
    member item : AWS::AppMonetization::ThirdPartyCostItem, "item", required: true

    define_shape_methods
  end

  # Confidence in a recommendation. `confidenceReason` names the reason for
  # the level.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::RecommendationConfidence, RecommendationConfidence,
    {High, "HIGH", "The value estimate, comparable apps' prices and real cost data agree."},
    {Medium, "MEDIUM", "Nothing contradicts the price, but part of that evidence is missing, for\nexample no check against comparable apps' prices."},
    {Low, "LOW", "An input the price depends on is missing, estimated or in conflict."},
  )

  # The viability verdict for a recommendation.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::RecommendationVerdict, RecommendationVerdict,
    {Healthy, "HEALTHY", "The price covers cost to serve at the expected and the low scale."},
    {ThinMargin, "THIN_MARGIN", "The price covers cost to serve at the expected scale but not at the low\nscale."},
    {NotMonetizable, "NOT_MONETIZABLE", "No price covers cost to serve under the modeled demand."},
    {CostOnly, "COST_ONLY", "No value estimate: the price is based on cost (or comparables)."},
    {CostNotChecked, "COST_NOT_CHECKED", "No cost data: the price is a placeholder."},
  )

  # A one-time pack of units of one action.
  class RecommendedCreditPack
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Pack name shown to buyers.
    member name : ::String, "name", required: true

    # **Required.**
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # Units in the pack.
    member quantity : ::Int64, "quantity", required: true

    # **Required.**
    # The pack price.
    member price : AWS::AppMonetization::Price, "price", required: true

    define_shape_methods
  end

  # One recommended plan.
  class RecommendedPlan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This plan's key within the recommendation, for example `pro`. The
    # request's `planOptions.planPrices`, and this plan's `upgradePlanCodes`
    # and `downgradePlanCodes`, refer to plans by it. It is not a PlanId:
    # CreatePlan assigns the PlanId when the plan is created.
    member plan_code : ::String, "planCode", required: true

    # **Required.**
    # Plan name shown to buyers, for example `Pro` or `Annual`.
    member name : ::String, "name", required: true

    # **Required.**
    # How often the plan bills, as in CreatePlan's
    # `definition.billingCycle`.
    member billing_cycle : (AWS::AppMonetization::BillingCycle | ::String), "billingCycle", converter: AWS::AppMonetization::Converters::BillingCycle, required: true

    # **Required.**
    # Subscription price per billing cycle.
    member price : AWS::AppMonetization::Price, "price", required: true

    # **Required.**
    # Units included per action, with what happens past them.
    member included_quotas : ::Array(AWS::AppMonetization::RecommendedQuota), "includedQuotas", required: true

    # **Required.**
    # Plan codes a subscriber can upgrade to, cheapest first.
    member upgrade_plan_codes : ::Array(::String), "upgradePlanCodes", required: true

    # **Required.**
    # Plan codes a subscriber can downgrade to, cheapest first.
    member downgrade_plan_codes : ::Array(::String), "downgradePlanCodes", required: true

    define_shape_methods
  end

  # Included units of one action in a plan.
  class RecommendedQuota
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # The number of units included.
    member included_quantity : ::Int64, "includedQuantity", required: true

    # **Required.**
    # What happens to usage past the included units.
    member overage_policy : (AWS::AppMonetization::OveragePolicy | ::String), "overagePolicy", converter: AWS::AppMonetization::Converters::OveragePolicy, required: true

    # Price per unit past the included quantity. With APPLY_FIXED_OVERAGE
    # only. Overage is not capped.
    member overage_price : AWS::AppMonetization::Price, "overagePrice"

    define_shape_methods
  end

  # Where the inputs came from, and notes on them. None of these members
  # changes a price, plan, verdict or confidence label; they only label and
  # word the inputs in `summary` and `details`.
  class RequestContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The developer's note on non-AWS costs. Absent: the rendered text says
    # none were found (and names any `costs.unknown` items).
    member non_aws_costs_note : ::String, "nonAwsCostsNote"

    # How the value figures (`minutesSaved`, `moneySaved` or `valuePerUse`,
    # and `valueShare`) were worked out, for example "drafting a reply by
    # hand takes about 10 minutes". Shown on the Value row of `summary`, and
    # with the value inputs in `details`. Absent: not shown.
    member value_basis : ::String, "valueBasis"

    # Where `market.expectedUsers` came from. Absent: the rendered text
    # labels it a rough guess from the app's category.
    member expected_users_basis : ::String, "expectedUsersBasis"

    # Whether each action's `typicalMonthlyUsage` is an estimate or was
    # measured on a deployed app (the last 30 days' average per active
    # user), by action name. Absent for an action: ESTIMATE.
    member usage_sources : ::Hash(::String, (AWS::AppMonetization::UsageSource | ::String)), "usageSources", converter: ::JSON::HashValueConverter(AWS::AppMonetization::Converters::UsageSource)

    # One line on who each customer type is, by `market.customerTypes` name.
    # Absent for a type: only its name is shown.
    member customer_type_descriptions : ::Hash(::String, ::String), "customerTypeDescriptions"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " non_aws_costs_note="
      io << "[REDACTED]"
      io << ", value_basis="
      io << "[REDACTED]"
      io << ", expected_users_basis="
      io << "[REDACTED]"
      io << ", usage_sources="
      io << "[REDACTED]"
      io << ", customer_type_descriptions="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The environment a request applies to.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::RequestScope, RequestScope,
    {Sandbox, "sandbox", "The app's isolated test environment."},
    {Live, "live", "The app's live (production) environment."},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Human-readable description of the missing resource.
    member message : ::String, "message"

    # Identifier of the resource that was not found.
    member resource_id : ::String, "resourceId"

    # Type of the resource that was not found (for example, "App" or
    # "Plan").
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The referenced resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # A revenue breakdown for a single value of the groupBy dimension.
  class RevenueGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the groupBy dimension for this row.
    member key : ::String, "key", required: true

    # **Required.**
    # The subscription revenue for this group.
    member subscription_revenue : ::String, "subscriptionRevenue", required: true

    # **Required.**
    # The usage-based revenue for this group.
    member usage_revenue : ::String, "usageRevenue", required: true

    # **Required.**
    # The total revenue for this group.
    member total_revenue : ::String, "totalRevenue", required: true

    # The number of users attributed to this group.
    member users : ::Int32, "users"

    define_shape_methods
  end

  # Dimensions GetAppRevenueSummary can group and filter by.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::RevenueSummaryDimension, RevenueSummaryDimension,
    {Plan, "PLAN", "Group by plan."},
  )

  struct RevisionConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Human-readable description of the revision conflict.
    member message : ::String, "message"

    # **Required.**
    # Current revision, so the client can retry without a separate read.
    member current_revision : ::Int32, "currentRevision"

    define_shape_methods
  end

  # The request's revision does not match the resource's current revision.
  # Retry with the current revision.
  class RevisionConflictException < ServiceError
    json_error RevisionConflictExceptionPayload, message: message, message_key: "message"
  end

  # Acceptance status of an asynchronously-recorded AWS service event.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::ServiceEventStatus, ServiceEventStatus,
    {Accepted, "ACCEPTED", "The event was accepted for asynchronous processing."},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Human-readable description of the exceeded quota.
    member message : ::String, "message"

    # Identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # Type of the resource affected.
    member resource_type : ::String, "resourceType"

    # Service Quotas identifier for the originating service.
    member service_code : ::String, "serviceCode"

    # Service Quotas identifier for the exceeded quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Human-readable description of the service-unavailable condition.
    member message : ::String, "message"

    # Advice to clients on when the call can be safely retried.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The service is temporarily unavailable. Retry the request after the time
  # in retryAfterSeconds.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message", http: true
  end

  # A user's subscription to a plan for an app.
  class Subscription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app that the subscription belongs to.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The opaque end-user identifier that the subscription belongs to.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The time when the subscription took effect.
    member effective_at : ::Time, "effectiveAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The fixed reference instant the recurring billing cycle is measured
    # from. It is set when the subscription first takes effect and stays
    # fixed as periods roll forward, so it is normally an older date than
    # the current period — not the start of the current period. For the
    # end of the current cycle, use `currentPeriodEndsAt` on
    # GetSubscriptionResponse (derived from this anchor and the billing
    # cycle) rather than this value.
    member billing_anchor_date : ::Time, "billingAnchorDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ID of the plan that the user is subscribed to.
    member plan_id : ::String, "planId"

    # The billing cycle of the subscription, such as monthly or annual.
    member billing_cycle : (AWS::AppMonetization::BillingCycle | ::String), "billingCycle", converter: AWS::AppMonetization::Converters::BillingCycle

    define_shape_methods
  end

  # A no-payment plan change and when it takes effect.
  class SubscriptionChange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The instant the change takes effect: a future period boundary for a
    # scheduled downgrade, or now for a change applied immediately or a
    # no-op.
    member effective_at : ::Time, "effectiveAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A subscriber count for a single value of the groupBy dimension.
  class SubscriptionGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the groupBy dimension for this row.
    member key : ::String, "key", required: true

    # **Required.**
    # The number of subscribers in this group.
    member count : ::Int32, "count", required: true

    define_shape_methods
  end

  # A summary of a user's subscription to a plan for an app, read from the
  # user's latest subscription record. While a change is scheduled, planId,
  # effectiveAt and billingCycle describe the scheduled change. Call
  # GetSubscription for the subscription in effect.
  class SubscriptionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app that the subscription belongs to.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The opaque end-user identifier that the subscription belongs to.
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The time when the subscription took effect.
    member effective_at : ::Time, "effectiveAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The fixed reference instant the recurring billing cycle is measured
    # from. It is set when the subscription first takes effect and stays
    # fixed as periods roll forward, so it is normally an older date than
    # the current period — not the start of the current period. The
    # resolved current-period end (`currentPeriodEndsAt`) is available on
    # GetSubscription for a single user; this summary carries only the
    # anchor.
    member billing_anchor_date : ::Time, "billingAnchorDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The ID of the plan on the user's latest subscription record. If a plan
    # change is scheduled, this is the plan the subscription moves to; if a
    # cancellation is scheduled or has taken effect, it is absent. Call
    # GetSubscription for the plan in effect.
    member plan_id : ::String, "planId"

    # The billing cycle of the subscription, such as monthly or annual.
    member billing_cycle : (AWS::AppMonetization::BillingCycle | ::String), "billingCycle", converter: AWS::AppMonetization::Converters::BillingCycle

    define_shape_methods
  end

  # Dimensions GetAppSubscriptionSummary can group and filter by.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::SubscriptionSummaryDimension, SubscriptionSummaryDimension,
    {Status, "STATUS", "Group by subscription status."},
    {Plan, "PLAN", "Group by plan."},
  )

  # Input for TagResource.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the app, pricing plan, billing metric or one-time price to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tags to add. A tag whose key already exists on the resource has its
    # value overwritten.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Output for TagResource.
  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A jurisdiction where the seller is registered to collect tax.
  class TaxRegistration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ISO 3166-1 alpha-2 country code.
    member country_code : ::String, "countryCode", required: true

    # **Required.**
    # The country-specific collection type (for example, "state_sales_tax",
    # "standard", or "simplified").
    member collection_type : ::String, "collectionType", required: true

    # The state or province code (for example, "NY" or "CA"). Required for
    # US and CA.
    member state : ::String, "state"

    # Which tax this registration is for, or which entity identifier it
    # carries (for example SALES_USE for a US state, VAT or GST elsewhere,
    # FEDERAL_EIN for a US employer identification number). Optional.
    member registration_type : (AWS::AppMonetization::TaxRegistrationType | ::String), "registrationType", converter: AWS::AppMonetization::Converters::TaxRegistrationType

    # The tax ID issued for this registration (permit number or tax
    # registration number). Optional.
    member registration_id : ::String, "registrationId"

    # Jurisdiction below the state, as a code rather than a name: a FIPS
    # code in the US, an IBGE code in Brazil. Requires state. Optional.
    member locality : ::String, "locality"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " country_code="
      @country_code.inspect(io)
      io << ", collection_type="
      @collection_type.inspect(io)
      io << ", state="
      io << "[REDACTED]"
      io << ", registration_type="
      @registration_type.inspect(io)
      io << ", registration_id="
      io << "[REDACTED]"
      io << ", locality="
      @locality.inspect(io)
      io << ">"
    end
  end

  # The tax a registration is for, or the entity identifier it carries. New
  # values may be added.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::TaxRegistrationType, TaxRegistrationType,
    {SalesUse, "SALES_USE", "US state sales and use tax."},
    {RetailDeliveryFee, "RETAIL_DELIVERY_FEE", "US state retail delivery fee (for example Colorado and Minnesota)."},
    {Vat, "VAT", "Value-added tax. Poland (PL) and Indonesia (ID) use it alongside their\nother types."},
    {VatOss, "VAT_OSS", "EU VAT One-Stop Shop."},
    {VatIoss, "VAT_IOSS", "EU VAT Import One-Stop Shop."},
    {Gst, "GST", "Goods and services tax."},
    {FederalEin, "FEDERAL_EIN", "US federal employer identification number. Identifies the entity; collects\nno tax."},
    {Cpf, "CPF", "Brazil (BR) individual taxpayer registry number."},
    {Cnpj, "CNPJ", "Brazil (BR) legal-entity registry number."},
    {Sst, "SST", "Malaysia (MY) sales and service tax."},
    {Tin, "TIN", "Malaysia (MY) taxpayer identification number."},
    {Nip, "NIP", "Tax identification number, used in Poland (PL) and Indonesia (ID)."},
    {Npwp, "NPWP", "Indonesia (ID) taxpayer identification number."},
    {Ncid, "NCID", "Indonesia (ID) tax registration type."},
  )

  # How often a third-party cost recurs. MONTHLY is the only value today.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::ThirdPartyCostFrequency, ThirdPartyCostFrequency,
    {Monthly, "MONTHLY", "The cost recurs every month."},
  )

  # A seller-declared, non-AWS recurring cost for an app. A flat monthly
  # charge that stands until the developer updates or removes it (no
  # proration, no usage scaling).
  class ThirdPartyCostItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the app the cost belongs to.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The ID of the cost.
    member cost_id : ::String, "costId", required: true

    # **Required.**
    # A human-readable label for the cost (for example, "Anthropic API").
    member label : ::String, "label", required: true

    # **Required.**
    # The flat monthly amount as a decimal string (for example, "12.50").
    member amount : ::String, "amount", required: true

    # **Required.**
    # How often the cost recurs. MONTHLY is the only value today.
    member frequency : (AWS::AppMonetization::ThirdPartyCostFrequency | ::String), "frequency", converter: AWS::AppMonetization::Converters::ThirdPartyCostFrequency, required: true

    # **Required.**
    # The currency of the amount. USD is the only supported currency.
    member currency : (AWS::AppMonetization::Currency | ::String), "currency", converter: AWS::AppMonetization::Converters::Currency, required: true

    # **Required.**
    # The time the cost was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time the cost was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A free-form description of the cost.
    member description : ::String, "description"

    # First month (YYYY-MM) the cost applies in. Absent means the cost has
    # no start month.
    member effective_from : ::String, "effectiveFrom"

    # Last month (YYYY-MM) the cost applies in. Absent means the cost has no
    # end month.
    member effective_to : ::String, "effectiveTo"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Human-readable description of the throttling condition.
    member message : ::String, "message"

    # Service Quotas identifier for the originating service.
    member service_code : ::String, "serviceCode"

    # Service Quotas identifier for the throttled quota.
    member quota_code : ::String, "quotaCode"

    # Advice to clients on when the call can be safely retried.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # One band of a tiered price or overage schedule: a unit range and the
  # per-unit price that applies within it.
  class TierBand
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The first unit covered by this band.
    member first_unit : ::Int64, "firstUnit", required: true

    # **Required.**
    # The per-unit price charged within this band.
    member unit_price : AWS::AppMonetization::Price, "unitPrice", required: true

    # The last unit covered by this band. Absent on the final, unbounded
    # band.
    member last_unit : ::Int64, "lastUnit"

    define_shape_methods
  end

  # How a tiered price or overage schedule prices units across its bands.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::TierSemantics, TierSemantics,
    {Graduated, "GRADUATED", "Each band's units are priced at that band's rate and summed."},
    {Volume, "VOLUME", "Every charged unit is priced at the rate of the band the total reached."},
  )

  # A tiered overage schedule: how usage beyond a plan's included allowance
  # is priced across bands.
  class TieredOverage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the bands price graduated (each band's units at its own rate,
    # summed) or volume (all charged units at the rate of the band reached).
    member semantics : (AWS::AppMonetization::TierSemantics | ::String), "semantics", converter: AWS::AppMonetization::Converters::TierSemantics, required: true

    # **Required.**
    # The ordered price bands, from lowest units to highest.
    member tiers : ::Array(AWS::AppMonetization::TierBand), "tiers", required: true

    define_shape_methods
  end

  # A tiered price schedule, selected by the `tiered` arm of
  # `AppQuotaConfig`. Bands count charged units past the free allowance, as
  # TieredOverage bands do. Unlike TieredOverage, which is an overage policy
  # on a flat grant, this is the metric's price model, and its free
  # allowance (includedQuantity) is set separately and may be 0 (tier-priced
  # from the first unit). GRADUATED prices the units within each band at
  # that band's rate and sums; VOLUME prices every charged unit at the rate
  # of the highest band reached.
  class TieredPrice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the bands price graduated (each band's units at its own rate,
    # summed) or volume (all charged units at the rate of the band reached).
    member semantics : (AWS::AppMonetization::TierSemantics | ::String), "semantics", converter: AWS::AppMonetization::Converters::TierSemantics, required: true

    # **Required.**
    # The ordered price bands, from lowest units to highest. Uses the same
    # TierBand shape (firstUnit/lastUnit/unitPrice) as tiered overage bands.
    member tiers : ::Array(AWS::AppMonetization::TierBand), "tiers", required: true

    define_shape_methods
  end

  # Price per use of one action.
  class UnitPrice
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # The price per use.
    member price : AWS::AppMonetization::Price, "price", required: true

    define_shape_methods
  end

  # Input for UntagResource.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ARN of the app, pricing plan, billing metric or one-time price to
    # remove tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Keys of the tags to remove. A key that is not on the resource is
    # ignored.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # Output for UntagResource.
  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Updates mutable fields on a payment registration. All top-level fields
  # are optional — omitting a field leaves the existing value unchanged.
  # Supplying a sub-structure (for example, developerAddress) replaces it
  # entirely. Status is immutable via this operation. For an app bound to a
  # payment registration the edit applies to that registration and therefore
  # to every app bound to it. With paymentRegistrationId the call instead
  # binds the app to that registration, or rebinds it from another one, and
  # carries no legal details.
  class UpdateAppPaymentRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app whose payment registration is updated.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # Binds the app to this payment registration, owned by the caller, or
    # rebinds it from another one. Cannot be combined with legal-detail or
    # contact members. Naming the registration the app already holds
    # succeeds without a write.
    member payment_registration_id : ::String, "paymentRegistrationId"

    # Your registered legal name.
    member legal_name : ::String, "legalName"

    # Your business address.
    member developer_address : AWS::AppMonetization::DeveloperAddress, "developerAddress"

    # Your tax registration number (for example, VAT, GST, or EIN).
    member tax_registration_number : ::String, "taxRegistrationNumber"

    # Your primary contact email for this registration, distinct from
    # supportEmail (the address shown to customers).
    member email : ::String, "email"

    # Your support email address, displayed in the invoice footer.
    member support_email : ::String, "supportEmail"

    # Customer-facing name (doing-business-as) shown to buyers on invoices,
    # distinct from legalName.
    member display_name : ::String, "displayName"

    # Customer-facing support phone number shown to buyers on invoices.
    member support_phone : ::String, "supportPhone"

    # Logo printed on the seller's invoices: raw PNG or JPEG bytes, up to
    # 100 KiB. The image type is detected from the bytes. Write-only: the
    # logo is not returned by GetAppPaymentRegistration.
    member invoice_logo : ::Bytes, "invoiceLogo", converter: AWS::JSON::Base64Converter

    # The jurisdictions where the seller is registered to collect tax.
    member tax_registrations : ::Array(AWS::AppMonetization::TaxRegistration), "taxRegistrations"

    # **Required.**
    # Required. The environment: live or sandbox.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, required: true, http: {location: :query, wire: "scope"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", payment_registration_id="
      @payment_registration_id.inspect(io)
      io << ", legal_name="
      io << "[REDACTED]"
      io << ", developer_address="
      io << "[REDACTED]"
      io << ", tax_registration_number="
      io << "[REDACTED]"
      io << ", email="
      io << "[REDACTED]"
      io << ", support_email="
      io << "[REDACTED]"
      io << ", display_name="
      io << "[REDACTED]"
      io << ", support_phone="
      io << "[REDACTED]"
      io << ", invoice_logo="
      io << "[REDACTED]"
      io << ", tax_registrations="
      io << "[REDACTED]"
      io << ", scope="
      @scope.inspect(io)
      io << ">"
    end
  end

  # Output for UpdateAppPaymentRegistration.
  class UpdateAppPaymentRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The app's updated payment registration.
    member app_payment_registration : AWS::AppMonetization::AppPaymentRegistration, "appPaymentRegistration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_payment_registration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for UpdateApp.
  class UpdateAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app to update. You can identify the app by either its ID
    # or its Amazon Resource Name (ARN). If you provide both, they must
    # refer to the same app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # A human-readable display name for the app.
    member name : ::String, "name"

    # The new description. An empty string clears it; omitting the member
    # keeps the current one.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the app. You can identify the app by
    # either its ID or its ARN. If you provide both, they must refer to the
    # same app. A sandbox ARN names the app's sandbox; if you also send
    # scope, the two must name the same environment.
    member identifier : ::String, "identifier", ignore_serialize: true, http: {location: :header, wire: "x-amz-monetization-resource-arn"}

    # The environment to act on: live or sandbox. Optional. You can name the
    # environment with this member, with a sandbox resource ARN, or both; if
    # you send both they must name the same environment, or the request is
    # rejected.
    member scope : (AWS::AppMonetization::RequestScope | ::String), "scope", converter: AWS::AppMonetization::Converters::RequestScope, ignore_serialize: true, http: {location: :query, wire: "scope"}

    # Optional cost-tracking configuration: the IAM role AWS App
    # Monetization uses to track this app's AWS costs. Passing a role also
    # requires permission for iam:PassRole on it. You can send it with or
    # without a new name or description.
    member cost_tracking : AWS::AppMonetization::CostTrackingConfiguration, "costTracking"

    define_shape_methods
  end

  # Output for UpdateApp.
  class UpdateAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated app.
    member app : AWS::AppMonetization::App, "app", required: true

    define_shape_methods
  end

  # Input for UpdateMetric. This operation carries no scope selector: metric
  # authoring always addresses the live app. The sandbox always runs the
  # live app's draft, so its metrics are read-only through this API. Read
  # them with GetMetric or ListMetrics using scope=sandbox or stage=DRAFT.
  class UpdateMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the metric to update.
    member metric_id : ::String, "metricId", ignore_serialize: true, required: true, http: {location: :label, wire: "metricId"}

    # A human-readable display name for the metric.
    member name : ::String, "name"

    # A description of what the metric measures.
    member description : ::String, "description"

    # The event type this metric aggregates.
    member event_type : ::String, "eventType"

    # The unit of measure for the metric (for example, "requests"), in
    # lowercase snake_case.
    member unit_name : ::String, "unitName"

    # The aggregation definition: filters, aggregation function, grouping,
    # and period.
    member definition : AWS::AppMonetization::MetricDefinition, "definition"

    define_shape_methods
  end

  # Output for UpdateMetric.
  class UpdateMetricResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated metric.
    member metric : AWS::AppMonetization::Metric, "metric", required: true

    define_shape_methods
  end

  # Input for UpdateOneTimePrice.
  class UpdateOneTimePriceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app the one-time price belongs to.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The ID of the one-time price to update.
    member one_time_price_id : ::String, "oneTimePriceId", ignore_serialize: true, required: true, http: {location: :label, wire: "oneTimePriceId"}

    # **Required.**
    # The new definition to apply to the one-time price, including its
    # display name, price, metric, and credited capacity.
    member definition : AWS::AppMonetization::OneTimePriceDefinition, "definition", required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request but does not return an error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Output for UpdateOneTimePrice.
  class UpdateOneTimePriceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated one-time price.
    member one_time_price : AWS::AppMonetization::OneTimePrice, "oneTimePrice", required: true

    define_shape_methods
  end

  # Input for UpdatePlan. This operation carries no scope selector: plan
  # authoring always addresses the live app. The sandbox always runs the
  # live app's draft, so its plans are read-only through this API. Read them
  # with GetPlan or ListPlans using scope=sandbox or stage=DRAFT.
  class UpdatePlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The identifier of the plan. AWS App Monetization generates this value
    # when you create the plan. It is unique within the app and is never
    # reused. Treat it as opaque.
    member plan_id : ::String, "planId", ignore_serialize: true, required: true, http: {location: :label, wire: "planId"}

    # **Required.**
    # The plan's updated pricing and packaging definition.
    member definition : AWS::AppMonetization::PlanDefinition, "definition", required: true

    define_shape_methods
  end

  # Output for UpdatePlan.
  class UpdatePlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated plan.
    member plan : AWS::AppMonetization::Plan, "plan", required: true

    define_shape_methods
  end

  # A usage total for a single value of the groupBy dimension.
  class UsageGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the groupBy dimension for this row.
    member key : ::String, "key", required: true

    # **Required.**
    # The number of usage events in this group.
    member usage : ::Int64, "usage", required: true

    # The name of the metric, when the summary is grouped by metric.
    member metric_name : ::String, "metricName"

    define_shape_methods
  end

  # Where an action's typical usage came from.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::UsageSource, UsageSource,
    {Estimate, "ESTIMATE", "An estimate, for an app that is not deployed or not measured."},
    {Measured, "MEASURED", "Measured on the deployed app."},
  )

  # How similar customers of one type are in how much they use the app.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::UsageSpread, UsageSpread,
    {Similar, "SIMILAR", "Customers of this type use the app about as much as each other."},
    {Normal, "NORMAL", "Usage differs as much as it does for a typical app."},
    {Varied, "VARIED", "The heaviest users use the app many times as much as the lightest."},
    {Extreme, "EXTREME", "A few customers use the app far more than the rest."},
  )

  # Dimensions GetAppUsageSummary can group and filter by. TIME groups by
  # UTC day.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::UsageSummaryDimension, UsageSummaryDimension,
    {Metric, "METRIC", "Group by metric."},
    {User, "USER", "Group by end user."},
    {Time, "TIME", "Group by UTC day."},
  )

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Human-readable description of what failed validation.
    member message : ::String, "message"

    # Machine-readable reason the request failed validation, so callers act
    # without parsing the message.
    member reason : (AWS::AppMonetization::ValidationExceptionReason | ::String), "reason", converter: AWS::AppMonetization::Converters::ValidationExceptionReason

    # The specific input fields that failed validation, when applicable.
    member field_list : ::Array(AWS::AppMonetization::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request failed input validation.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # An input field that failed validation, with the reason it failed.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the input field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # A human-readable description of why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Machine-readable reason a request failed validation.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", "The request named an operation the service does not recognize."},
    {CannotParse, "CANNOT_PARSE", "The request could not be parsed."},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", "One or more input fields failed validation."},
    {Other, "OTHER", "The request failed validation for a reason not covered by the other\nvalues."},
  )

  # What kind of value an app gives its users.
  ::AWS::Core.define_aws_enum(::AWS::AppMonetization::ValueKind, ValueKind,
    {Productivity, "PRODUCTIVITY", "It saves time or money, or each use has a dollar value."},
    {Experiential, "EXPERIENTIAL", "It is enjoyed for its own sake, such as entertainment or a hobby."},
  )
end
