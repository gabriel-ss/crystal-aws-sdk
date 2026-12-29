require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MarketplaceAgreement
  class AcceptAgreementApprovalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The approval decision for an agreement approval that the buyer's
    # organization requires.
    member buyer_agreement_approval_approver_input : AWS::MarketplaceAgreement::BuyerAgreementApprovalApproverInput, "buyerAgreementApprovalApproverInput"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " buyer_agreement_approval_approver_input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AcceptAgreementApprovalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AcceptAgreementCancellationRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement associated with the
    # cancellation request.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The unique identifier of the cancellation request to accept.
    member agreement_cancellation_request_id : ::String, "agreementCancellationRequestId", required: true

    define_shape_methods
  end

  class AcceptAgreementCancellationRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement associated with this
    # cancellation request.
    member agreement_id : ::String, "agreementId"

    # The unique identifier of the accepted cancellation request.
    member agreement_cancellation_request_id : ::String, "agreementCancellationRequestId"

    # The updated status of the cancellation request, which is `APPROVED`.
    member status : (AWS::MarketplaceAgreement::AgreementCancellationRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestStatus

    # The original reason code provided when the cancellation request was
    # created.
    member reason_code : (AWS::MarketplaceAgreement::AgreementCancellationRequestReasonCode | ::String), "reasonCode", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestReasonCode

    # The detailed description of the cancellation reason, if provided.
    member description : ::String, "description"

    # The date and time when the cancellation request was originally
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the cancellation request was accepted.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_id="
      @agreement_id.inspect(io)
      io << ", agreement_cancellation_request_id="
      @agreement_cancellation_request_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", reason_code="
      @reason_code.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class AcceptAgreementPaymentRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the payment request to accept.
    member payment_request_id : ::String, "paymentRequestId", required: true

    # **Required.**
    # The unique identifier of the agreement associated with the payment
    # request.
    member agreement_id : ::String, "agreementId", required: true

    # An optional purchase order reference that buyers can provide to
    # associate the payment request with their internal purchase order
    # system.
    member purchase_order_reference : ::String, "purchaseOrderReference"

    define_shape_methods
  end

  class AcceptAgreementPaymentRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the accepted payment request.
    member payment_request_id : ::String, "paymentRequestId"

    # The unique identifier of the agreement associated with this payment
    # request.
    member agreement_id : ::String, "agreementId"

    # The updated status of the payment request, which is `APPROVED`.
    member status : (AWS::MarketplaceAgreement::PaymentRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::PaymentRequestStatus

    # The descriptive name of the payment request.
    member name : ::String, "name"

    # The detailed description of the payment request, if provided.
    member description : ::String, "description"

    # The amount that was approved to be charged.
    member charge_amount : ::String, "chargeAmount"

    # The currency code for the charge amount.
    member currency_code : ::String, "currencyCode"

    # The date and time when the payment request was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the payment request was accepted.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_request_id="
      @payment_request_id.inspect(io)
      io << ", agreement_id="
      @agreement_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", charge_amount="
      @charge_amount.inspect(io)
      io << ", currency_code="
      @currency_code.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class AcceptAgreementRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement request.
    member agreement_request_id : ::String, "agreementRequestId", required: true

    # A list of purchase orders associated with accepting a marketplace
    # agreement request.
    member purchase_orders : ::Array(AWS::MarketplaceAgreement::PurchaseOrder), "purchaseOrders"

    define_shape_methods
  end

  class AcceptAgreementRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement created or modified by
    # accepting the agreement request.
    member agreement_id : ::String, "agreementId"

    define_shape_methods
  end

  # A subset of terms proposed by the proposer, which have been accepted by
  # the acceptor as part of agreement creation.
  module AcceptedTerm
    module Readers
      define_variant_readers(
        {as_legal_term, Variants::LegalTerm, AWS::MarketplaceAgreement::LegalTerm},
        {as_support_term, Variants::SupportTerm, AWS::MarketplaceAgreement::SupportTerm},
        {as_renewal_term, Variants::RenewalTerm, AWS::MarketplaceAgreement::RenewalTerm},
        {as_usage_based_pricing_term, Variants::UsageBasedPricingTerm, AWS::MarketplaceAgreement::UsageBasedPricingTerm},
        {as_configurable_upfront_pricing_term, Variants::ConfigurableUpfrontPricingTerm, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm},
        {as_byol_pricing_term, Variants::ByolPricingTerm, AWS::MarketplaceAgreement::ByolPricingTerm},
        {as_recurring_payment_term, Variants::RecurringPaymentTerm, AWS::MarketplaceAgreement::RecurringPaymentTerm},
        {as_validity_term, Variants::ValidityTerm, AWS::MarketplaceAgreement::ValidityTerm},
        {as_payment_schedule_term, Variants::PaymentScheduleTerm, AWS::MarketplaceAgreement::PaymentScheduleTerm},
        {as_free_trial_pricing_term, Variants::FreeTrialPricingTerm, AWS::MarketplaceAgreement::FreeTrialPricingTerm},
        {as_fixed_upfront_pricing_term, Variants::FixedUpfrontPricingTerm, AWS::MarketplaceAgreement::FixedUpfrontPricingTerm},
        {as_variable_payment_term, Variants::VariablePaymentTerm, AWS::MarketplaceAgreement::VariablePaymentTerm},
        {as_net_payment_term, Variants::NetPaymentTerm, AWS::MarketplaceAgreement::NetPaymentTerm},
        {as_discount_pricing_term, Variants::DiscountPricingTerm, AWS::MarketplaceAgreement::DiscountPricingTerm},
        {as_commitment_term, Variants::CommitmentTerm, AWS::MarketplaceAgreement::CommitmentTerm},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Defines the list of text agreements proposed to the acceptors. An
      # example is the end user license agreement (EULA).
      class LegalTerm
        getter value : AWS::MarketplaceAgreement::LegalTerm

        def initialize(@value : AWS::MarketplaceAgreement::LegalTerm)
        end

        include Readers
        override_variant_reader(as_legal_term, AWS::MarketplaceAgreement::LegalTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("legalTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines the customer support available for the acceptors when they
      # purchase the software.
      class SupportTerm
        getter value : AWS::MarketplaceAgreement::SupportTerm

        def initialize(@value : AWS::MarketplaceAgreement::SupportTerm)
        end

        include Readers
        override_variant_reader(as_support_term, AWS::MarketplaceAgreement::SupportTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("supportTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines that on graceful expiration of the agreement (when the
      # agreement ends on its pre-defined end date), a new agreement will be
      # created using the accepted terms on the existing agreement. In other
      # words, the agreement will be renewed. Presence of `RenewalTerm` in the
      # offer document means that auto-renewal is allowed. The acceptor will
      # have the option to accept or decline auto-renewal at the offer
      # acceptance/agreement creation. The acceptor can also change this flag
      # from `True` to `False` or `False` to `True`, within the limits set by
      # `LockoutPeriod` and `MaxRenewals`. Setting the flag to `True` doesn't
      # by itself guarantee that the agreement renews, because the proposer
      # can also opt out.
      class RenewalTerm
        getter value : AWS::MarketplaceAgreement::RenewalTerm

        def initialize(@value : AWS::MarketplaceAgreement::RenewalTerm)
        end

        include Readers
        override_variant_reader(as_renewal_term, AWS::MarketplaceAgreement::RenewalTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("renewalTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a usage-based pricing model (typically, pay-as-you-go
      # pricing), where the customers are charged based on product usage.
      class UsageBasedPricingTerm
        getter value : AWS::MarketplaceAgreement::UsageBasedPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::UsageBasedPricingTerm)
        end

        include Readers
        override_variant_reader(as_usage_based_pricing_term, AWS::MarketplaceAgreement::UsageBasedPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("usageBasedPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a prepaid payment model that allows buyers to configure the
      # entitlements they want to purchase and the duration.
      class ConfigurableUpfrontPricingTerm
        getter value : AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm)
        end

        include Readers
        override_variant_reader(as_configurable_upfront_pricing_term, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("configurableUpfrontPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Enables you and your customers to move your existing agreements to AWS
      # Marketplace. The customer won't be charged for product usage in AWS
      # Marketplace because they already paid for the product outside of AWS
      # Marketplace.
      class ByolPricingTerm
        getter value : AWS::MarketplaceAgreement::ByolPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::ByolPricingTerm)
        end

        include Readers
        override_variant_reader(as_byol_pricing_term, AWS::MarketplaceAgreement::ByolPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("byolPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a pricing model where customers are charged a fixed recurring
      # price at the end of each billing period.
      class RecurringPaymentTerm
        getter value : AWS::MarketplaceAgreement::RecurringPaymentTerm

        def initialize(@value : AWS::MarketplaceAgreement::RecurringPaymentTerm)
        end

        include Readers
        override_variant_reader(as_recurring_payment_term, AWS::MarketplaceAgreement::RecurringPaymentTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("recurringPaymentTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines the conditions that will keep an agreement created from this
      # offer valid.
      class ValidityTerm
        getter value : AWS::MarketplaceAgreement::ValidityTerm

        def initialize(@value : AWS::MarketplaceAgreement::ValidityTerm)
        end

        include Readers
        override_variant_reader(as_validity_term, AWS::MarketplaceAgreement::ValidityTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("validityTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines an installment-based pricing model where customers are charged
      # a fixed price on different dates during the agreement validity period.
      # This is used most commonly for flexible payment schedule pricing.
      class PaymentScheduleTerm
        getter value : AWS::MarketplaceAgreement::PaymentScheduleTerm

        def initialize(@value : AWS::MarketplaceAgreement::PaymentScheduleTerm)
        end

        include Readers
        override_variant_reader(as_payment_schedule_term, AWS::MarketplaceAgreement::PaymentScheduleTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("paymentScheduleTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a short-term free pricing model where the buyers aren't
      # charged anything within a specified limit.
      class FreeTrialPricingTerm
        getter value : AWS::MarketplaceAgreement::FreeTrialPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::FreeTrialPricingTerm)
        end

        include Readers
        override_variant_reader(as_free_trial_pricing_term, AWS::MarketplaceAgreement::FreeTrialPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("freeTrialPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a pre-paid pricing model where the customers are charged a
      # fixed upfront amount.
      class FixedUpfrontPricingTerm
        getter value : AWS::MarketplaceAgreement::FixedUpfrontPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::FixedUpfrontPricingTerm)
        end

        include Readers
        override_variant_reader(as_fixed_upfront_pricing_term, AWS::MarketplaceAgreement::FixedUpfrontPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("fixedUpfrontPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a payment model where sellers can submit variable payment
      # requests up to a maximum charge amount, with configurable approval
      # strategies and expiration timelines.
      class VariablePaymentTerm
        getter value : AWS::MarketplaceAgreement::VariablePaymentTerm

        def initialize(@value : AWS::MarketplaceAgreement::VariablePaymentTerm)
        end

        include Readers
        override_variant_reader(as_variable_payment_term, AWS::MarketplaceAgreement::VariablePaymentTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("variablePaymentTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines the net payment due period for the agreement, specifying when
      # payment is due after an invoice is issued.
      class NetPaymentTerm
        getter value : AWS::MarketplaceAgreement::NetPaymentTerm

        def initialize(@value : AWS::MarketplaceAgreement::NetPaymentTerm)
        end

        include Readers
        override_variant_reader(as_net_payment_term, AWS::MarketplaceAgreement::NetPaymentTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("netPaymentTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The percentage discounts that a `PrincipalPurchaseAgreement` applies
      # to the buyer's base-offer prices for the covered products and
      # dimensions.
      class DiscountPricingTerm
        getter value : AWS::MarketplaceAgreement::DiscountPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::DiscountPricingTerm)
        end

        include Readers
        override_variant_reader(as_discount_pricing_term, AWS::MarketplaceAgreement::DiscountPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("discountPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines the total pre-tax amount that the acceptor commits to spend
      # over the duration of the agreement. Charges under the other accepted
      # terms count toward the commitment. If those charges' total is less
      # than the commitment by the end of the agreement, the acceptor is
      # billed for the difference.
      class CommitmentTerm
        getter value : AWS::MarketplaceAgreement::CommitmentTerm

        def initialize(@value : AWS::MarketplaceAgreement::CommitmentTerm)
        end

        include Readers
        override_variant_reader(as_commitment_term, AWS::MarketplaceAgreement::CommitmentTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("commitmentTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::LegalTerm | Variants::SupportTerm | Variants::RenewalTerm | Variants::UsageBasedPricingTerm | Variants::ConfigurableUpfrontPricingTerm | Variants::ByolPricingTerm | Variants::RecurringPaymentTerm | Variants::ValidityTerm | Variants::PaymentScheduleTerm | Variants::FreeTrialPricingTerm | Variants::FixedUpfrontPricingTerm | Variants::VariablePaymentTerm | Variants::NetPaymentTerm | Variants::DiscountPricingTerm | Variants::CommitmentTerm | Unknown

    define_variant_factories(
      {legal_term, LegalTerm, AWS::MarketplaceAgreement::LegalTerm},
      {support_term, SupportTerm, AWS::MarketplaceAgreement::SupportTerm},
      {renewal_term, RenewalTerm, AWS::MarketplaceAgreement::RenewalTerm},
      {usage_based_pricing_term, UsageBasedPricingTerm, AWS::MarketplaceAgreement::UsageBasedPricingTerm},
      {configurable_upfront_pricing_term, ConfigurableUpfrontPricingTerm, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm},
      {byol_pricing_term, ByolPricingTerm, AWS::MarketplaceAgreement::ByolPricingTerm},
      {recurring_payment_term, RecurringPaymentTerm, AWS::MarketplaceAgreement::RecurringPaymentTerm},
      {validity_term, ValidityTerm, AWS::MarketplaceAgreement::ValidityTerm},
      {payment_schedule_term, PaymentScheduleTerm, AWS::MarketplaceAgreement::PaymentScheduleTerm},
      {free_trial_pricing_term, FreeTrialPricingTerm, AWS::MarketplaceAgreement::FreeTrialPricingTerm},
      {fixed_upfront_pricing_term, FixedUpfrontPricingTerm, AWS::MarketplaceAgreement::FixedUpfrontPricingTerm},
      {variable_payment_term, VariablePaymentTerm, AWS::MarketplaceAgreement::VariablePaymentTerm},
      {net_payment_term, NetPaymentTerm, AWS::MarketplaceAgreement::NetPaymentTerm},
      {discount_pricing_term, DiscountPricingTerm, AWS::MarketplaceAgreement::DiscountPricingTerm},
      {commitment_term, CommitmentTerm, AWS::MarketplaceAgreement::CommitmentTerm},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "legalTerm"                      then Variants::LegalTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::LegalTerm))
                 when "supportTerm"                    then Variants::SupportTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::SupportTerm))
                 when "renewalTerm"                    then Variants::RenewalTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::RenewalTerm))
                 when "usageBasedPricingTerm"          then Variants::UsageBasedPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::UsageBasedPricingTerm))
                 when "configurableUpfrontPricingTerm" then Variants::ConfigurableUpfrontPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm))
                 when "byolPricingTerm"                then Variants::ByolPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::ByolPricingTerm))
                 when "recurringPaymentTerm"           then Variants::RecurringPaymentTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::RecurringPaymentTerm))
                 when "validityTerm"                   then Variants::ValidityTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::ValidityTerm))
                 when "paymentScheduleTerm"            then Variants::PaymentScheduleTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::PaymentScheduleTerm))
                 when "freeTrialPricingTerm"           then Variants::FreeTrialPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::FreeTrialPricingTerm))
                 when "fixedUpfrontPricingTerm"        then Variants::FixedUpfrontPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::FixedUpfrontPricingTerm))
                 when "variablePaymentTerm"            then Variants::VariablePaymentTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::VariablePaymentTerm))
                 when "netPaymentTerm"                 then Variants::NetPaymentTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::NetPaymentTerm))
                 when "discountPricingTerm"            then Variants::DiscountPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::DiscountPricingTerm))
                 when "commitmentTerm"                 then Variants::CommitmentTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::CommitmentTerm))
                 else                                       (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AcceptedTerm", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AcceptedTerm", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The details of the party accepting the agreement terms. This is commonly
  # the buyer for `PurchaseAgreement`.
  class Acceptor
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The AWS account ID of the acceptor.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  # The contact information of the acceptor.
  class AcceptorContact
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The first name of the acceptor contact.
    member first_name : ::String, "firstName", required: true

    # **Required.**
    # The last name of the acceptor contact.
    member last_name : ::String, "lastName", required: true

    # **Required.**
    # The email address of the acceptor contact.
    member email_address : ::String, "emailAddress", required: true

    # **Required.**
    # The name of the company that the acceptor contact represents.
    member company_name : ::String, "companyName", required: true

    # **Required.**
    # The ISO-3166 two-letter country code for the acceptor contact.
    member country_code : ::String, "countryCode", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", email_address="
      io << "[REDACTED]"
      io << ", company_name="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the error.
    member request_id : ::String, "requestId"

    # Description of the error.
    member message : ::String, "message"

    # The reason for the access denied exception.
    member reason : (AWS::MarketplaceAgreement::AccessDeniedExceptionReason | ::String), "reason", converter: AWS::MarketplaceAgreement::Converters::AccessDeniedExceptionReason

    define_shape_methods
  end

  # User does not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::AccessDeniedExceptionReason, AccessDeniedExceptionReason,
    {InvalidAccountState, "INVALID_ACCOUNT_STATE", ""},
    {DeniedByPrivateMarketplacePolicy, "DENIED_BY_PRIVATE_MARKETPLACE_POLICY", ""},
    {FailedKycCompliance, "FAILED_KYC_COMPLIANCE", ""},
    {MissingMfa, "MISSING_MFA", ""},
    {InvalidAccess, "INVALID_ACCESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::AgreementApprovalPartyType, AgreementApprovalPartyType,
    {Requester, "REQUESTER", ""},
    {AwsOrganizationAdmin, "AWS_ORGANIZATION_ADMIN", ""},
  )

  # An approval plan that applies to an agreement request.
  module AgreementApprovalPlan
    module Readers
      define_variant_readers(
        {as_buyer_agreement_approval_plan, Variants::BuyerAgreementApprovalPlan, AWS::MarketplaceAgreement::BuyerAgreementApprovalPlan},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An approval plan that the buyer's organization requires.
      class BuyerAgreementApprovalPlan
        getter value : AWS::MarketplaceAgreement::BuyerAgreementApprovalPlan

        def initialize(@value : AWS::MarketplaceAgreement::BuyerAgreementApprovalPlan)
        end

        include Readers
        override_variant_reader(as_buyer_agreement_approval_plan, AWS::MarketplaceAgreement::BuyerAgreementApprovalPlan)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("buyerAgreementApprovalPlan")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::BuyerAgreementApprovalPlan | Unknown

    define_variant_factories(
      {buyer_agreement_approval_plan, BuyerAgreementApprovalPlan, AWS::MarketplaceAgreement::BuyerAgreementApprovalPlan},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "buyerAgreementApprovalPlan" then Variants::BuyerAgreementApprovalPlan.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::BuyerAgreementApprovalPlan))
                 else                                   (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AgreementApprovalPlan", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AgreementApprovalPlan", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The approval plan to start an agreement approval for.
  module AgreementApprovalPlanInput
    module Readers
      define_variant_readers(
        {as_buyer_agreement_approval_plan_input, Variants::BuyerAgreementApprovalPlanInput, AWS::MarketplaceAgreement::BuyerAgreementApprovalPlanInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An approval plan that the buyer's organization requires.
      class BuyerAgreementApprovalPlanInput
        getter value : AWS::MarketplaceAgreement::BuyerAgreementApprovalPlanInput

        def initialize(@value : AWS::MarketplaceAgreement::BuyerAgreementApprovalPlanInput)
        end

        include Readers
        override_variant_reader(as_buyer_agreement_approval_plan_input, AWS::MarketplaceAgreement::BuyerAgreementApprovalPlanInput)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("buyerAgreementApprovalPlanInput")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::BuyerAgreementApprovalPlanInput | Unknown

    define_variant_factories(
      {buyer_agreement_approval_plan_input, BuyerAgreementApprovalPlanInput, AWS::MarketplaceAgreement::BuyerAgreementApprovalPlanInput},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "buyerAgreementApprovalPlanInput" then Variants::BuyerAgreementApprovalPlanInput.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::BuyerAgreementApprovalPlanInput))
                 else                                        (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AgreementApprovalPlanInput", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AgreementApprovalPlanInput", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # A summary of the proposal received from the proposer.
  class AgreementApprovalProposalSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the offer in AWS Marketplace.
    member offer_id : ::String, "offerId", required: true

    # **Required.**
    # The visibility of the offer. Valid values are `PUBLIC` and `PRIVATE`.
    member visibility_scope : (AWS::MarketplaceAgreement::OfferVisibilityScope | ::String), "visibilityScope", converter: AWS::MarketplaceAgreement::Converters::OfferVisibilityScope, required: true

    # A unique identifier for the offer set containing this offer.
    member offer_set_id : ::String, "offerSetId"

    # The list of resources involved in the agreement.
    member resources : ::Array(AWS::MarketplaceAgreement::AgreementApprovalResource), "resources"

    define_shape_methods
  end

  # Details of the party proposing the agreement terms. This is commonly the
  # seller for `PurchaseAgreement`.
  class AgreementApprovalProposer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AWS account ID of the proposer.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The legal name of the proposer.
    member legal_name : ::String, "legalName", required: true

    define_shape_methods
  end

  # A purchase order reference for a charge on the agreement request.
  class AgreementApprovalPurchaseOrder
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the charge to associate the purchase order
    # with. Use `GetAgreementRequest` to retrieve the charges of the
    # agreement request.
    member charge_id : ::String, "chargeId", required: true

    # The purchase order reference to associate with the charge.
    member purchase_order_reference : ::String, "purchaseOrderReference"

    define_shape_methods
  end

  # The account that started an agreement approval.
  class AgreementApprovalRequester
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AWS account ID of the requester, which is the buyer of the
    # agreement request.
    member account_id : ::String, "accountId", required: true

    define_shape_methods
  end

  # A resource involved in the agreement, such as a product.
  class AgreementApprovalResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the resource.
    member id : ::String, "id", required: true

    # **Required.**
    # Type of the resource, which is the product (for example,
    # `SaaSProduct`, `AmiProduct`, `ContainerProduct`).
    member type_ : ::String, "type", required: true

    # **Required.**
    # The name of the product.
    member name : ::String, "name", required: true

    # Whether the product is deployed on AWS (for example, `DEPLOYED`).
    member deployed_on_aws : ::String, "deployedOnAws"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::AgreementApprovalStatus, AgreementApprovalStatus,
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {Expired, "EXPIRED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Summary view of an agreement approval.
  class AgreementApprovalSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the agreement approval. The only value is
    # `BUYER_AGREEMENT_APPROVAL`, an approval that the buyer's organization
    # requires before the agreement request can be accepted.
    member approval_type : (AWS::MarketplaceAgreement::AgreementApprovalType | ::String), "approvalType", converter: AWS::MarketplaceAgreement::Converters::AgreementApprovalType, required: true

    # **Required.**
    # The unique identifier of the agreement request that the agreement
    # approval is for.
    member agreement_request_id : ::String, "agreementRequestId", required: true

    # **Required.**
    # The unique identifier of the agreement approval.
    member agreement_approval_id : ::String, "agreementApprovalId", required: true

    # **Required.**
    # The descriptive name of the agreement approval.
    member name : ::String, "name", required: true

    # **Required.**
    # The current status of the agreement approval. Possible values include
    # `PENDING_APPROVAL`, `APPROVED`, `REJECTED`, `EXPIRED`, and
    # `CANCELLED`.
    member status : (AWS::MarketplaceAgreement::AgreementApprovalStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementApprovalStatus, required: true

    # **Required.**
    # The date and time when the agreement approval was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the agreement approval was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time by which the agreement approval must be completed.
    member approval_needed_by : ::Time, "approvalNeededBy", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time when approvers could start acting on the agreement
    # approval.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the agreement approval expires if it isn't
    # approved or rejected.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::AgreementApprovalType, AgreementApprovalType,
    {BuyerAgreementApproval, "BUYER_AGREEMENT_APPROVAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::AgreementCancellationRequestReasonCode, AgreementCancellationRequestReasonCode,
    {IncorrectTermsAccepted, "INCORRECT_TERMS_ACCEPTED", ""},
    {ReplacingAgreement, "REPLACING_AGREEMENT", ""},
    {TestAgreement, "TEST_AGREEMENT", ""},
    {AlternativeProcurementChannel, "ALTERNATIVE_PROCUREMENT_CHANNEL", ""},
    {ProductDiscontinued, "PRODUCT_DISCONTINUED", ""},
    {UnintendedRenewal, "UNINTENDED_RENEWAL", ""},
    {BuyerDissatisfaction, "BUYER_DISSATISFACTION", ""},
    {Other, "OTHER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::AgreementCancellationRequestStatus, AgreementCancellationRequestStatus,
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {Cancelled, "CANCELLED", ""},
    {ValidationFailed, "VALIDATION_FAILED", ""},
  )

  # Summary view of an agreement cancellation request.
  class AgreementCancellationRequestSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the cancellation request.
    member agreement_cancellation_request_id : ::String, "agreementCancellationRequestId"

    # The unique identifier of the agreement associated with this
    # cancellation request.
    member agreement_id : ::String, "agreementId"

    # The current status of the cancellation request. Possible values
    # include `PENDING_APPROVAL`, `APPROVED`, `REJECTED`, `CANCELLED`, and
    # `VALIDATION_FAILED`.
    member status : (AWS::MarketplaceAgreement::AgreementCancellationRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestStatus

    # The reason code provided for the cancellation.
    member reason_code : (AWS::MarketplaceAgreement::AgreementCancellationRequestReasonCode | ::String), "reasonCode", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestReasonCode

    # The type of agreement.
    member agreement_type : ::String, "agreementType"

    # The catalog in which the agreement was created.
    member catalog : ::String, "catalog"

    # The date and time when the cancellation request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the cancellation request was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Represents an entitlement associated with an agreement, including the
  # provisioning status, resource, and type.
  class AgreementEntitlement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The resource that the entitlement is provisioned to, such as a
    # product.
    member resource : AWS::MarketplaceAgreement::Resource, "resource"

    # The type of entitlement.
    member type_ : ::String, "type"

    # A short-lived token required by acceptors to register their account
    # with the product provider. The token is only valid for 30 minutes
    # after creation and is only applicable for purchase agreements.
    member registration_token : ::String, "registrationToken"

    # The current state of an entitlement.
    member status : (AWS::MarketplaceAgreement::AgreementEntitlementStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementEntitlementStatus

    # Provides more information about the status of an entitlement.
    member status_reason_code : (AWS::MarketplaceAgreement::AgreementEntitlementStatusReasonCode | ::String), "statusReasonCode", converter: AWS::MarketplaceAgreement::Converters::AgreementEntitlementStatusReasonCode

    # The Amazon Resource Name (ARN) of the AWS License Manager license
    # associated with the entitlement.
    member license_arn : ::String, "licenseArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource="
      @resource.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", registration_token="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", status_reason_code="
      @status_reason_code.inspect(io)
      io << ", license_arn="
      @license_arn.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::AgreementEntitlementStatus, AgreementEntitlementStatus,
    {Provisioned, "PROVISIONED", ""},
    {Scheduled, "SCHEDULED", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
    {Deprovisioned, "DEPROVISIONED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::AgreementEntitlementStatusReasonCode, AgreementEntitlementStatusReasonCode,
    {ProvisioningInProgress, "PROVISIONING_IN_PROGRESS", ""},
    {FutureStartDate, "FUTURE_START_DATE", ""},
    {InvalidPaymentInstrument, "INVALID_PAYMENT_INSTRUMENT", ""},
    {IncompatibleCurrency, "INCOMPATIBLE_CURRENCY", ""},
    {AccountSuspended, "ACCOUNT_SUSPENDED", ""},
    {UnsupportedOperation, "UNSUPPORTED_OPERATION", ""},
    {AgreementInactive, "AGREEMENT_INACTIVE", ""},
    {AgreementActive, "AGREEMENT_ACTIVE", ""},
    {ProductRestricted, "PRODUCT_RESTRICTED", ""},
    {DeprovisioningInProgress, "DEPROVISIONING_IN_PROGRESS", ""},
  )

  # A summary of grouped billing data for an agreement invoice line item.
  class AgreementInvoiceLineItemGroupSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId"

    # The identifier of the invoice for this group.
    member invoice_id : ::String, "invoiceId"

    # Monetary amounts for this invoice group.
    member pricing_currency_amount : AWS::MarketplaceAgreement::PricingCurrencyAmount, "pricingCurrencyAmount"

    # The billing period associated with this group.
    member invoice_billing_period : AWS::MarketplaceAgreement::InvoiceBillingPeriod, "invoiceBillingPeriod"

    # The timestamp when the invoice containing this group was created.
    member issued_time : ::Time, "issuedTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of invoice. Valid values are `INVOICE` and `CREDIT_MEMO`.
    member invoice_type : (AWS::MarketplaceAgreement::InvoiceType | ::String), "invoiceType", converter: AWS::MarketplaceAgreement::Converters::InvoiceType

    # The entity that issues the invoice.
    member invoicing_entity : AWS::MarketplaceAgreement::InvoicingEntity, "invoicingEntity"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::AgreementRequestStatus, AgreementRequestStatus,
    {Draft, "DRAFT", ""},
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Approved, "APPROVED", ""},
    {Accepted, "ACCEPTED", ""},
    {Rejected, "REJECTED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Summary view of an agreement request.
  class AgreementRequestSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement request.
    member agreement_request_id : ::String, "agreementRequestId"

    # The type of agreement (for example, `PurchaseAgreement`).
    member agreement_type : ::String, "agreementType"

    # The current status of the agreement request. Possible values include
    # `DRAFT`, `PENDING_APPROVAL`, `APPROVED`, `ACCEPTED`, `REJECTED`, and
    # `CANCELLED`.
    member status : (AWS::MarketplaceAgreement::AgreementRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementRequestStatus

    # The unique identifier of the agreement that the agreement request is
    # for.
    member agreement_id : ::String, "agreementId"

    # A summary of the proposal received from the proposer.
    member proposal_summary : AWS::MarketplaceAgreement::ProposalSummary, "proposalSummary"

    define_shape_methods
  end

  # A subset of terms proposed by the proposer, which have been requested by
  # the acceptor as part of the agreement request.
  module AgreementRequestTerm
    module Readers
      define_variant_readers(
        {as_legal_term, Variants::LegalTerm, AWS::MarketplaceAgreement::LegalTerm},
        {as_support_term, Variants::SupportTerm, AWS::MarketplaceAgreement::SupportTerm},
        {as_renewal_term, Variants::RenewalTerm, AWS::MarketplaceAgreement::RenewalTerm},
        {as_usage_based_pricing_term, Variants::UsageBasedPricingTerm, AWS::MarketplaceAgreement::UsageBasedPricingTerm},
        {as_configurable_upfront_pricing_term, Variants::ConfigurableUpfrontPricingTerm, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm},
        {as_byol_pricing_term, Variants::ByolPricingTerm, AWS::MarketplaceAgreement::ByolPricingTerm},
        {as_recurring_payment_term, Variants::RecurringPaymentTerm, AWS::MarketplaceAgreement::RecurringPaymentTerm},
        {as_validity_term, Variants::ValidityTerm, AWS::MarketplaceAgreement::ValidityTerm},
        {as_payment_schedule_term, Variants::PaymentScheduleTerm, AWS::MarketplaceAgreement::PaymentScheduleTerm},
        {as_free_trial_pricing_term, Variants::FreeTrialPricingTerm, AWS::MarketplaceAgreement::FreeTrialPricingTerm},
        {as_fixed_upfront_pricing_term, Variants::FixedUpfrontPricingTerm, AWS::MarketplaceAgreement::FixedUpfrontPricingTerm},
        {as_variable_payment_term, Variants::VariablePaymentTerm, AWS::MarketplaceAgreement::VariablePaymentTerm},
        {as_net_payment_term, Variants::NetPaymentTerm, AWS::MarketplaceAgreement::NetPaymentTerm},
        {as_discount_pricing_term, Variants::DiscountPricingTerm, AWS::MarketplaceAgreement::DiscountPricingTerm},
        {as_commitment_term, Variants::CommitmentTerm, AWS::MarketplaceAgreement::CommitmentTerm},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Defines the list of text agreements proposed to the acceptors. An
      # example is the end user license agreement (EULA).
      class LegalTerm
        getter value : AWS::MarketplaceAgreement::LegalTerm

        def initialize(@value : AWS::MarketplaceAgreement::LegalTerm)
        end

        include Readers
        override_variant_reader(as_legal_term, AWS::MarketplaceAgreement::LegalTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("legalTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines the customer support available for the acceptors when they
      # purchase the software.
      class SupportTerm
        getter value : AWS::MarketplaceAgreement::SupportTerm

        def initialize(@value : AWS::MarketplaceAgreement::SupportTerm)
        end

        include Readers
        override_variant_reader(as_support_term, AWS::MarketplaceAgreement::SupportTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("supportTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines that on graceful expiration of the agreement (when the
      # agreement ends on its pre-defined end date), a new agreement will be
      # created using the accepted terms on the existing agreement. In other
      # words, the agreement will be renewed. Presence of `RenewalTerm` in the
      # offer document means that auto-renewal is allowed. The acceptor will
      # have the option to accept or decline auto-renewal at the offer
      # acceptance/agreement creation. The acceptor can also change this flag
      # from `True` to `False` or `False` to `True`, within the limits set by
      # `LockoutPeriod` and `MaxRenewals`. Setting the flag to `True` doesn't
      # by itself guarantee that the agreement renews, because the proposer
      # can also opt out.
      class RenewalTerm
        getter value : AWS::MarketplaceAgreement::RenewalTerm

        def initialize(@value : AWS::MarketplaceAgreement::RenewalTerm)
        end

        include Readers
        override_variant_reader(as_renewal_term, AWS::MarketplaceAgreement::RenewalTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("renewalTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a usage-based pricing model (typically, pay-as-you-go
      # pricing), where the customers are charged based on product usage.
      class UsageBasedPricingTerm
        getter value : AWS::MarketplaceAgreement::UsageBasedPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::UsageBasedPricingTerm)
        end

        include Readers
        override_variant_reader(as_usage_based_pricing_term, AWS::MarketplaceAgreement::UsageBasedPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("usageBasedPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a prepaid payment model that allows buyers to configure the
      # entitlements they want to purchase and the duration.
      class ConfigurableUpfrontPricingTerm
        getter value : AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm)
        end

        include Readers
        override_variant_reader(as_configurable_upfront_pricing_term, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("configurableUpfrontPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Enables you and your customers to move your existing agreements to AWS
      # Marketplace. The customer won't be charged for product usage in AWS
      # Marketplace because they already paid for the product outside of AWS
      # Marketplace.
      class ByolPricingTerm
        getter value : AWS::MarketplaceAgreement::ByolPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::ByolPricingTerm)
        end

        include Readers
        override_variant_reader(as_byol_pricing_term, AWS::MarketplaceAgreement::ByolPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("byolPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a pricing model where customers are charged a fixed recurring
      # price at the end of each billing period.
      class RecurringPaymentTerm
        getter value : AWS::MarketplaceAgreement::RecurringPaymentTerm

        def initialize(@value : AWS::MarketplaceAgreement::RecurringPaymentTerm)
        end

        include Readers
        override_variant_reader(as_recurring_payment_term, AWS::MarketplaceAgreement::RecurringPaymentTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("recurringPaymentTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines the conditions that will keep an agreement created from this
      # offer valid.
      class ValidityTerm
        getter value : AWS::MarketplaceAgreement::ValidityTerm

        def initialize(@value : AWS::MarketplaceAgreement::ValidityTerm)
        end

        include Readers
        override_variant_reader(as_validity_term, AWS::MarketplaceAgreement::ValidityTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("validityTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines an installment-based pricing model where customers are charged
      # a fixed price on different dates during the agreement validity period.
      # This is used most commonly for flexible payment schedule pricing.
      class PaymentScheduleTerm
        getter value : AWS::MarketplaceAgreement::PaymentScheduleTerm

        def initialize(@value : AWS::MarketplaceAgreement::PaymentScheduleTerm)
        end

        include Readers
        override_variant_reader(as_payment_schedule_term, AWS::MarketplaceAgreement::PaymentScheduleTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("paymentScheduleTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a short-term free pricing model where the buyers aren't
      # charged anything within a specified limit.
      class FreeTrialPricingTerm
        getter value : AWS::MarketplaceAgreement::FreeTrialPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::FreeTrialPricingTerm)
        end

        include Readers
        override_variant_reader(as_free_trial_pricing_term, AWS::MarketplaceAgreement::FreeTrialPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("freeTrialPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a pre-paid pricing model where the customers are charged a
      # fixed upfront amount.
      class FixedUpfrontPricingTerm
        getter value : AWS::MarketplaceAgreement::FixedUpfrontPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::FixedUpfrontPricingTerm)
        end

        include Readers
        override_variant_reader(as_fixed_upfront_pricing_term, AWS::MarketplaceAgreement::FixedUpfrontPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("fixedUpfrontPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines a payment model where sellers can submit variable payment
      # requests up to a maximum charge amount, with configurable approval
      # strategies and expiration timelines.
      class VariablePaymentTerm
        getter value : AWS::MarketplaceAgreement::VariablePaymentTerm

        def initialize(@value : AWS::MarketplaceAgreement::VariablePaymentTerm)
        end

        include Readers
        override_variant_reader(as_variable_payment_term, AWS::MarketplaceAgreement::VariablePaymentTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("variablePaymentTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines the net payment due period for the agreement, specifying when
      # payment is due after an invoice is issued.
      class NetPaymentTerm
        getter value : AWS::MarketplaceAgreement::NetPaymentTerm

        def initialize(@value : AWS::MarketplaceAgreement::NetPaymentTerm)
        end

        include Readers
        override_variant_reader(as_net_payment_term, AWS::MarketplaceAgreement::NetPaymentTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("netPaymentTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The percentage discounts that a `PrincipalPurchaseAgreement` applies
      # to the buyer's base-offer prices for the covered products and
      # dimensions.
      class DiscountPricingTerm
        getter value : AWS::MarketplaceAgreement::DiscountPricingTerm

        def initialize(@value : AWS::MarketplaceAgreement::DiscountPricingTerm)
        end

        include Readers
        override_variant_reader(as_discount_pricing_term, AWS::MarketplaceAgreement::DiscountPricingTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("discountPricingTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # Defines the total pre-tax amount that the acceptor commits to spend
      # over the duration of the agreement. Charges under the other accepted
      # terms count toward the commitment. If those charges' total is less
      # than the commitment by the end of the agreement, the acceptor is
      # billed for the difference.
      class CommitmentTerm
        getter value : AWS::MarketplaceAgreement::CommitmentTerm

        def initialize(@value : AWS::MarketplaceAgreement::CommitmentTerm)
        end

        include Readers
        override_variant_reader(as_commitment_term, AWS::MarketplaceAgreement::CommitmentTerm)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("commitmentTerm")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::LegalTerm | Variants::SupportTerm | Variants::RenewalTerm | Variants::UsageBasedPricingTerm | Variants::ConfigurableUpfrontPricingTerm | Variants::ByolPricingTerm | Variants::RecurringPaymentTerm | Variants::ValidityTerm | Variants::PaymentScheduleTerm | Variants::FreeTrialPricingTerm | Variants::FixedUpfrontPricingTerm | Variants::VariablePaymentTerm | Variants::NetPaymentTerm | Variants::DiscountPricingTerm | Variants::CommitmentTerm | Unknown

    define_variant_factories(
      {legal_term, LegalTerm, AWS::MarketplaceAgreement::LegalTerm},
      {support_term, SupportTerm, AWS::MarketplaceAgreement::SupportTerm},
      {renewal_term, RenewalTerm, AWS::MarketplaceAgreement::RenewalTerm},
      {usage_based_pricing_term, UsageBasedPricingTerm, AWS::MarketplaceAgreement::UsageBasedPricingTerm},
      {configurable_upfront_pricing_term, ConfigurableUpfrontPricingTerm, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm},
      {byol_pricing_term, ByolPricingTerm, AWS::MarketplaceAgreement::ByolPricingTerm},
      {recurring_payment_term, RecurringPaymentTerm, AWS::MarketplaceAgreement::RecurringPaymentTerm},
      {validity_term, ValidityTerm, AWS::MarketplaceAgreement::ValidityTerm},
      {payment_schedule_term, PaymentScheduleTerm, AWS::MarketplaceAgreement::PaymentScheduleTerm},
      {free_trial_pricing_term, FreeTrialPricingTerm, AWS::MarketplaceAgreement::FreeTrialPricingTerm},
      {fixed_upfront_pricing_term, FixedUpfrontPricingTerm, AWS::MarketplaceAgreement::FixedUpfrontPricingTerm},
      {variable_payment_term, VariablePaymentTerm, AWS::MarketplaceAgreement::VariablePaymentTerm},
      {net_payment_term, NetPaymentTerm, AWS::MarketplaceAgreement::NetPaymentTerm},
      {discount_pricing_term, DiscountPricingTerm, AWS::MarketplaceAgreement::DiscountPricingTerm},
      {commitment_term, CommitmentTerm, AWS::MarketplaceAgreement::CommitmentTerm},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "legalTerm"                      then Variants::LegalTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::LegalTerm))
                 when "supportTerm"                    then Variants::SupportTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::SupportTerm))
                 when "renewalTerm"                    then Variants::RenewalTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::RenewalTerm))
                 when "usageBasedPricingTerm"          then Variants::UsageBasedPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::UsageBasedPricingTerm))
                 when "configurableUpfrontPricingTerm" then Variants::ConfigurableUpfrontPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTerm))
                 when "byolPricingTerm"                then Variants::ByolPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::ByolPricingTerm))
                 when "recurringPaymentTerm"           then Variants::RecurringPaymentTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::RecurringPaymentTerm))
                 when "validityTerm"                   then Variants::ValidityTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::ValidityTerm))
                 when "paymentScheduleTerm"            then Variants::PaymentScheduleTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::PaymentScheduleTerm))
                 when "freeTrialPricingTerm"           then Variants::FreeTrialPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::FreeTrialPricingTerm))
                 when "fixedUpfrontPricingTerm"        then Variants::FixedUpfrontPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::FixedUpfrontPricingTerm))
                 when "variablePaymentTerm"            then Variants::VariablePaymentTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::VariablePaymentTerm))
                 when "netPaymentTerm"                 then Variants::NetPaymentTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::NetPaymentTerm))
                 when "discountPricingTerm"            then Variants::DiscountPricingTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::DiscountPricingTerm))
                 when "commitmentTerm"                 then Variants::CommitmentTerm.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::CommitmentTerm))
                 else                                       (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AgreementRequestTerm", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("AgreementRequestTerm", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::AgreementStatus, AgreementStatus,
    {Active, "ACTIVE", ""},
    {Archived, "ARCHIVED", ""},
    {Cancelled, "CANCELLED", ""},
    {Expired, "EXPIRED", ""},
    {Renewed, "RENEWED", ""},
    {Replaced, "REPLACED", ""},
    {RolledBack, "ROLLED_BACK", ""},
    {Superseded, "SUPERSEDED", ""},
    {Terminated, "TERMINATED", ""},
  )

  # A summary of the agreement, including top-level attributes (for example,
  # the agreement ID, proposer, and acceptor).
  class AgreementViewSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId"

    # The date and time that the agreement was accepted.
    member acceptance_time : ::Time, "acceptanceTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the agreement starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the agreement ends. The field is `null` for
    # pay-as-you-go agreements, which don't have end dates.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the agreement was last updated. An agreement is
    # updated when any of its attributes or accepted terms change.
    # Amendments, renewals, and a party changing whether the agreement
    # renews are all examples.
    #
    # Use the `BeforeLastUpdateTime` and `AfterLastUpdateTime` filters to
    # search on this value, and `LastUpdateTime` as the `SortBy` value to
    # sort by it. Sorting by `LastUpdateTime` is supported only when
    # `PartyType` is `Proposer`.
    member last_update_time : ::Time, "lastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of agreement.
    member agreement_type : ::String, "agreementType"

    # Details of the party accepting the agreement terms. This is commonly
    # the buyer for `PurchaseAgreement.`
    member acceptor : AWS::MarketplaceAgreement::Acceptor, "acceptor"

    # Details of the party proposing the agreement terms, most commonly the
    # seller for `PurchaseAgreement`.
    member proposer : AWS::MarketplaceAgreement::Proposer, "proposer"

    # A summary of the proposal
    member proposal_summary : AWS::MarketplaceAgreement::ProposalSummary, "proposalSummary"

    # The current status of the agreement.
    member status : (AWS::MarketplaceAgreement::AgreementStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementStatus

    # A list of entitlements associated with the agreement.
    member entitlements : ::Array(AWS::MarketplaceAgreement::Entitlement), "entitlements"

    # The unique identifier of the very first agreement in a chain of
    # related agreements, such as renewals or replacements. It stays the
    # same across all agreements in that chain, which lets you trace an
    # agreement back to the original. You can also use it as the
    # `InitialAgreementId` filter value to return every agreement in the
    # same chain.
    member initial_agreement_id : ::String, "initialAgreementId"

    # The behavior of the agreement when it reaches its end date. The field
    # is `null` for agreements that have no end date, because those
    # agreements never reach an end time.
    #
    # Types include:
    #
    # - `RENEW` – A new agreement is created from the accepted terms of
    #   this agreement.
    # - `REPLACE` – A new agreement is created from a different offer than
    #   the one this agreement was created from. This happens, for example,
    #   when a private offer reaches its end date and the acceptor
    #   transitions to the public offer for the product.
    # - `EXPIRE` – The agreement ends and isn't renewed or replaced.
    member end_time_behavior_type : (AWS::MarketplaceAgreement::EndTimeBehaviorType | ::String), "endTimeBehaviorType", converter: AWS::MarketplaceAgreement::Converters::EndTimeBehaviorType

    # The reason why the agreement doesn't renew at its end date. The field
    # is `null` when the agreement renews.
    #
    # More than one reason can apply to the same agreement. When that
    # happens, the operation returns only one reason code, and
    # `PROPOSER_RENEW_OPTED_OUT` takes precedence over all others.
    #
    # The `EnableAutoRenew` field reflects only the acceptor's preference,
    # and doesn't reflect the other reasons an agreement might not renew.
    #
    # Reason codes include:
    #
    # - `PROPOSER_RENEW_OPTED_OUT` – The proposer opted out of renewing
    #   the agreement.
    # - `ACCEPTOR_RENEW_OPTED_OUT` – The acceptor opted out of renewing
    #   the agreement.
    # - `NO_RENEWAL_TERM` – The accepted terms of the agreement don't
    #   include a renewal term, which is required for an agreement to renew.
    # - `RENEWAL_LIMIT_EXHAUSTED` – The agreement reached the maximum
    #   number of renewals allowed by its renewal term.
    member end_time_behavior_reason_code : (AWS::MarketplaceAgreement::EndTimeBehaviorReasonCode | ::String), "endTimeBehaviorReasonCode", converter: AWS::MarketplaceAgreement::Converters::EndTimeBehaviorReasonCode

    # The date and time when the free trial of the agreement ends. This
    # field is present only when the agreement includes a free trial.
    #
    # For an agreement that includes both a free trial and usage-based
    # pricing, the agreement converts to paid usage at this time.
    member free_trial_end_time : ::Time, "freeTrialEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The types of contact information on file for the agreement. For
    # example, `ACCEPTOR` indicates that the acceptor's contact information
    # is on file, which you can retrieve with `GetAgreementContacts`.
    member includes_contact_of_type : ::Array((AWS::MarketplaceAgreement::ContactType | ::String)), "includesContactOfType", converter: ::JSON::ArrayConverter(AWS::MarketplaceAgreement::Converters::ContactType)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::ApprovalRequirement, ApprovalRequirement,
    {Required, "REQUIRED", ""},
    {NotRequired, "NOT_REQUIRED", ""},
  )

  # An approver in an approval plan.
  module Approver
    module Readers
      define_variant_readers(
        {as_email_approver, Variants::EmailApprover, AWS::MarketplaceAgreement::EmailApprover},
        {as_procurement_tool_approver, Variants::ProcurementToolApprover, AWS::MarketplaceAgreement::ProcurementToolApprover},
        {as_aws_organization_admin_approver, Variants::AwsOrganizationAdminApprover, AWS::MarketplaceAgreement::AwsOrganizationAdminApprover},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # An approver who is identified by an email address.
      class EmailApprover
        getter value : AWS::MarketplaceAgreement::EmailApprover

        def initialize(@value : AWS::MarketplaceAgreement::EmailApprover)
        end

        include Readers
        override_variant_reader(as_email_approver, AWS::MarketplaceAgreement::EmailApprover)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("emailApprover")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A procurement system that approves through the buyer's procurement
      # integration.
      class ProcurementToolApprover
        getter value : AWS::MarketplaceAgreement::ProcurementToolApprover

        def initialize(@value : AWS::MarketplaceAgreement::ProcurementToolApprover)
        end

        include Readers
        override_variant_reader(as_procurement_tool_approver, AWS::MarketplaceAgreement::ProcurementToolApprover)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("procurementToolApprover")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The administrators of the buyer's AWS organization.
      class AwsOrganizationAdminApprover
        getter value : AWS::MarketplaceAgreement::AwsOrganizationAdminApprover

        def initialize(@value : AWS::MarketplaceAgreement::AwsOrganizationAdminApprover)
        end

        include Readers
        override_variant_reader(as_aws_organization_admin_approver, AWS::MarketplaceAgreement::AwsOrganizationAdminApprover)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("awsOrganizationAdminApprover")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::EmailApprover | Variants::ProcurementToolApprover | Variants::AwsOrganizationAdminApprover | Unknown

    define_variant_factories(
      {email_approver, EmailApprover, AWS::MarketplaceAgreement::EmailApprover},
      {procurement_tool_approver, ProcurementToolApprover, AWS::MarketplaceAgreement::ProcurementToolApprover},
      {aws_organization_admin_approver, AwsOrganizationAdminApprover, AWS::MarketplaceAgreement::AwsOrganizationAdminApprover},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "emailApprover"                then Variants::EmailApprover.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::EmailApprover))
                 when "procurementToolApprover"      then Variants::ProcurementToolApprover.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::ProcurementToolApprover))
                 when "awsOrganizationAdminApprover" then Variants::AwsOrganizationAdminApprover.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::AwsOrganizationAdminApprover))
                 else                                     (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Approver", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("Approver", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # An approver in an agreement approval and the approver's decision.
  module ApproverOutcome
    module Readers
      define_variant_readers(
        {as_email_approver_outcome, Variants::EmailApproverOutcome, AWS::MarketplaceAgreement::EmailApproverOutcome},
        {as_procurement_tool_approver_outcome, Variants::ProcurementToolApproverOutcome, AWS::MarketplaceAgreement::ProcurementToolApproverOutcome},
        {as_aws_organization_approver_outcome, Variants::AwsOrganizationApproverOutcome, AWS::MarketplaceAgreement::AwsOrganizationApproverOutcome},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # The decision of an approver who is identified by an email address.
      class EmailApproverOutcome
        getter value : AWS::MarketplaceAgreement::EmailApproverOutcome

        def initialize(@value : AWS::MarketplaceAgreement::EmailApproverOutcome)
        end

        include Readers
        override_variant_reader(as_email_approver_outcome, AWS::MarketplaceAgreement::EmailApproverOutcome)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("emailApproverOutcome")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The decision of a procurement system.
      class ProcurementToolApproverOutcome
        getter value : AWS::MarketplaceAgreement::ProcurementToolApproverOutcome

        def initialize(@value : AWS::MarketplaceAgreement::ProcurementToolApproverOutcome)
        end

        include Readers
        override_variant_reader(as_procurement_tool_approver_outcome, AWS::MarketplaceAgreement::ProcurementToolApproverOutcome)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("procurementToolApproverOutcome")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # The decision of the administrators of the buyer's AWS organization.
      class AwsOrganizationApproverOutcome
        getter value : AWS::MarketplaceAgreement::AwsOrganizationApproverOutcome

        def initialize(@value : AWS::MarketplaceAgreement::AwsOrganizationApproverOutcome)
        end

        include Readers
        override_variant_reader(as_aws_organization_approver_outcome, AWS::MarketplaceAgreement::AwsOrganizationApproverOutcome)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("awsOrganizationApproverOutcome")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::EmailApproverOutcome | Variants::ProcurementToolApproverOutcome | Variants::AwsOrganizationApproverOutcome | Unknown

    define_variant_factories(
      {email_approver_outcome, EmailApproverOutcome, AWS::MarketplaceAgreement::EmailApproverOutcome},
      {procurement_tool_approver_outcome, ProcurementToolApproverOutcome, AWS::MarketplaceAgreement::ProcurementToolApproverOutcome},
      {aws_organization_approver_outcome, AwsOrganizationApproverOutcome, AWS::MarketplaceAgreement::AwsOrganizationApproverOutcome},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "emailApproverOutcome"           then Variants::EmailApproverOutcome.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::EmailApproverOutcome))
                 when "procurementToolApproverOutcome" then Variants::ProcurementToolApproverOutcome.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::ProcurementToolApproverOutcome))
                 when "awsOrganizationApproverOutcome" then Variants::AwsOrganizationApproverOutcome.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::AwsOrganizationApproverOutcome))
                 else                                       (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ApproverOutcome", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("ApproverOutcome", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::ApproverOutcomeStatus, ApproverOutcomeStatus,
    {Queued, "QUEUED", ""},
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {Expired, "EXPIRED", ""},
    {Skipped, "SKIPPED", ""},
  )

  # An approver that represents the administrators of the buyer's AWS
  # organization. The management account or a delegated administrator of the
  # organization can decide for this approver.
  class AwsOrganizationAdminApprover
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ID of the AWS organization.
    member organization_id : ::String, "organizationId", required: true

    define_shape_methods
  end

  # The decision of the administrators of the buyer's AWS organization. The
  # management account or a delegated administrator of the organization
  # makes this decision.
  class AwsOrganizationApproverOutcome
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The decision status of the approver. Possible values include `QUEUED`,
    # `PENDING_APPROVAL`, `APPROVED`, `REJECTED`, `EXPIRED`, and `SKIPPED`.
    member status : (AWS::MarketplaceAgreement::ApproverOutcomeStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::ApproverOutcomeStatus, required: true

    # **Required.**
    # The date and time when the decision was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The note that the approver provided with the decision.
    member note : ::String, "note"

    # The unique identifier of this approver in the agreement approval.
    member approver_outcome_id : ::String, "approverOutcomeId"

    # The purchase order references that the approver provided with the
    # decision.
    member purchase_orders : ::Array(AWS::MarketplaceAgreement::AgreementApprovalPurchaseOrder), "purchaseOrders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status="
      @status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", note="
      io << "[REDACTED]"
      io << ", approver_outcome_id="
      @approver_outcome_id.inspect(io)
      io << ", purchase_orders="
      @purchase_orders.inspect(io)
      io << ">"
    end
  end

  # An error for a billing adjustment request entry that failed validation.
  class BatchCreateBillingAdjustmentError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The error code indicating the reason for failure.
    member code : (AWS::MarketplaceAgreement::BillingAdjustmentErrorCode | ::String), "code", converter: AWS::MarketplaceAgreement::Converters::BillingAdjustmentErrorCode, required: true

    # **Required.**
    # A human-readable message describing the error.
    member message : ::String, "message", required: true

    # **Required.**
    # The client token of the request entry that failed.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods
  end

  # A successfully created billing adjustment request item.
  class BatchCreateBillingAdjustmentItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the created billing adjustment request.
    member billing_adjustment_request_id : ::String, "billingAdjustmentRequestId", required: true

    # **Required.**
    # The client token provided in the corresponding request entry.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods
  end

  # An individual entry in a batch billing adjustment request, specifying
  # the invoice and adjustment details.
  class BatchCreateBillingAdjustmentRequestEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement associated with the invoice.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The identifier of the original invoice to adjust.
    member original_invoice_id : ::String, "originalInvoiceId", required: true

    # **Required.**
    # The adjustment amount as a string representation of a decimal number
    # in the currency of the invoice.
    member adjustment_amount : ::String, "adjustmentAmount", required: true

    # **Required.**
    # The 3-letter ISO 4217 currency code for the adjustment amount. Must
    # match the currency code of the offer associated with the agreement
    # (e.g., `USD`).
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The reason code for the billing adjustment.
    member adjustment_reason_code : (AWS::MarketplaceAgreement::BillingAdjustmentReasonCode | ::String), "adjustmentReasonCode", converter: AWS::MarketplaceAgreement::Converters::BillingAdjustmentReasonCode, required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken", required: true

    # An optional detailed description of the adjustment reason.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_id="
      @agreement_id.inspect(io)
      io << ", original_invoice_id="
      @original_invoice_id.inspect(io)
      io << ", adjustment_amount="
      @adjustment_amount.inspect(io)
      io << ", currency_code="
      @currency_code.inspect(io)
      io << ", adjustment_reason_code="
      @adjustment_reason_code.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchCreateBillingAdjustmentRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of billing adjustment request entries. Each entry specifies the
    # invoice and adjustment details.
    member billing_adjustment_request_entries : ::Array(AWS::MarketplaceAgreement::BatchCreateBillingAdjustmentRequestEntry), "billingAdjustmentRequestEntries", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " billing_adjustment_request_entries="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchCreateBillingAdjustmentRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A list of successfully created billing adjustment items, each
    # containing the `billingAdjustmentRequestId` and `clientToken`.
    member items : ::Array(AWS::MarketplaceAgreement::BatchCreateBillingAdjustmentItem), "items", required: true

    # **Required.**
    # A list of errors for entries that failed validation, each containing
    # the `clientToken`, error `code`, and `message`.
    member errors : ::Array(AWS::MarketplaceAgreement::BatchCreateBillingAdjustmentError), "errors", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::BillingAdjustmentErrorCode, BillingAdjustmentErrorCode,
    {ConflictException, "CONFLICT_EXCEPTION", ""},
    {ValidationException, "VALIDATION_EXCEPTION", ""},
    {ResourceNotFoundException, "RESOURCE_NOT_FOUND_EXCEPTION", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::BillingAdjustmentReasonCode, BillingAdjustmentReasonCode,
    {IncorrectTermsAccepted, "INCORRECT_TERMS_ACCEPTED", ""},
    {IncorrectMetering, "INCORRECT_METERING", ""},
    {TestEnvironmentCharges, "TEST_ENVIRONMENT_CHARGES", ""},
    {AlternativeProcurementChannel, "ALTERNATIVE_PROCUREMENT_CHANNEL", ""},
    {UnintendedRenewal, "UNINTENDED_RENEWAL", ""},
    {BuyerDissatisfaction, "BUYER_DISSATISFACTION", ""},
    {Other, "OTHER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::BillingAdjustmentStatus, BillingAdjustmentStatus,
    {Pending, "PENDING", ""},
    {ValidationFailed, "VALIDATION_FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # Summary view of a billing adjustment request.
  class BillingAdjustmentSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the billing adjustment request.
    member billing_adjustment_request_id : ::String, "billingAdjustmentRequestId", required: true

    # **Required.**
    # The identifier of the original invoice being adjusted.
    member original_invoice_id : ::String, "originalInvoiceId", required: true

    # **Required.**
    # The adjustment amount as a string representation of a decimal number.
    member adjustment_amount : ::String, "adjustmentAmount", required: true

    # **Required.**
    # The currency code for the adjustment amount.
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The current status of the billing adjustment request.
    member status : (AWS::MarketplaceAgreement::BillingAdjustmentStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::BillingAdjustmentStatus, required: true

    # **Required.**
    # The unique identifier of the agreement associated with this billing
    # adjustment request.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The date and time when the billing adjustment request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the billing adjustment request was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of agreement.
    member agreement_type : ::String, "agreementType", required: true

    # **Required.**
    # The catalog in which the agreement was created.
    member catalog : ::String, "catalog", required: true

    define_shape_methods
  end

  # The details of an approval that the buyer's organization requires before
  # the agreement request can be accepted, including the approval levels and
  # the decision of each approver.
  class BuyerAgreementApproval
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The type of the agreement approval, which is
    # `BUYER_AGREEMENT_APPROVAL`.
    member approval_type : (AWS::MarketplaceAgreement::AgreementApprovalType | ::String), "approvalType", converter: AWS::MarketplaceAgreement::Converters::AgreementApprovalType, required: true

    # **Required.**
    # The unique identifier of the agreement approval.
    member agreement_approval_id : ::String, "agreementApprovalId", required: true

    # **Required.**
    # The descriptive name of the agreement approval.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the agreement request that the agreement
    # approval is for. Use `GetAgreementRequest` to retrieve the agreement
    # request details.
    member agreement_request_id : ::String, "agreementRequestId", required: true

    # **Required.**
    # The current status of the agreement approval. Possible values include
    # `PENDING_APPROVAL`, `APPROVED`, `REJECTED`, `EXPIRED`, and
    # `CANCELLED`.
    member status : (AWS::MarketplaceAgreement::AgreementApprovalStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementApprovalStatus, required: true

    # **Required.**
    # The account that started the agreement approval.
    member requester : AWS::MarketplaceAgreement::AgreementApprovalRequester, "requester", required: true

    # **Required.**
    # The date and time when the agreement approval was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the agreement approval was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time by which the agreement approval must be completed.
    member approval_needed_by : ::Time, "approvalNeededBy", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The approval levels, in the order they are evaluated. Approvers at a
    # level can act only after the previous level is approved. Each level
    # lists its approvers and the decision of each one.
    member levels : ::Array(AWS::MarketplaceAgreement::BuyerAgreementApprovalLevel), "levels", required: true

    # **Required.**
    # The approval plan and the note that the requester provided in
    # `StartAgreementApprovals`.
    member plan_input : AWS::MarketplaceAgreement::BuyerAgreementApprovalPlanInput, "planInput", required: true

    # **Required.**
    # The details of the party proposing the agreement terms. This is
    # commonly the seller for `PurchaseAgreement`.
    member proposer : AWS::MarketplaceAgreement::AgreementApprovalProposer, "proposer", required: true

    # **Required.**
    # A summary of the proposal received from the proposer.
    member proposal_summary : AWS::MarketplaceAgreement::AgreementApprovalProposalSummary, "proposalSummary", required: true

    # The date and time when approvers could start acting on the agreement
    # approval.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the agreement approval expires if it isn't
    # approved or rejected.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " approval_type="
      @approval_type.inspect(io)
      io << ", agreement_approval_id="
      @agreement_approval_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", agreement_request_id="
      @agreement_request_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", requester="
      @requester.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", approval_needed_by="
      @approval_needed_by.inspect(io)
      io << ", levels="
      io << "[REDACTED]"
      io << ", plan_input="
      io << "[REDACTED]"
      io << ", proposer="
      @proposer.inspect(io)
      io << ", proposal_summary="
      @proposal_summary.inspect(io)
      io << ", started_at="
      @started_at.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  # The approval decision for an agreement approval.
  class BuyerAgreementApprovalApproverInput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement approval to approve.
    member agreement_approval_id : ::String, "agreementApprovalId", required: true

    # An optional list of purchase order references to associate with
    # charges on the agreement request.
    member purchase_orders : ::Array(AWS::MarketplaceAgreement::AgreementApprovalPurchaseOrder), "purchaseOrders"

    # An optional note that explains the decision (1-1000 characters).
    member note : ::String, "note"

    # The `approverOutcomeId` of the approver to decide on behalf of. You
    # must be the management account or a delegated administrator of your
    # AWS organization to set this field. Use `GetAgreementApproval` to
    # retrieve the `approverOutcomeId` of each approver.
    member approver_outcome_id_to_override : ::String, "approverOutcomeIdToOverride"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_approval_id="
      @agreement_approval_id.inspect(io)
      io << ", purchase_orders="
      @purchase_orders.inspect(io)
      io << ", note="
      io << "[REDACTED]"
      io << ", approver_outcome_id_to_override="
      @approver_outcome_id_to_override.inspect(io)
      io << ">"
    end
  end

  # The approval criteria for a group of approvers.
  class BuyerAgreementApprovalCriteria
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The number of approvers in the group who must approve before the level
    # is approved.
    member required_approval_count : ::Int32, "requiredApprovalCount", required: true

    define_shape_methods
  end

  # A group of approvers, the number of approvals the group requires, and
  # the decision of each approver.
  class BuyerAgreementApprovalGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The number of approvers in the group who must approve.
    member approval_criteria : AWS::MarketplaceAgreement::BuyerAgreementApprovalCriteria, "approvalCriteria", required: true

    # **Required.**
    # The approvers in the group and the decision of each one.
    member approvers : ::Array(AWS::MarketplaceAgreement::ApproverOutcome::Type), "approvers", converter: AWS::MarketplaceAgreement::ApproverOutcome::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " approval_criteria="
      @approval_criteria.inspect(io)
      io << ", approvers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A level of an agreement approval, with the decision of each approver.
  class BuyerAgreementApprovalLevel
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The group of approvers at this level.
    member groups : ::Array(AWS::MarketplaceAgreement::BuyerAgreementApprovalGroup), "groups", required: true

    # The name of the level.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " groups="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  # An approval plan that the buyer's organization requires, with its
  # approval levels and the approvers at each level.
  class BuyerAgreementApprovalPlan
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the approval plan. Pass it in
    # `StartAgreementApprovals` to start an agreement approval for this
    # plan.
    member plan_reference : ::String, "planReference", required: true

    # **Required.**
    # The approval levels of the plan, in the order they are evaluated.
    # Approvers at a level can act only after the previous level is
    # approved.
    member levels : ::Array(AWS::MarketplaceAgreement::BuyerAgreementApprovalPlanLevel), "levels", required: true

    # The name of the approval plan.
    member name : ::String, "name"

    # The approval policy that requires this approval plan, and the approval
    # rules in it that matched the agreement request.
    member policy_source : AWS::MarketplaceAgreement::BuyerAgreementApprovalPolicySource, "policySource"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan_reference="
      @plan_reference.inspect(io)
      io << ", levels="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", policy_source="
      @policy_source.inspect(io)
      io << ">"
    end
  end

  # A group of approvers and the number of approvals the group requires.
  class BuyerAgreementApprovalPlanGroup
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The number of approvers in the group who must approve.
    member approval_criteria : AWS::MarketplaceAgreement::BuyerAgreementApprovalCriteria, "approvalCriteria", required: true

    # **Required.**
    # The approvers in the group.
    member approvers : ::Array(AWS::MarketplaceAgreement::Approver::Type), "approvers", converter: AWS::MarketplaceAgreement::Approver::JSONArrayConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " approval_criteria="
      @approval_criteria.inspect(io)
      io << ", approvers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The approval plan to start an agreement approval for, and an optional
  # note for the approvers.
  class BuyerAgreementApprovalPlanInput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the approval plan. Use
    # `GetAgreementRequestApprovalPlans` to retrieve the approval plans of
    # the agreement request.
    member plan_reference : ::String, "planReference", required: true

    # An optional note for the approvers, such as the business reason for
    # the purchase (1-1000 characters).
    member requester_note : ::String, "requesterNote"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " plan_reference="
      @plan_reference.inspect(io)
      io << ", requester_note="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A level of an approval plan.
  class BuyerAgreementApprovalPlanLevel
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The group of approvers at this level.
    member groups : ::Array(AWS::MarketplaceAgreement::BuyerAgreementApprovalPlanGroup), "groups", required: true

    # The name of the level.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " groups="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ">"
    end
  end

  # An approval rule in an approval policy.
  class BuyerAgreementApprovalPolicyRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the approval rule, as defined in the approval policy.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The approval policy, and the approval rules in it that matched the
  # agreement request, that require an approval plan. One approval plan can
  # come from several matched rules. Rules that use the same approval chain
  # share one approval plan.
  class BuyerAgreementApprovalPolicySource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the approval policy, a `ProcurementPolicy` entity in
    # the AWS Marketplace Catalog API.
    member approval_policy_id : ::String, "approvalPolicyId", required: true

    # **Required.**
    # The approval rules in the approval policy that matched the agreement
    # request and require this approval plan.
    member matched_rules : ::Array(AWS::MarketplaceAgreement::BuyerAgreementApprovalPolicyRule), "matchedRules", required: true

    # The revision of the approval policy that was evaluated for the
    # agreement request.
    member approval_policy_revision : ::Int64, "approvalPolicyRevision"

    define_shape_methods
  end

  # The rejection decision for an agreement approval.
  class BuyerAgreementApprovalRejectionInput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement approval to reject.
    member agreement_approval_id : ::String, "agreementApprovalId", required: true

    # **Required.**
    # The reason for the rejection.
    member note : ::String, "note", required: true

    # The `approverOutcomeId` of the approver to decide on behalf of. You
    # must be the management account or a delegated administrator of your
    # AWS organization to set this field. Use `GetAgreementApproval` to
    # retrieve the `approverOutcomeId` of each approver.
    member approver_outcome_id_to_override : ::String, "approverOutcomeIdToOverride"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_approval_id="
      @agreement_approval_id.inspect(io)
      io << ", note="
      io << "[REDACTED]"
      io << ", approver_outcome_id_to_override="
      @approver_outcome_id_to_override.inspect(io)
      io << ">"
    end
  end

  # Enables you and your customers to move your existing agreements to AWS
  # Marketplace. The customer won't be charged for product usage in AWS
  # Marketplace because they already paid for the product outside of AWS
  # Marketplace.
  class ByolPricingTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Type of the term being updated.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    define_shape_methods
  end

  # The identity of a caller.
  class CallerIdentity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN of the IAM principal that made the call.
    member principal_arn : ::String, "principalArn", required: true

    define_shape_methods
  end

  class CancelAgreementCancellationRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement associated with the
    # cancellation request.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The unique identifier of the cancellation request to cancel.
    member agreement_cancellation_request_id : ::String, "agreementCancellationRequestId", required: true

    # **Required.**
    # A required message explaining why the cancellation request is being
    # withdrawn (1-2000 characters).
    member cancellation_reason : ::String, "cancellationReason", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_id="
      @agreement_id.inspect(io)
      io << ", agreement_cancellation_request_id="
      @agreement_cancellation_request_id.inspect(io)
      io << ", cancellation_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CancelAgreementCancellationRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the cancelled cancellation request.
    member agreement_cancellation_request_id : ::String, "agreementCancellationRequestId"

    # The unique identifier of the agreement associated with this
    # cancellation request.
    member agreement_id : ::String, "agreementId"

    # The original reason code provided when the cancellation request was
    # created.
    member reason_code : (AWS::MarketplaceAgreement::AgreementCancellationRequestReasonCode | ::String), "reasonCode", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestReasonCode

    # The detailed description of the original cancellation reason, if
    # provided.
    member description : ::String, "description"

    # The updated status of the cancellation request, which is `CANCELLED`.
    member status : (AWS::MarketplaceAgreement::AgreementCancellationRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestStatus

    # A message providing additional context about the cancellation request
    # status.
    member status_message : ::String, "statusMessage"

    # The date and time when the cancellation request was originally
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the cancellation request was cancelled.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_cancellation_request_id="
      @agreement_cancellation_request_id.inspect(io)
      io << ", agreement_id="
      @agreement_id.inspect(io)
      io << ", reason_code="
      @reason_code.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class CancelAgreementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId", required: true

    define_shape_methods
  end

  class CancelAgreementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class CancelAgreementPaymentRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the payment request to cancel.
    member payment_request_id : ::String, "paymentRequestId", required: true

    # **Required.**
    # The unique identifier of the agreement associated with the payment
    # request.
    member agreement_id : ::String, "agreementId", required: true

    define_shape_methods
  end

  class CancelAgreementPaymentRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the cancelled payment request.
    member payment_request_id : ::String, "paymentRequestId"

    # The unique identifier of the agreement associated with this payment
    # request.
    member agreement_id : ::String, "agreementId"

    # The updated status of the payment request, which is `CANCELLED`.
    member status : (AWS::MarketplaceAgreement::PaymentRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::PaymentRequestStatus

    # The descriptive name of the payment request.
    member name : ::String, "name"

    # The detailed description of the payment request, if provided.
    member description : ::String, "description"

    # The amount that was requested to be charged.
    member charge_amount : ::String, "chargeAmount"

    # The currency code for the charge amount.
    member currency_code : ::String, "currencyCode"

    # The date and time when the payment request was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the payment request was cancelled.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_request_id="
      @payment_request_id.inspect(io)
      io << ", agreement_id="
      @agreement_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", charge_amount="
      @charge_amount.inspect(io)
      io << ", currency_code="
      @currency_code.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class CancelAgreementRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement request to cancel.
    member agreement_request_id : ::String, "agreementRequestId", required: true

    define_shape_methods
  end

  class CancelAgreementRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Represents a charge associated with an agreement, including amount,
  # timing, and purchase order details.
  class Charge
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the charge.
    member id : ::String, "id"

    # The revision number of the charge.
    member revision : ::Int64, "revision"

    # The unique identifier of the agreement that resulted in this charge.
    member agreement_id : ::String, "agreementId"

    # The type of agreement that resulted in this charge (for example,
    # `PurchaseAgreement`).
    member agreement_type : ::String, "agreementType"

    # The purchase order reference associated with the charge, if any.
    member purchase_order_reference : ::String, "purchaseOrderReference"

    # The currency code for the charge amount.
    member currency_code : ::String, "currencyCode"

    # The amount of the charge.
    member amount : ::String, "amount"

    # The date and time when the charge will be incurred. This is available
    # only when the charge date is known.
    member time : ::Time, "time", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The `ChargeSummary` provides a detailed breakdown of charges that are
  # associated with an agreement request. This is applicable only when a
  # request is created for a `PurchaseAgreement`.
  #
  # **Note:**
  #
  # Tax and invoicing fields (such as `estimatedTaxes`, `amountAfterTax`,
  # `newAgreementValueAfterTax`, and `invoicingEntity`) are returned on a
  # best-effort basis and do not cause the request to fail if unavailable.
  #
  # A `null` tax amount can have two meanings:
  #
  # - Tax estimation was unavailable at the time of the request.
  # - The charge timing is `BILLING_PERIOD`, so the charge amount is not
  #   determined at request time. In this case, the tax breakdown may still
  #   include the tax `rate` and `type`.
  class ChargeSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The three-letter currency code for all charges (for example, USD).
    member currency_code : ::String, "currencyCode"

    # The total value of the agreement, which includes any amendments.
    member new_agreement_value : ::String, "newAgreementValue"

    # Expected new agreement value after estimated taxes are applied.
    member new_agreement_value_after_tax : ::String, "newAgreementValueAfterTax"

    # A list of expected charges for the agreement request.
    member expected_charges : ::Array(AWS::MarketplaceAgreement::ExpectedCharge), "expectedCharges"

    # Provides an aggregated view of estimated tax information for the
    # agreement.
    member estimated_taxes : AWS::MarketplaceAgreement::EstimatedTaxes, "estimatedTaxes"

    # An itemized list of charges for the agreement request.
    member itemized_charges : ::Array(AWS::MarketplaceAgreement::ItemizedCharge), "itemizedCharges"

    # The entity responsible for issuing the invoice.
    member invoicing_entity : AWS::MarketplaceAgreement::InvoicingEntity, "invoicingEntity"

    define_shape_methods
  end

  # Defines the total pre-tax amount that the acceptor commits to spend over
  # the duration of the agreement. Charges under the other accepted terms
  # count toward the commitment. If those charges' total is less than the
  # commitment by the end of the agreement, the acceptor is billed for the
  # difference.
  class CommitmentTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Type of the term.
    member type_ : ::String, "type", required: true

    # The unique identifier for the term.
    member id : ::String, "id"

    # The total amount committed for the duration of the agreement, before
    # tax, in the currency given by `currencyCode`.
    member total_amount : ::String, "totalAmount"

    # The currency of the committed pre-tax amount.
    member currency_code : ::String, "currencyCode"

    define_shape_methods
  end

  # Defines a prepaid payment model that allows buyers to configure the
  # entitlements they want to purchase and the duration.
  class ConfigurableUpfrontPricingTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Category of the term.
    member type_ : ::String, "type"

    # The unique identifier of the term.
    member id : ::String, "id"

    # Defines the currency for the prices mentioned in the term.
    member currency_code : ::String, "currencyCode"

    # A rate card defines the per unit rates for product dimensions.
    member rate_cards : ::Array(AWS::MarketplaceAgreement::ConfigurableUpfrontRateCardItem), "rateCards"

    # Additional parameters specified by the acceptor while accepting the
    # term.
    member configuration : AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTermConfiguration, "configuration"

    define_shape_methods
  end

  # Defines a prepaid payment model that allows buyers to configure the
  # entitlements they want to purchase and the duration.
  class ConfigurableUpfrontPricingTermConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Defines the length of time for which the particular pricing/dimension
    # is being purchased by the acceptor.
    member selector_value : ::String, "selectorValue", required: true

    # **Required.**
    # Defines the dimensions that the acceptor has purchased from the
    # overall set of dimensions presented in the rate card.
    member dimensions : ::Array(AWS::MarketplaceAgreement::Dimension), "dimensions", required: true

    define_shape_methods
  end

  # Within the prepaid payment model defined under
  # `ConfigurableUpfrontPricingTerm`, the `RateCardItem` defines all the
  # various rate cards (including pricing and dimensions) that have been
  # proposed.
  class ConfigurableUpfrontRateCardItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Differentiates between the mutually exclusive rate cards in the same
    # pricing term to be selected by the buyer.
    member selector : AWS::MarketplaceAgreement::Selector, "selector"

    # Defines limits on how the term can be configured by acceptors.
    member constraints : AWS::MarketplaceAgreement::Constraints, "constraints"

    # Defines the per unit rates for product dimensions.
    member rate_card : ::Array(AWS::MarketplaceAgreement::RateCardItem), "rateCard"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the error.
    member request_id : ::String, "requestId"

    # Description of the error.
    member message : ::String, "message"

    # The unique identifier of the resource involved in the conflict.
    member resource_id : ::String, "resourceId"

    # The type of the resource involved in the conflict.
    member resource_type : (AWS::MarketplaceAgreement::ResourceType | ::String), "resourceType", converter: AWS::MarketplaceAgreement::Converters::ResourceType

    define_shape_methods
  end

  # Request was denied due to a resource conflict.
  class ConflictException < ServiceError
    cbor_error ConflictExceptionPayload, message: message
  end

  # Defines limits on how the term can be configured by acceptors.
  class Constraints
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Determines if buyers are allowed to select multiple dimensions in the
    # rate card. The possible values are `Allowed` and `Disallowed`. The
    # default value is `Allowed`.
    member multiple_dimension_selection : ::String, "multipleDimensionSelection"

    # Determines if acceptors are allowed to configure quantity for each
    # dimension in rate card. The possible values are `Allowed` and
    # `Disallowed`. The default value is `Allowed`.
    member quantity_configuration : ::String, "quantityConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::ContactType, ContactType,
    {Acceptor, "ACCEPTOR", ""},
  )

  class CreateAgreementRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The purpose and desired outcome of the agreement request. This is a
    # required parameter that determines how the agreement request is
    # processed.
    #
    # - `NEW` – Creates a new agreement for terms in the request.
    # - `AMEND` – Modifies an existing agreement with terms that are
    #   accepted in the request.
    # - `REPLACE` – Creates a new agreement with accepted terms and
    #   replaces the existing agreement.
    member intent : (AWS::MarketplaceAgreement::Intent | ::String), "intent", converter: AWS::MarketplaceAgreement::Converters::Intent, required: true

    # **Required.**
    # A list of terms that define what is being accepted as part of the
    # agreement. Some terms require configuration.
    member requested_terms : ::Array(AWS::MarketplaceAgreement::RequestedTerm), "requestedTerms", required: true

    # The agreement's identifier that the request acts upon.
    #
    # **Important:**
    #
    # This parameter is required for all non-`NEW` intents (i.e., `AMEND` or
    # `REPLACE`). Don't provide this parameter if the intent is `NEW`.
    member source_agreement_identifier : ::String, "sourceAgreementIdentifier"

    # The agreement proposal signed by the proposer. The proposal includes
    # the requested resources and the terms that outline an agreement
    # outcome.
    #
    # **Important:**
    #
    # This parameter is required if the intent is not `AMEND`.
    member agreement_proposal_identifier : ::String, "agreementProposalIdentifier"

    # Configuration for tax estimation in the agreement request response.
    member tax_configuration : AWS::MarketplaceAgreement::TaxConfiguration, "taxConfiguration"

    # The contact information of the acceptor.
    #
    # **Important:**
    #
    # Don't provide this parameter if the intent is `AMEND`.
    member acceptor_contact : AWS::MarketplaceAgreement::AcceptorContact, "acceptorContact"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", intent="
      @intent.inspect(io)
      io << ", requested_terms="
      @requested_terms.inspect(io)
      io << ", source_agreement_identifier="
      @source_agreement_identifier.inspect(io)
      io << ", agreement_proposal_identifier="
      @agreement_proposal_identifier.inspect(io)
      io << ", tax_configuration="
      @tax_configuration.inspect(io)
      io << ", acceptor_contact="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateAgreementRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement request created. Use this
    # identifier with `AcceptAgreementRequest` to accept the agreement.
    member agreement_request_id : ::String, "agreementRequestId"

    # The type of agreement (for example, `PurchaseAgreement`).
    member agreement_type : ::String, "agreementType"

    # Provides details of the charges associated with the agreement request.
    # This is only applicable when a request is created for
    # `PurchaseAgreement`.
    member charge_summary : AWS::MarketplaceAgreement::ChargeSummary, "chargeSummary"

    # The current status of the agreement request. Possible values include:
    #
    # - `DRAFT` – The agreement request has been created but not yet
    #   submitted for approval.
    # - `PENDING_APPROVAL` – The agreement request is waiting for one or
    #   more approvers to decide.
    # - `APPROVED` – All required approvals have been granted, but the
    #   agreement request wasn't accepted automatically. Call
    #   `AcceptAgreementRequest` to accept it. If the call fails, its error
    #   explains why.
    # - `ACCEPTED` – The agreement request has been accepted and the
    #   resulting agreement has been created.
    # - `REJECTED` – At least one approver rejected the agreement request.
    #   It won't proceed.
    # - `CANCELLED` – The agreement request was cancelled before
    #   completion, by the acceptor or because the acceptor's account left
    #   its AWS organization.
    member status : (AWS::MarketplaceAgreement::AgreementRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementRequestStatus

    # Indicates whether the agreement request requires approval before it
    # can be accepted. Values are `REQUIRED` and `NOT_REQUIRED`.
    member approval_requirement : (AWS::MarketplaceAgreement::ApprovalRequirement | ::String), "approvalRequirement", converter: AWS::MarketplaceAgreement::Converters::ApprovalRequirement

    # The date and time when the agreement request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeAgreementRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId", required: true

    define_shape_methods
  end

  class DescribeAgreementResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId"

    # The details of the party accepting the agreement terms. This is
    # commonly the buyer for `PurchaseAgreement`.
    member acceptor : AWS::MarketplaceAgreement::Acceptor, "acceptor"

    # The details of the party proposing the agreement terms. This is
    # commonly the seller for `PurchaseAgreement`.
    member proposer : AWS::MarketplaceAgreement::Proposer, "proposer"

    # The date and time when the agreement starts.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the agreement ends. The field is `null` for
    # pay-as-you-go agreements, which don’t have end dates.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the offer was accepted or the agreement was created.
    #
    # **Note:**
    #
    # `AcceptanceTime` and `StartTime` can differ for future dated
    # agreements (FDAs).
    member acceptance_time : ::Time, "acceptanceTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of agreement. Values are `PurchaseAgreement` or
    # `PrincipalPurchaseAgreement`.
    member agreement_type : ::String, "agreementType"

    # The estimated cost of the agreement.
    member estimated_charges : AWS::MarketplaceAgreement::EstimatedCharges, "estimatedCharges"

    # A summary of the proposal received from the proposer.
    member proposal_summary : AWS::MarketplaceAgreement::ProposalSummary, "proposalSummary"

    # The current status of the agreement.
    #
    # Statuses include:
    #
    # - `ACTIVE` – The terms of the agreement are active.
    # - `CANCELLED` – The acceptor ended the agreement before the defined
    #   end date.
    # - `EXPIRED` – The agreement ended on the defined end date.
    # - `RENEWED` – The agreement was renewed into a new agreement (for
    #   example, an auto-renewal).
    # - `REPLACED` – The agreement was replaced using an agreement
    #   replacement offer.
    # - `TERMINATED` – The agreement ended before the defined end date
    #   because of an AWS termination (for example, a payment failure).
    member status : (AWS::MarketplaceAgreement::AgreementStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementStatus

    # The unique identifier of the very first agreement in a chain of
    # related agreements, such as renewals or replacements. It stays the
    # same across all agreements in that chain, which lets you trace an
    # agreement back to the original. When an agreement isn't derived from
    # another agreement, its `InitialAgreementId` is its own `AgreementId`.
    member initial_agreement_id : ::String, "initialAgreementId"

    # The behavior of the agreement when it reaches its end date. For
    # example, whether the agreement renews, and if it doesn't, the reason
    # why.
    #
    # This field is present for every active agreement that has an end date.
    # It is not present for an agreement that has no end date, because such
    # an agreement never reaches an end time. Pay-as-you-go agreements are
    # the most common example. It is also not present for an agreement that
    # is no longer active.
    member end_time_behavior : AWS::MarketplaceAgreement::EndTimeBehavior, "endTimeBehavior"

    # The free trial details of the agreement. This field is present only
    # when the agreement includes a free trial.
    member free_trial_summary : AWS::MarketplaceAgreement::FreeTrialSummary, "freeTrialSummary"

    define_shape_methods
  end

  # Defines the dimensions that the acceptor has purchased from the overall
  # set of dimensions presented in the rate card.
  class Dimension
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of key value of the dimension.
    member dimension_key : ::String, "dimensionKey", required: true

    # **Required.**
    # The number of units of the dimension the acceptor has purchased.
    #
    # **Note:**
    #
    # For Agreements with `ConfigurableUpfrontPricingTerm`, the `RateCard`
    # section will define the prices and dimensions defined by the seller
    # (proposer), whereas the `Configuration` section will define the actual
    # dimensions, prices, and units the buyer has chosen to accept.
    member dimension_value : ::Int32, "dimensionValue", default: 0, required: true

    define_shape_methods
  end

  # The discount for one dimension.
  class DimensionDiscount
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The key of the dimension that the discount applies to.
    member dimension_key : ::String, "dimensionKey"

    # The discount percentage, from `0` to `100` with up to two decimal
    # places (for example, `30.00`).
    member discount_percentage : ::String, "discountPercentage"

    define_shape_methods
  end

  # The scope of a discount rule.
  class DiscountAppliesTo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The products that the discount rule applies to.
    member products : ::Array(AWS::MarketplaceAgreement::DiscountProduct), "products"

    define_shape_methods
  end

  # The discounts of a `PrincipalPurchaseAgreement`. Each discount rule
  # applies percentage discounts to dimensions of one or more products. The
  # discount applies to the price of the offer that the buyer buys each
  # product through (the base offer). If no rule covers a dimension, its
  # price isn't discounted.
  class DiscountPricingTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Type of the term.
    member type_ : ::String, "type", required: true

    # The unique identifier for the term.
    member id : ::String, "id"

    # The discount rules of the term. If more than one rule covers the same
    # product and dimension pair, the largest discount percentage among them
    # applies.
    member discounts : ::Array(AWS::MarketplaceAgreement::DiscountRule), "discounts"

    define_shape_methods
  end

  # A product that a discount rule applies to.
  class DiscountProduct
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the product.
    member id : ::String, "id"

    define_shape_methods
  end

  # A discount rule that applies per-dimension discounts to a set of
  # products.
  class DiscountRule
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The products that the discount rule applies to.
    member applies_to : AWS::MarketplaceAgreement::DiscountAppliesTo, "appliesTo", required: true

    # **Required.**
    # The discount percentage for each dimension that the rule covers.
    member dimension_discounts : ::Array(AWS::MarketplaceAgreement::DimensionDiscount), "dimensionDiscounts", required: true

    # **Required.**
    # Whether price protection applies to the rule. Price protection covers
    # whole products rather than only the discounted dimensions. When
    # `Enabled`, the base-offer price at acceptance becomes the maximum
    # price for every dimension that the base offer prices at acceptance,
    # including dimensions that no rule discounts. A later price increase
    # doesn't apply to those dimensions, and a later price decrease does.
    member price_protection : (AWS::MarketplaceAgreement::PriceProtection | ::String), "priceProtection", converter: AWS::MarketplaceAgreement::Converters::PriceProtection, required: true

    define_shape_methods
  end

  # Includes the list of references to legal resources proposed by the
  # proposer to the acceptor. Each `DocumentItem` refers to an individual
  # reference.
  class DocumentItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Category of the document. Document types include:
    #
    # - `CustomEula` – A custom EULA provided by you as seller. A URL for
    #   a EULA stored in an accessible Amazon S3 bucket is required for this
    #   document type.
    # - `CustomDsa` – A custom Data Subscription Agreement (DSA) provided
    #   by you as seller. A URL for a DSA stored in an accessible Amazon S3
    #   bucket is required for this document type.
    # - `StandardEula` – The Standard Contract for AWS Marketplace (SCMP).
    #   For more information about SCMP, see the AWS Marketplace Seller
    #   Guide. You don't provide a URL for this type because it's managed by
    #   AWS Marketplace.
    # - `StandardDsa` – DSA for AWS Marketplace. For more information
    #   about the DSA, see the AWS Data Exchange User Guide. You don't
    #   provide a URL for this type because it's managed by AWS Marketplace.
    member type_ : ::String, "type"

    # A URL to the legal document for buyers to read. Required when `Type`
    # is `CustomEula`.
    member url : ::String, "url"

    # Version of standard contracts provided by AWS Marketplace. Required
    # when Type is `StandardEula` or `StandardDsa`.
    member version : ::String, "version"

    define_shape_methods
  end

  # An approver who is identified by an email address.
  class EmailApprover
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The email address of the approver.
    member email_address : ::String, "emailAddress", required: true

    # The name of the approver.
    member name : ::String, "name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email_address="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The decision of an approver who is identified by an email address.
  class EmailApproverOutcome
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The decision status of the approver. Possible values include `QUEUED`,
    # `PENDING_APPROVAL`, `APPROVED`, `REJECTED`, `EXPIRED`, and `SKIPPED`.
    member status : (AWS::MarketplaceAgreement::ApproverOutcomeStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::ApproverOutcomeStatus, required: true

    # **Required.**
    # The date and time when the decision was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The email address of the approver.
    member email_address : ::String, "emailAddress", required: true

    # The note that the approver provided with the decision.
    member note : ::String, "note"

    # The unique identifier of this approver in the agreement approval. An
    # administrator of the buyer's AWS organization passes it as
    # `approverOutcomeIdToOverride` to decide on the approver's behalf.
    member approver_outcome_id : ::String, "approverOutcomeId"

    # The name of the approver.
    member name : ::String, "name"

    # The purchase order references that the approver provided with the
    # decision.
    member purchase_orders : ::Array(AWS::MarketplaceAgreement::AgreementApprovalPurchaseOrder), "purchaseOrders"

    # The identity that decided on the approver's behalf. This field is
    # empty unless an administrator of the buyer's AWS organization decided
    # for the approver.
    member overridden_by : AWS::MarketplaceAgreement::CallerIdentity, "overriddenBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status="
      @status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", email_address="
      io << "[REDACTED]"
      io << ", note="
      io << "[REDACTED]"
      io << ", approver_outcome_id="
      @approver_outcome_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", purchase_orders="
      @purchase_orders.inspect(io)
      io << ", overridden_by="
      @overridden_by.inspect(io)
      io << ">"
    end
  end

  # The behavior of an agreement when it reaches its end date. For example,
  # whether the agreement renews, and if it doesn't, the reason why.
  class EndTimeBehavior
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The behavior of the agreement when it reaches its end date.
    #
    # Types include:
    #
    # - `RENEW` – A new agreement is created from the accepted terms of
    #   this agreement.
    # - `REPLACE` – A new agreement is created from a different offer than
    #   the one this agreement was created from. This happens, for example,
    #   when a private offer reaches its end date and the acceptor
    #   transitions to the public offer for the product.
    # - `EXPIRE` – The agreement ends and isn't renewed or replaced.
    member type_ : (AWS::MarketplaceAgreement::EndTimeBehaviorType | ::String), "type", converter: AWS::MarketplaceAgreement::Converters::EndTimeBehaviorType, required: true

    # The reason why the agreement doesn't renew at its end date. The field
    # is `null` when the agreement renews.
    #
    # More than one reason can apply to the same agreement. When that
    # happens, the operation returns only one reason code, and
    # `PROPOSER_RENEW_OPTED_OUT` takes precedence over all others.
    #
    # The `EnableAutoRenew` field reflects only the acceptor's preference,
    # and doesn't reflect the other reasons an agreement might not renew.
    #
    # Reason codes include:
    #
    # - `PROPOSER_RENEW_OPTED_OUT` – The proposer opted out of renewing
    #   the agreement.
    # - `ACCEPTOR_RENEW_OPTED_OUT` – The acceptor opted out of renewing
    #   the agreement.
    # - `NO_RENEWAL_TERM` – The accepted terms of the agreement don't
    #   include a renewal term, which is required for an agreement to renew.
    # - `RENEWAL_LIMIT_EXHAUSTED` – The agreement reached the maximum
    #   number of renewals allowed by its renewal term.
    member reason_code : (AWS::MarketplaceAgreement::EndTimeBehaviorReasonCode | ::String), "reasonCode", converter: AWS::MarketplaceAgreement::Converters::EndTimeBehaviorReasonCode

    # The details of the renewal that applies at the end date of the
    # agreement. This field is present when `Type` is `RENEW`. It is also
    # present when `ReasonCode` is `PROPOSER_RENEW_OPTED_OUT` or
    # `ACCEPTOR_RENEW_OPTED_OUT`. In those cases, it identifies the offer
    # that the agreement would otherwise have renewed from. The field is
    # `null` in all other cases.
    member renewal_summary : AWS::MarketplaceAgreement::RenewalSummary, "renewalSummary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::EndTimeBehaviorReasonCode, EndTimeBehaviorReasonCode,
    {ProposerRenewOptedOut, "PROPOSER_RENEW_OPTED_OUT", ""},
    {AcceptorRenewOptedOut, "ACCEPTOR_RENEW_OPTED_OUT", ""},
    {NoRenewalTerm, "NO_RENEWAL_TERM", ""},
    {RenewalLimitExhausted, "RENEWAL_LIMIT_EXHAUSTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::EndTimeBehaviorType, EndTimeBehaviorType,
    {Renew, "RENEW", ""},
    {Replace, "REPLACE", ""},
    {Expire, "EXPIRE", ""},
  )

  # Represents an entitlement associated with an agreement.
  class Entitlement
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the AWS License Manager license
    # associated with the entitlement.
    member license_arn : ::String, "licenseArn"

    define_shape_methods
  end

  # Estimated cost of the agreement.
  class EstimatedCharges
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Defines the currency code for the charge.
    member currency_code : ::String, "currencyCode"

    # The total known pre-tax amount the customer has to pay across the
    # lifecycle of the agreement.
    #
    # **Note:**
    #
    # This is the sum of the upfront and scheduled charges across the
    # agreement's revisions, such as those under
    # `ConfigurableUpfrontPricingTerm`, `FixedUpfrontPricingTerm`, and
    # `PaymentScheduleTerm`. If the accepted terms contain
    # `VariablePaymentTerm`, this sum also includes that term's
    # `maxTotalChargeAmount`, which is the maximum possible charge via
    # payment requests, not an actual scheduled or upfront charge.
    #
    # If the accepted terms contain `CommitmentTerm`, the agreement value is
    # the greater of that sum and the commitment's `totalAmount`.
    #
    # The agreement value doesn't include charges under
    # `UsageBasedPricingTerm` or `RecurringPaymentTerm`, because their value
    # isn't specified upfront.
    member agreement_value : ::String, "agreementValue"

    define_shape_methods
  end

  # Provides an aggregated view of estimated tax information.
  class EstimatedTaxes
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of tax breakdown information.
    member breakdown : ::Array(AWS::MarketplaceAgreement::TaxBreakdownItem), "breakdown"

    # The total amount of tax aggregated from the tax breakdown.
    member total_amount : ::String, "totalAmount"

    define_shape_methods
  end

  # Estimated charge for the request.
  class ExpectedCharge
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique identifier of the charge for a given agreement.
    member id : ::String, "id"

    # The date and time when the charge is due to be invoiced. This is
    # available only when the charge date is known.
    member time : ::Time, "time", converter: AWS::JSON::EpochSecondsConverter

    # The tax-exclusive amount of the charge. Only available when the charge
    # amount is known.
    member amount : ::String, "amount"

    # The tax-inclusive amount the acceptor has to pay. The amount is only
    # present for fixed charges.
    member amount_after_tax : ::String, "amountAfterTax"

    # Indicates when the charge amount will be incurred. Values include
    # `ON_ACCEPTANCE` (charged immediately when the agreement request is
    # accepted), `BILLING_PERIOD` (charged on each billing period), and
    # `SCHEDULED` (charged at a predetermined future date).
    member timing : (AWS::MarketplaceAgreement::Timing | ::String), "timing", converter: AWS::MarketplaceAgreement::Converters::Timing

    # Provides an aggregated view of estimated tax information for this
    # specific charge.
    member estimated_taxes : AWS::MarketplaceAgreement::EstimatedTaxes, "estimatedTaxes"

    # The purchase order reference associated with the charge, if any.
    member purchase_order_reference : ::String, "purchaseOrderReference"

    define_shape_methods
  end

  # The filter name and value pair that is used to return a more specific
  # list of results. Filters can be used to match a set of resources by
  # various criteria, such as `offerId` or `productId`.
  class Filter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the filter.
    member name : ::String, "name"

    # The filter value.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # A fixed price increase that is applied each time the agreement renews.
  class FixedPercentage
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The percentage by which the price increases at each renewal, from
    # `0.00` to `100.00` with up to two decimal places. A value of `0.00`
    # means that the agreement renews at the same price.
    member value : ::String, "value"

    define_shape_methods
  end

  # Defines a prepaid pricing model where the customers are charged a fixed
  # upfront amount.
  class FixedUpfrontPricingTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Category of the term being updated.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    # Defines the currency for the prices mentioned in this term.
    member currency_code : ::String, "currencyCode"

    # Contract duration for the terms.
    member duration : ::String, "duration"

    # Fixed amount to be charged to the customer when this term is accepted.
    member price : ::String, "price"

    # Entitlements granted to the acceptor of fixed upfront as part of
    # agreement execution.
    member grants : ::Array(AWS::MarketplaceAgreement::GrantItem), "grants"

    define_shape_methods
  end

  # Defines a short-term free pricing model where the buyers aren't charged
  # anything within a specified limit.
  class FreeTrialPricingTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Category of the term.
    member type_ : ::String, "type"

    # The unique identifier for the terms.
    member id : ::String, "id"

    # Duration of the free trial period. The allowed duration depends on the
    # product type. For SaaS products, the free trial lasts 7 to 90 days.
    member duration : ::String, "duration"

    # Entitlements granted to the acceptor of a free trial as part of an
    # agreement execution.
    member grants : ::Array(AWS::MarketplaceAgreement::GrantItem), "grants"

    define_shape_methods
  end

  # Contains details about the free trial of an agreement, including when
  # the free trial ends.
  class FreeTrialSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The date and time when the free trial ends. For an agreement that
    # includes both a free trial and usage-based pricing, the agreement
    # converts to paid usage at this time.
    member trial_end_time : ::Time, "trialEndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetAgreementApprovalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement approval to retrieve.
    member agreement_approval_id : ::String, "agreementApprovalId", required: true

    define_shape_methods
  end

  class GetAgreementApprovalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The details of the agreement approval, when it is a
    # `BUYER_AGREEMENT_APPROVAL`.
    member buyer_agreement_approval : AWS::MarketplaceAgreement::BuyerAgreementApproval, "buyerAgreementApproval"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " buyer_agreement_approval="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgreementCancellationRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the cancellation request.
    member agreement_cancellation_request_id : ::String, "agreementCancellationRequestId", required: true

    # **Required.**
    # The unique identifier of the agreement associated with the
    # cancellation request.
    member agreement_id : ::String, "agreementId", required: true

    define_shape_methods
  end

  class GetAgreementCancellationRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the cancellation request.
    member agreement_cancellation_request_id : ::String, "agreementCancellationRequestId"

    # The unique identifier of the agreement associated with this
    # cancellation request. Use `DescribeAgreement` to retrieve full
    # agreement details.
    member agreement_id : ::String, "agreementId"

    # The reason code provided for the cancellation.
    member reason_code : (AWS::MarketplaceAgreement::AgreementCancellationRequestReasonCode | ::String), "reasonCode", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestReasonCode

    # The detailed description of the cancellation reason, if provided.
    member description : ::String, "description"

    # The current status of the cancellation request.
    member status : (AWS::MarketplaceAgreement::AgreementCancellationRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestStatus

    # A message providing additional context about the cancellation request
    # status.
    member status_message : ::String, "statusMessage"

    # The date and time when the cancellation request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the cancellation request was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_cancellation_request_id="
      @agreement_cancellation_request_id.inspect(io)
      io << ", agreement_id="
      @agreement_id.inspect(io)
      io << ", reason_code="
      @reason_code.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetAgreementContactsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId", required: true

    define_shape_methods
  end

  class GetAgreementContactsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The contact information that the acceptor provided when creating the
    # agreement.
    member acceptor_contact : AWS::MarketplaceAgreement::AcceptorContact, "acceptorContact"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " acceptor_contact="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgreementEntitlementsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId", required: true

    # The maximum number of agreement entitlements to return in the
    # response.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetAgreementEntitlementsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of agreement entitlements which are part of the latest
    # agreement.
    member agreement_entitlements : ::Array(AWS::MarketplaceAgreement::AgreementEntitlement), "agreementEntitlements"

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_entitlements="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetAgreementPaymentRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the payment request.
    member payment_request_id : ::String, "paymentRequestId", required: true

    # **Required.**
    # The unique identifier of the agreement associated with the payment
    # request.
    member agreement_id : ::String, "agreementId", required: true

    define_shape_methods
  end

  class GetAgreementPaymentRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the payment request.
    member payment_request_id : ::String, "paymentRequestId"

    # The unique identifier of the agreement associated with this payment
    # request. Use `DescribeAgreement` to retrieve full agreement details.
    member agreement_id : ::String, "agreementId"

    # The current status of the payment request. Possible values include:
    #
    # - `VALIDATING` – The payment request is being validated against
    #   agreement terms.
    # - `VALIDATION_FAILED` – The payment request failed validation.
    # - `PENDING_APPROVAL` – The payment request is awaiting buyer action.
    # - `APPROVED` – The buyer has approved the payment request.
    # - `REJECTED` – The buyer has rejected the payment request.
    # - `CANCELLED` – The seller has cancelled the payment request.
    member status : (AWS::MarketplaceAgreement::PaymentRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::PaymentRequestStatus

    # An optional message providing additional context about the payment
    # request status, such as a rejection reason or validation failure
    # details.
    member status_message : ::String, "statusMessage"

    # The descriptive name of the payment request.
    member name : ::String, "name"

    # The detailed description of the payment request, if provided.
    member description : ::String, "description"

    # The description included on the invoice for the payment request.
    member invoice_description : ::String, "invoiceDescription"

    # The unique identifier of the charge created after the payment request
    # is approved. This field is only present for approved payment requests
    # and follows the pattern `ch-[a-zA-Z0-9]+`.
    member charge_id : ::String, "chargeId"

    # The amount charged or to be charged to the buyer.
    member charge_amount : ::String, "chargeAmount"

    # The currency code for the charge amount.
    member currency_code : ::String, "currencyCode"

    # The unique identifier of the invoice generated for the payment
    # request.
    member invoice_id : ::String, "invoiceId"

    # The date and time when the payment request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the payment request was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_request_id="
      @payment_request_id.inspect(io)
      io << ", agreement_id="
      @agreement_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", invoice_description="
      io << "[REDACTED]"
      io << ", charge_id="
      @charge_id.inspect(io)
      io << ", charge_amount="
      @charge_amount.inspect(io)
      io << ", currency_code="
      @currency_code.inspect(io)
      io << ", invoice_id="
      @invoice_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetAgreementRequestApprovalPlansRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement request to retrieve the
    # approval plans for.
    member agreement_request_id : ::String, "agreementRequestId", required: true

    # The maximum number of approval plans to return in a single response
    # (1-50). Default is 10.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetAgreementRequestApprovalPlansResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of `AgreementApprovalPlan` objects, one for each approval
    # plan that applies to the agreement request.
    member items : ::Array(AWS::MarketplaceAgreement::AgreementApprovalPlan::Type), "items", converter: AWS::MarketplaceAgreement::AgreementApprovalPlan::JSONArrayConverter, required: true

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " items="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class GetAgreementRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement request.
    member agreement_request_id : ::String, "agreementRequestId", required: true

    define_shape_methods
  end

  class GetAgreementRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement request.
    member agreement_request_id : ::String, "agreementRequestId"

    # The type of agreement (for example, `PurchaseAgreement`).
    member agreement_type : ::String, "agreementType"

    # The current status of the agreement request. Possible values include:
    #
    # - `DRAFT` – The agreement request has been created but not yet
    #   submitted for approval.
    # - `PENDING_APPROVAL` – The agreement request is waiting for one or
    #   more approvers to decide.
    # - `APPROVED` – All required approvals have been granted, but the
    #   agreement request wasn't accepted automatically. Call
    #   `AcceptAgreementRequest` to accept it. If the call fails, its error
    #   explains why.
    # - `ACCEPTED` – The agreement request has been accepted and the
    #   resulting agreement has been created.
    # - `REJECTED` – At least one approver rejected the agreement request.
    #   It won't proceed.
    # - `CANCELLED` – The agreement request was cancelled before
    #   completion, by the acceptor or because the acceptor's account left
    #   its AWS organization.
    member status : (AWS::MarketplaceAgreement::AgreementRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementRequestStatus

    # Indicates whether the agreement request requires approval before it
    # can be accepted. Values are `REQUIRED` and `NOT_REQUIRED`.
    member approval_requirement : (AWS::MarketplaceAgreement::ApprovalRequirement | ::String), "approvalRequirement", converter: AWS::MarketplaceAgreement::Converters::ApprovalRequirement

    # The unique identifier of the agreement that the agreement request is
    # for.
    member agreement_id : ::String, "agreementId"

    # The purpose and desired outcome of the agreement request.
    #
    # - `NEW` – Creates a new agreement for terms in the request.
    # - `AMEND` – Modifies an existing agreement with terms that are
    #   accepted in the request.
    # - `REPLACE` – Creates a new agreement with accepted terms and
    #   replaces the existing agreement.
    member intent : (AWS::MarketplaceAgreement::Intent | ::String), "intent", converter: AWS::MarketplaceAgreement::Converters::Intent

    # The date and time when the agreement request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Provides details of the charges associated with the agreement request.
    # This is only applicable when a request is created for
    # `PurchaseAgreement`.
    member charge_summary : AWS::MarketplaceAgreement::ChargeSummary, "chargeSummary"

    # The details of the party proposing the agreement terms. This is
    # commonly the seller for `PurchaseAgreement`.
    member proposer : AWS::MarketplaceAgreement::Proposer, "proposer"

    # A summary of the proposal received from the proposer.
    member proposal_summary : AWS::MarketplaceAgreement::ProposalSummary, "proposalSummary"

    define_shape_methods
  end

  class GetAgreementRequestTermsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement request.
    member agreement_request_id : ::String, "agreementRequestId", required: true

    # The maximum number of terms to return in the response.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetAgreementRequestTermsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The terms proposed for the agreement request. The terms are fixed when
    # the agreement request is created.
    member terms : ::Array(AWS::MarketplaceAgreement::AgreementRequestTerm::Type), "terms", converter: AWS::MarketplaceAgreement::AgreementRequestTerm::JSONArrayConverter, required: true

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetAgreementTermsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId", required: true

    # The maximum number of agreements to return in the response.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetAgreementTermsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A subset of terms proposed by the proposer that have been accepted by
    # the acceptor as part of the agreement creation.
    member accepted_terms : ::Array(AWS::MarketplaceAgreement::AcceptedTerm::Type), "acceptedTerms", converter: AWS::MarketplaceAgreement::AcceptedTerm::JSONArrayConverter

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetBillingAdjustmentRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement associated with the billing
    # adjustment request.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The unique identifier of the billing adjustment request.
    member billing_adjustment_request_id : ::String, "billingAdjustmentRequestId", required: true

    define_shape_methods
  end

  class GetBillingAdjustmentRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the billing adjustment request.
    member billing_adjustment_request_id : ::String, "billingAdjustmentRequestId", required: true

    # **Required.**
    # The unique identifier of the agreement associated with this billing
    # adjustment request.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The reason code for the billing adjustment.
    member adjustment_reason_code : (AWS::MarketplaceAgreement::BillingAdjustmentReasonCode | ::String), "adjustmentReasonCode", converter: AWS::MarketplaceAgreement::Converters::BillingAdjustmentReasonCode, required: true

    # **Required.**
    # The identifier of the original invoice being adjusted.
    member original_invoice_id : ::String, "originalInvoiceId", required: true

    # **Required.**
    # The adjustment amount as a string representation of a decimal number.
    member adjustment_amount : ::String, "adjustmentAmount", required: true

    # **Required.**
    # The currency code for the adjustment amount (e.g., `USD`).
    member currency_code : ::String, "currencyCode", required: true

    # **Required.**
    # The current status of the billing adjustment request.
    member status : (AWS::MarketplaceAgreement::BillingAdjustmentStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::BillingAdjustmentStatus, required: true

    # **Required.**
    # The date and time when the billing adjustment request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the billing adjustment request was last
    # updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The detailed description of the billing adjustment reason, if
    # provided.
    member description : ::String, "description"

    # A message providing additional context about the billing adjustment
    # request status. This field is populated only when the status is
    # `VALIDATION_FAILED`.
    member status_message : ::String, "statusMessage"

    define_shape_methods
  end

  # Entitlements granted to the acceptor of fixed upfront as part of
  # agreement execution.
  class GrantItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Unique dimension key defined in the product document. Dimensions
    # represent categories of capacity in a product and are specified when
    # the product is listed in AWS Marketplace.
    member dimension_key : ::String, "dimensionKey"

    # Maximum amount of capacity that the buyer can be entitled to the given
    # dimension of the product. If `MaxQuantity` is not provided, the buyer
    # will be able to use an unlimited amount of the given dimension.
    member max_quantity : ::Int32, "maxQuantity", default: 1

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::Intent, Intent,
    {New, "NEW", ""},
    {Amend, "AMEND", ""},
    {Replace, "REPLACE", ""},
  )

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the error.
    member request_id : ::String, "requestId"

    # Description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Unexpected error during processing of request.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  # The billing period for an invoice, specified by month and year.
  class InvoiceBillingPeriod
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The billing period month. Valid range: 1-12.
    member month : ::Int32, "month", required: true

    # **Required.**
    # The billing period year.
    member year : ::Int32, "year", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::InvoiceType, InvoiceType,
    {Invoice, "INVOICE", ""},
    {CreditMemo, "CREDIT_MEMO", ""},
  )

  # The entity responsible for issuing the invoice.
  class InvoicingEntity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Legal name of the entity issuing the invoice.
    member legal_name : ::String, "legalName"

    # The branch where the issuing entity is operating from.
    member branch_name : ::String, "branchName"

    define_shape_methods
  end

  # A breakdown of individual charges or line items within a billing or
  # pricing context.
  class ItemizedCharge
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The dimension key as specified in the accepted term.
    member dimension_key : ::String, "dimensionKey"

    # The requested quantity for this dimension.
    member new_quantity : ::Int32, "newQuantity"

    # The existing quantity for this dimension from the source agreement.
    # This value is `0` for NEW intent.
    member old_quantity : ::Int32, "oldQuantity"

    # The identifier of the expected charge that this itemized charge
    # contributes to.
    member charge_reference : ::String, "chargeReference"

    # The total incremental charge amount for this dimension.
    member incremental_charge_amount : ::String, "incrementalChargeAmount"

    define_shape_methods
  end

  # Defines the list of text agreements proposed to the acceptors. An
  # example is the end user license agreement (EULA).
  class LegalTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Category of the term being updated.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    # List of references to legal resources proposed to the buyers. An
    # example is the EULA.
    member documents : ::Array(AWS::MarketplaceAgreement::DocumentItem), "documents"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::LineItemGroupBy, LineItemGroupBy,
    {InvoiceId, "INVOICE_ID", ""},
  )

  class ListAgreementApprovalsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional parameter to filter agreement approvals by catalog (for
    # example, `AWSMarketplace`).
    member catalog : ::String, "catalog"

    # **Required.**
    # The party type for the agreement approvals. Required parameter. Use
    # `REQUESTER` to list agreement approvals for agreement requests that
    # you created, or `AWS_ORGANIZATION_ADMIN` to list agreement approvals
    # as an AWS Organizations administrator.
    member party_type : (AWS::MarketplaceAgreement::AgreementApprovalPartyType | ::String), "partyType", converter: AWS::MarketplaceAgreement::Converters::AgreementApprovalPartyType, required: true

    # An optional parameter to filter agreement approvals for a specific
    # agreement request.
    member agreement_request_id : ::String, "agreementRequestId"

    # An optional parameter to filter agreement approvals by type. The only
    # valid value is `BUYER_AGREEMENT_APPROVAL`.
    member approval_type : (AWS::MarketplaceAgreement::AgreementApprovalType | ::String), "approvalType", converter: AWS::MarketplaceAgreement::Converters::AgreementApprovalType

    # An optional parameter to filter agreement approvals by status. Valid
    # values include `PENDING_APPROVAL`, `APPROVED`, `REJECTED`, `EXPIRED`,
    # and `CANCELLED`. If you don't specify a status, agreement approvals of
    # all statuses are returned.
    member status : (AWS::MarketplaceAgreement::AgreementApprovalStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementApprovalStatus

    # The maximum number of agreement approvals to return in a single
    # response (1-50). Default is 20.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgreementApprovalsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of `AgreementApprovalSummary` objects containing summary
    # information about each agreement approval.
    member items : ::Array(AWS::MarketplaceAgreement::AgreementApprovalSummary), "items", required: true

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgreementCancellationRequestsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The party type for the cancellation requests. Required parameter. Use
    # `Proposer` to list cancellation requests where you are the seller, or
    # `Acceptor` to list cancellation requests where you are the buyer.
    member party_type : ::String, "partyType", required: true

    # An optional parameter to filter cancellation requests for a specific
    # agreement.
    member agreement_id : ::String, "agreementId"

    # An optional parameter to filter cancellation requests by status.
    member status : (AWS::MarketplaceAgreement::AgreementCancellationRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestStatus

    # An optional parameter to filter cancellation requests by agreement
    # type (e.g., `PurchaseAgreement`).
    member agreement_type : ::String, "agreementType"

    # An optional parameter to filter cancellation requests by catalog
    # (e.g., `AWSMarketplace`).
    member catalog : ::String, "catalog"

    # The maximum number of cancellation requests to return in the response.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgreementCancellationRequestsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    # An array of `AgreementCancellationRequestSummary` objects containing
    # summary information about each cancellation request.
    member items : ::Array(AWS::MarketplaceAgreement::AgreementCancellationRequestSummary), "items"

    define_shape_methods
  end

  class ListAgreementChargesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The catalog in which the charges were created.
    member catalog : ::String, "catalog"

    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId"

    # Filter to retrieve charges of a specific agreement type (for example,
    # `PurchaseAgreement`).
    member agreement_type : ::String, "agreementType"

    # The maximum number of charges to return in the response.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgreementChargesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of agreement charges.
    member items : ::Array(AWS::MarketplaceAgreement::Charge), "items"

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgreementInvoiceLineItemsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # Specifies a grouping strategy for line items. Currently supports
    # `INVOICE_ID`.
    member group_by : (AWS::MarketplaceAgreement::LineItemGroupBy | ::String), "groupBy", converter: AWS::MarketplaceAgreement::Converters::LineItemGroupBy, required: true

    # An optional filter to retrieve invoice information for a specific
    # invoice.
    member invoice_id : ::String, "invoiceId"

    # An optional filter for the type of invoice. Valid values are `INVOICE`
    # and `CREDIT_MEMO`.
    member invoice_type : (AWS::MarketplaceAgreement::InvoiceType | ::String), "invoiceType", converter: AWS::MarketplaceAgreement::Converters::InvoiceType

    # An optional filter for the billing period associated with the invoice.
    member invoice_billing_period : AWS::MarketplaceAgreement::InvoiceBillingPeriod, "invoiceBillingPeriod"

    # An optional filter for invoices issued before the specified timestamp.
    member before_issued_time : ::Time, "beforeIssuedTime", converter: AWS::JSON::EpochSecondsConverter

    # An optional filter for invoices issued after the specified timestamp.
    member after_issued_time : ::Time, "afterIssuedTime", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgreementInvoiceLineItemsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A list of grouped billing data objects.
    member agreement_invoice_line_item_group_summaries : ::Array(AWS::MarketplaceAgreement::AgreementInvoiceLineItemGroupSummary), "agreementInvoiceLineItemGroupSummaries"

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgreementPaymentRequestsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The party type for the payment requests. Required parameter. Use
    # `Proposer` to list payment requests where you are the seller, or
    # `Acceptor` to list payment requests where you are the buyer.
    member party_type : ::String, "partyType", required: true

    # An optional parameter to list payment requests by agreement type
    # (e.g., `PurchaseAgreement`).
    member agreement_type : ::String, "agreementType"

    # An optional parameter to list payment requests by catalog (e.g.,
    # `AWSMarketplace`).
    member catalog : ::String, "catalog"

    # An optional parameter to list payment requests for a specific
    # agreement.
    member agreement_id : ::String, "agreementId"

    # An optional parameter to list payment requests by status. Valid values
    # include `VALIDATING`, `VALIDATION_FAILED`, `PENDING_APPROVAL`,
    # `APPROVED`, `REJECTED`, and `CANCELLED`.
    member status : (AWS::MarketplaceAgreement::PaymentRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::PaymentRequestStatus

    # The maximum number of payment requests to return in a single response
    # (1-50). Default is 50.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgreementPaymentRequestsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of `PaymentRequestSummary` objects containing summary
    # information about each payment request.
    member items : ::Array(AWS::MarketplaceAgreement::PaymentRequestSummary), "items", required: true

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgreementRequestsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An optional parameter to list agreement requests by catalog (for
    # example, `AWSMarketplace`).
    member catalog : ::String, "catalog"

    # An optional parameter to list agreement requests by status. Valid
    # values include `DRAFT`, `PENDING_APPROVAL`, `APPROVED`, `ACCEPTED`,
    # `REJECTED`, and `CANCELLED`. If you don't specify a status, agreement
    # requests of all statuses are returned.
    member status : (AWS::MarketplaceAgreement::AgreementRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementRequestStatus

    # An optional parameter to list agreement requests for a specific
    # resource, such as a product.
    member resource_id : ::String, "resourceId"

    # The maximum number of agreement requests to return in a single
    # response (1-50). Default is 20.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAgreementRequestsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of `AgreementRequestSummary` objects containing summary
    # information about each agreement request.
    member items : ::Array(AWS::MarketplaceAgreement::AgreementRequestSummary), "items"

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBillingAdjustmentRequestsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement to list billing adjustment
    # requests for.
    member agreement_id : ::String, "agreementId"

    # An optional filter to return billing adjustment requests with the
    # specified status.
    member status : (AWS::MarketplaceAgreement::BillingAdjustmentStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::BillingAdjustmentStatus

    # An optional filter to return billing adjustment requests created after
    # the specified timestamp.
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::EpochSecondsConverter

    # An optional filter to return billing adjustment requests created
    # before the specified timestamp.
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::EpochSecondsConverter

    # The maximum number of billing adjustment requests to return in the
    # response.
    member max_results : ::Int32, "maxResults"

    # An optional filter to return billing adjustment requests by catalog
    # (e.g., `AWSMarketplace`).
    member catalog : ::String, "catalog"

    # An optional filter to return billing adjustment requests by agreement
    # type (e.g., `PurchaseAgreement`).
    member agreement_type : ::String, "agreementType"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBillingAdjustmentRequestsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of `BillingAdjustmentSummary` objects containing summary
    # information about each billing adjustment request.
    member items : ::Array(AWS::MarketplaceAgreement::BillingAdjustmentSummary), "items", required: true

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Defines the net payment due period for the agreement, specifying when
  # payment is due after an invoice is issued.
  class NetPaymentTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Type of the term being updated.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    # The duration after an invoice is issued within which the payment is
    # due. The duration is represented in the ISO 8601 format (for example,
    # `P30D` for 30 days or `P60D` for 60 days).
    member payment_due_period : ::String, "paymentDuePeriod"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::OfferVisibilityScope, OfferVisibilityScope,
    {Public, "PUBLIC", ""},
    {Private, "PRIVATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::PaymentRequestApprovalStrategy, PaymentRequestApprovalStrategy,
    {AutoApproveOnExpiration, "AUTO_APPROVE_ON_EXPIRATION", ""},
    {WaitForApproval, "WAIT_FOR_APPROVAL", ""},
    {AutoApproveOnCreation, "AUTO_APPROVE_ON_CREATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::PaymentRequestStatus, PaymentRequestStatus,
    {Validating, "VALIDATING", ""},
    {ValidationFailed, "VALIDATION_FAILED", ""},
    {PendingApproval, "PENDING_APPROVAL", ""},
    {Approved, "APPROVED", ""},
    {Rejected, "REJECTED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Summary view of a payment request.
  class PaymentRequestSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the payment request.
    member payment_request_id : ::String, "paymentRequestId"

    # The unique identifier of the agreement associated with this payment
    # request.
    member agreement_id : ::String, "agreementId"

    # The current status of the payment request. Possible values include
    # `VALIDATING`, `VALIDATION_FAILED`, `PENDING_APPROVAL`, `APPROVED`,
    # `REJECTED`, and `CANCELLED`.
    member status : (AWS::MarketplaceAgreement::PaymentRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::PaymentRequestStatus

    # The descriptive name of the payment request.
    member name : ::String, "name"

    # The unique identifier of the charge created after the payment request
    # is approved. This field is only present for approved payment requests.
    member charge_id : ::String, "chargeId"

    # The amount charged or to be charged to the buyer.
    member charge_amount : ::String, "chargeAmount"

    # The currency code for the charge amount.
    member currency_code : ::String, "currencyCode"

    # The unique identifier of the invoice generated for the payment
    # request.
    member invoice_id : ::String, "invoiceId"

    # The date and time when the payment request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the payment request was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A single installment in a payment schedule template. Because the start
  # date of the renewed agreement isn't known when the offer is created, the
  # charge date of each installment is expressed as an offset from that
  # start date rather than as an absolute date.
  class PaymentScheduleEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The time between the start date of the renewed agreement and the date
    # this installment is charged. The duration is represented in the ISO
    # 8601 format in either whole months or whole days (for example, `P1M`
    # for 1 month or `P30D` for 30 days). All installments in a schedule use
    # the same unit.
    member charge_date_offset : ::String, "chargeDateOffset"

    # The percentage of the total contract value of the renewed agreement
    # that is charged in this installment. Valid values range from `0.01` to
    # `100.00`, with up to two decimal places.
    member charge_percentage : ::String, "chargePercentage"

    # The day of the month on which this installment is charged, from `1` to
    # `31`. Use this field to anchor the charge to a specific calendar day
    # within the month identified by `ChargeDateOffset`. This field is
    # supported only when `ChargeDateOffset` is expressed in months.
    member day_of_month : ::Int32, "dayOfMonth"

    define_shape_methods
  end

  # Defines an installment-based pricing model where customers are charged a
  # fixed price on different dates during the agreement validity period.
  # This is used most commonly for flexible payment schedule pricing.
  class PaymentScheduleTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Type of the term.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    # Defines the currency for the prices mentioned in the term.
    member currency_code : ::String, "currencyCode"

    # List of the payment schedule where each element defines one
    # installment of payment. It contains the information necessary for
    # calculating the price.
    member schedule : ::Array(AWS::MarketplaceAgreement::ScheduleItem), "schedule"

    define_shape_methods
  end

  # Defines the payment schedule that is applied to the renewed agreement.
  class PaymentScheduleTermTemplate
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The installments that make up the payment schedule of the renewed
    # agreement. The `ChargePercentage` values of all installments add up to
    # `100`.
    member schedule : ::Array(AWS::MarketplaceAgreement::PaymentScheduleEntry), "schedule"

    define_shape_methods
  end

  # A range of price increase percentages that the proposer can choose from
  # before the adjustment deadline of the agreement.
  #
  # `MinValue` will be less than `MaxValue`, and `DefaultValue` will fall
  # within the range. When the proposer authorizes a single percentage
  # instead of a range, `PriceIncrease` is a `FixedPercentage` rather than a
  # `PercentageRange`.
  class PercentageRange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The lowest percentage that the proposer can choose, from `0.00` to
    # `100.00` with up to two decimal places.
    member min_value : ::String, "minValue"

    # The highest percentage that the proposer can choose, from `0.00` to
    # `100.00` with up to two decimal places.
    member max_value : ::String, "maxValue"

    # The percentage that is applied if the proposer doesn't choose a value
    # before the adjustment deadline. Valid values range from `0.00` to
    # `100.00`, with up to two decimal places.
    member default_value : ::String, "defaultValue"

    define_shape_methods
  end

  # The price increase that is applied each time the agreement renews. Exactly
  # one of the following fields is set.
  module PriceIncrease
    module Readers
      define_variant_readers(
        {as_fixed_percentage, Variants::FixedPercentage, AWS::MarketplaceAgreement::FixedPercentage},
        {as_percentage_range, Variants::PercentageRange, AWS::MarketplaceAgreement::PercentageRange},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # A fixed price increase percentage that is applied at each renewal.
      class FixedPercentage
        getter value : AWS::MarketplaceAgreement::FixedPercentage

        def initialize(@value : AWS::MarketplaceAgreement::FixedPercentage)
        end

        include Readers
        override_variant_reader(as_fixed_percentage, AWS::MarketplaceAgreement::FixedPercentage)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("fixedPercentage")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      # A range of price increase percentages that the proposer can choose
      # from before the adjustment deadline of the agreement.
      class PercentageRange
        getter value : AWS::MarketplaceAgreement::PercentageRange

        def initialize(@value : AWS::MarketplaceAgreement::PercentageRange)
        end

        include Readers
        override_variant_reader(as_percentage_range, AWS::MarketplaceAgreement::PercentageRange)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("percentageRange")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::FixedPercentage | Variants::PercentageRange | Unknown

    define_variant_factories(
      {fixed_percentage, FixedPercentage, AWS::MarketplaceAgreement::FixedPercentage},
      {percentage_range, PercentageRange, AWS::MarketplaceAgreement::PercentageRange},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "fixedPercentage" then Variants::FixedPercentage.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::FixedPercentage))
                 when "percentageRange" then Variants::PercentageRange.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::PercentageRange))
                 else                        (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("PriceIncrease", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("PriceIncrease", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::PriceProtection, PriceProtection,
    {Enabled, "Enabled", ""},
    {Disabled, "Disabled", ""},
  )

  # Monetary amounts associated with an invoice line item group.
  class PricingCurrencyAmount
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The monetary amount before tax.
    member amount : ::String, "amount"

    # The maximum refundable amount as a string representation of a decimal
    # number.
    member max_adjustment_amount : ::String, "maxAdjustmentAmount"

    # The 3-letter ISO 4217 currency code (for example, `USD`, `EUR`,
    # `JPY`).
    member currency_code : ::String, "currencyCode"

    define_shape_methods
  end

  # A procurement system that approves through the buyer's procurement
  # integration.
  class ProcurementToolApprover
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the procurement system.
    member name : ::String, "name", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The decision of a procurement system.
  class ProcurementToolApproverOutcome
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The decision status of the approver. Possible values include `QUEUED`,
    # `PENDING_APPROVAL`, `APPROVED`, `REJECTED`, `EXPIRED`, and `SKIPPED`.
    member status : (AWS::MarketplaceAgreement::ApproverOutcomeStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::ApproverOutcomeStatus, required: true

    # **Required.**
    # The date and time when the decision was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the procurement system.
    member name : ::String, "name", required: true

    # The note that the approver provided with the decision.
    member note : ::String, "note"

    # The unique identifier of this approver in the agreement approval. An
    # administrator of the buyer's AWS organization passes it as
    # `approverOutcomeIdToOverride` to decide on the approver's behalf.
    member approver_outcome_id : ::String, "approverOutcomeId"

    # The purchase order references that the approver provided with the
    # decision.
    member purchase_orders : ::Array(AWS::MarketplaceAgreement::AgreementApprovalPurchaseOrder), "purchaseOrders"

    # The identity that decided on the procurement system's behalf. This
    # field is empty unless an administrator of the buyer's AWS organization
    # decided for the procurement system.
    member overridden_by : AWS::MarketplaceAgreement::CallerIdentity, "overriddenBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " status="
      @status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ", note="
      io << "[REDACTED]"
      io << ", approver_outcome_id="
      @approver_outcome_id.inspect(io)
      io << ", purchase_orders="
      @purchase_orders.inspect(io)
      io << ", overridden_by="
      @overridden_by.inspect(io)
      io << ">"
    end
  end

  # A summary of the proposal received from the proposer.
  class ProposalSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The list of resources involved in the agreement. The list is empty for
    # a `PrincipalPurchaseAgreement`, which covers no resources.
    member resources : ::Array(AWS::MarketplaceAgreement::Resource), "resources"

    # The unique identifier of the offer in AWS Marketplace. This field is
    # present only for a `PurchaseAgreement`.
    member offer_id : ::String, "offerId"

    # A unique identifier for the offer set containing this offer. All
    # agreements created from offers in this set include this identifier as
    # context. This field is present only for a `PurchaseAgreement`.
    member offer_set_id : ::String, "offerSetId"

    # The unique identifier of the principal offer that the agreement comes
    # from. This field is present only for a `PrincipalPurchaseAgreement`.
    member principal_offer_id : ::String, "principalOfferId"

    define_shape_methods
  end

  # Details of the party proposing the agreement terms,. This is commonly
  # the seller for `PurchaseAgreement`.
  class Proposer
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The AWS account ID of the proposer.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  # Contains information about a purchase order association to a charge
  # within an agreement.
  class PurchaseOrder
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the charge to associate the purchase order
    # with.
    member charge_id : ::String, "chargeId", required: true

    # The revision of the charge.
    member charge_revision : ::Int64, "chargeRevision"

    # The unique identifier of the agreement associated with this charge.
    member agreement_id : ::String, "agreementId"

    # The purchase order reference to associate with the charge.
    member purchase_order_reference : ::String, "purchaseOrderReference"

    define_shape_methods
  end

  # Defines the per unit rates for each individual product dimension.
  class RateCardItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Dimension for which the given entitlement applies. Dimensions
    # represent categories of capacity in a product and are specified when
    # the product is listed in AWS Marketplace.
    member dimension_key : ::String, "dimensionKey"

    # Per unit price for the product dimension that's used for calculating
    # the amount to be charged.
    member price : ::String, "price"

    # The per-Region price overrides for the product dimension. When a
    # Regional price is present for an AWS Region, it replaces the default
    # `price`. This field is absent when the offer doesn't define regional
    # price overrides.
    member regional_prices : ::Array(AWS::MarketplaceAgreement::RegionalPrice), "regionalPrices"

    define_shape_methods
  end

  # Defines a pricing model where customers are charged a fixed recurring
  # price at the end of each billing period.
  class RecurringPaymentTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Type of the term being updated.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    # Defines the currency for the prices mentioned in this term.
    member currency_code : ::String, "currencyCode"

    # Defines the recurrence at which buyers are charged.
    member billing_period : ::String, "billingPeriod"

    # Amount charged to the buyer every billing period.
    member price : ::String, "price"

    define_shape_methods
  end

  # A per-Region price override for a product dimension in a rate card.
  class RegionalPrice
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The AWS Region that the price override applies to.
    member region : ::String, "region", required: true

    # **Required.**
    # The per unit price for the product dimension in the specified AWS
    # Region.
    member price : ::String, "price", required: true

    define_shape_methods
  end

  class RejectAgreementApprovalRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The rejection decision for an agreement approval that the buyer's
    # organization requires.
    member buyer_agreement_approval_rejection_input : AWS::MarketplaceAgreement::BuyerAgreementApprovalRejectionInput, "buyerAgreementApprovalRejectionInput"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " buyer_agreement_approval_rejection_input="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RejectAgreementApprovalResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class RejectAgreementCancellationRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement associated with the
    # cancellation request.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The unique identifier of the cancellation request to reject.
    member agreement_cancellation_request_id : ::String, "agreementCancellationRequestId", required: true

    # **Required.**
    # The reason for rejecting the cancellation request (1-2000 characters).
    # This message is visible to the seller.
    member rejection_reason : ::String, "rejectionReason", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_id="
      @agreement_id.inspect(io)
      io << ", agreement_cancellation_request_id="
      @agreement_cancellation_request_id.inspect(io)
      io << ", rejection_reason="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RejectAgreementCancellationRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement associated with this
    # cancellation request.
    member agreement_id : ::String, "agreementId"

    # The unique identifier of the rejected cancellation request.
    member agreement_cancellation_request_id : ::String, "agreementCancellationRequestId"

    # The updated status of the cancellation request, which is `REJECTED`.
    member status : (AWS::MarketplaceAgreement::AgreementCancellationRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestStatus

    # The rejection reason provided by the buyer.
    member status_message : ::String, "statusMessage"

    # The original reason code provided when the cancellation request was
    # created.
    member reason_code : (AWS::MarketplaceAgreement::AgreementCancellationRequestReasonCode | ::String), "reasonCode", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestReasonCode

    # The detailed description of the cancellation reason, if provided.
    member description : ::String, "description"

    # The date and time when the cancellation request was originally
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the cancellation request was rejected.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_id="
      @agreement_id.inspect(io)
      io << ", agreement_cancellation_request_id="
      @agreement_cancellation_request_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", reason_code="
      @reason_code.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class RejectAgreementPaymentRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the payment request to reject.
    member payment_request_id : ::String, "paymentRequestId", required: true

    # **Required.**
    # The unique identifier of the agreement associated with the payment
    # request.
    member agreement_id : ::String, "agreementId", required: true

    # An optional reason for rejecting the payment request (1-250
    # characters). This message is visible to the seller.
    member rejection_reason : ::String, "rejectionReason"

    define_shape_methods
  end

  class RejectAgreementPaymentRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the rejected payment request.
    member payment_request_id : ::String, "paymentRequestId"

    # The unique identifier of the agreement associated with this payment
    # request.
    member agreement_id : ::String, "agreementId"

    # The updated status of the payment request, which is `REJECTED`.
    member status : (AWS::MarketplaceAgreement::PaymentRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::PaymentRequestStatus

    # The rejection reason provided by the buyer, if any.
    member status_message : ::String, "statusMessage"

    # The descriptive name of the payment request.
    member name : ::String, "name"

    # The detailed description of the payment request, if provided.
    member description : ::String, "description"

    # The amount that was requested to be charged.
    member charge_amount : ::String, "chargeAmount"

    # The currency code for the charge amount.
    member currency_code : ::String, "currencyCode"

    # The date and time when the payment request was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the payment request was rejected.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_request_id="
      @payment_request_id.inspect(io)
      io << ", agreement_id="
      @agreement_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", status_message="
      @status_message.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", charge_amount="
      @charge_amount.inspect(io)
      io << ", currency_code="
      @currency_code.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # The details of the renewal that applies at the end date of an agreement.
  class RenewalSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the offer that provides the terms for the
    # next renewal cycle. For most renewals, this is the same offer that the
    # agreement was created from.
    member offer_id : ::String, "offerId"

    define_shape_methods
  end

  # Defines that on graceful expiration of the agreement (when the agreement
  # ends on its pre-defined end date), a new agreement will be created using
  # the accepted terms on the existing agreement. In other words, the
  # agreement will be renewed. Presence of `RenewalTerm` in the offer
  # document means that auto-renewal is allowed. The acceptor will have the
  # option to accept or decline auto-renewal at the offer
  # acceptance/agreement creation. The acceptor can also change this flag
  # from `True` to `False` or `False` to `True`, within the limits set by
  # `LockoutPeriod` and `MaxRenewals`. Setting the flag to `True` doesn't by
  # itself guarantee that the agreement renews, because the proposer can
  # also opt out.
  class RenewalTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Category of the term being updated.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    # Additional parameters specified by the acceptor while accepting the
    # term.
    member configuration : AWS::MarketplaceAgreement::RenewalTermConfiguration, "configuration"

    # The renewal decision deadline, measured back from the end date of the
    # agreement. This is the last day either party can opt in to or opt out
    # of the renewal. The duration is represented in the ISO 8601 format in
    # whole days (for example, `P30D` for 30 days or `P60D` for 60 days).
    #
    # The field is `null` when no renewal decision deadline is set. In that
    # case, either party can change the auto-renewal decision up to the end
    # date of the agreement.
    member lockout_period : ::String, "lockoutPeriod"

    # The maximum number of times the agreement can be renewed. The field is
    # `null` when the number of renewals is unlimited.
    #
    # After the agreement reaches this limit, it expires on its end date
    # instead of renewing.
    member max_renewals : ::Int32, "maxRenewals"

    # The date by which the proposer must finalize the price increase for
    # the next renewal, measured back from the end date of the agreement.
    # The duration is represented in the ISO 8601 format in whole days (for
    # example, `P30D` for 30 days or `P60D` for 60 days).
    #
    # This field applies only when `PriceIncrease` is a `PercentageRange`.
    # The field is `null` when `PriceIncrease` is a `FixedPercentage`,
    # because the price increase is already fixed and there is nothing for
    # the proposer to finalize. If the proposer doesn't finalize a value by
    # the adjustment deadline, the `DefaultValue` of the range applies.
    #
    # `AdjustmentDeadline` must be greater than `LockoutPeriod`.
    member adjustment_deadline : ::String, "adjustmentDeadline"

    # The price increase that is applied each time the agreement renews. The
    # field is `null` when the price doesn't change at renewal.
    member price_increase : AWS::MarketplaceAgreement::PriceIncrease::Type, "priceIncrease", converter: AWS::MarketplaceAgreement::PriceIncrease

    # Defines how specific terms change each time the agreement renews. The
    # field is `null` when no terms change at renewal.
    member term_templates : ::Array(AWS::MarketplaceAgreement::TermTemplate::Type), "termTemplates", converter: AWS::MarketplaceAgreement::TermTemplate::JSONArrayConverter

    define_shape_methods
  end

  # Additional parameters specified by the acceptor while accepting the
  # term.
  class RenewalTermConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Defines whether the acceptor has chosen to auto-renew the agreement
    # when it reaches its end date. Can be set to `True` or `False`. The
    # acceptor can change this value within the limits set by
    # `LockoutPeriod` and `MaxRenewals`.
    member enable_auto_renew : ::Bool, "enableAutoRenew", required: true

    define_shape_methods
  end

  # Defines what is being accepted as part of the agreement creation or
  # update request, and it includes their configurations.
  class RequestedTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the term in the agreement proposal.
    member id : ::String, "id", required: true

    # Additional configuration for the requested terms. This configuration
    # is applicable only to the terms that accept a customer-provided
    # configuration, such as `ConfigurableUpfrontPricingTerm`.
    member configuration : AWS::MarketplaceAgreement::RequestedTermConfiguration::Type, "configuration", converter: AWS::MarketplaceAgreement::RequestedTermConfiguration

    define_shape_methods
  end

  # A tagged union that represents the term configuration provided by the
  # acceptor. Only one configuration is accepted per term.
  module RequestedTermConfiguration
    module Readers
      define_variant_readers(
        {as_configurable_upfront_pricing_term_configuration, Variants::ConfigurableUpfrontPricingTermConfiguration, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTermConfiguration},
        {as_renewal_term_configuration, Variants::RenewalTermConfiguration, AWS::MarketplaceAgreement::RenewalTermConfiguration},
        {as_variable_payment_term_configuration, Variants::VariablePaymentTermConfiguration, AWS::MarketplaceAgreement::VariablePaymentTermConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      class ConfigurableUpfrontPricingTermConfiguration
        getter value : AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTermConfiguration

        def initialize(@value : AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTermConfiguration)
        end

        include Readers
        override_variant_reader(as_configurable_upfront_pricing_term_configuration, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTermConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("configurableUpfrontPricingTermConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      class RenewalTermConfiguration
        getter value : AWS::MarketplaceAgreement::RenewalTermConfiguration

        def initialize(@value : AWS::MarketplaceAgreement::RenewalTermConfiguration)
        end

        include Readers
        override_variant_reader(as_renewal_term_configuration, AWS::MarketplaceAgreement::RenewalTermConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("renewalTermConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      class VariablePaymentTermConfiguration
        getter value : AWS::MarketplaceAgreement::VariablePaymentTermConfiguration

        def initialize(@value : AWS::MarketplaceAgreement::VariablePaymentTermConfiguration)
        end

        include Readers
        override_variant_reader(as_variable_payment_term_configuration, AWS::MarketplaceAgreement::VariablePaymentTermConfiguration)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("variablePaymentTermConfiguration")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::ConfigurableUpfrontPricingTermConfiguration | Variants::RenewalTermConfiguration | Variants::VariablePaymentTermConfiguration | Unknown

    define_variant_factories(
      {configurable_upfront_pricing_term_configuration, ConfigurableUpfrontPricingTermConfiguration, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTermConfiguration},
      {renewal_term_configuration, RenewalTermConfiguration, AWS::MarketplaceAgreement::RenewalTermConfiguration},
      {variable_payment_term_configuration, VariablePaymentTermConfiguration, AWS::MarketplaceAgreement::VariablePaymentTermConfiguration},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "configurableUpfrontPricingTermConfiguration" then Variants::ConfigurableUpfrontPricingTermConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::ConfigurableUpfrontPricingTermConfiguration))
                 when "renewalTermConfiguration"                    then Variants::RenewalTermConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::RenewalTermConfiguration))
                 when "variablePaymentTermConfiguration"            then Variants::VariablePaymentTermConfiguration.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::VariablePaymentTermConfiguration))
                 else                                                    (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RequestedTermConfiguration", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("RequestedTermConfiguration", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The list of resources involved in the agreement.
  class Resource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the resource.
    #
    # **Note:**
    #
    # We mention the term resource, which is most commonly a product, so a
    # `resourceId` is also a `productId`.
    member id : ::String, "id"

    # Type of the resource, which is the product (for example,
    # `SaaSProduct`, `AmiProduct`, `ContainerProduct`).
    member type_ : ::String, "type"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the error.
    member request_id : ::String, "requestId"

    # Description of the error.
    member message : ::String, "message"

    # The unique identifier for the resource.
    member resource_id : ::String, "resourceId"

    # The type of resource.
    member resource_type : (AWS::MarketplaceAgreement::ResourceType | ::String), "resourceType", converter: AWS::MarketplaceAgreement::Converters::ResourceType

    define_shape_methods
  end

  # Request references a resource which does not exist.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::ResourceType, ResourceType,
    {Agreement, "Agreement", ""},
    {AgreementRequest, "AgreementRequest", ""},
    {AgreementProposal, "AgreementProposal", ""},
    {Charge, "Charge", ""},
    {PaymentRequest, "PaymentRequest", ""},
    {Invoice, "Invoice", ""},
    {AgreementCancellationRequest, "AgreementCancellationRequest", ""},
    {BillingAdjustmentRequest, "BillingAdjustmentRequest", ""},
    {AgreementApproval, "AgreementApproval", ""},
    {AgreementRequestApprovalPlan, "AgreementRequestApprovalPlan", ""},
  )

  # An individual installment of the payment that includes the date and
  # amount of the charge.
  class ScheduleItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The date that the customer would pay the price defined in this payment
    # schedule term. Invoices are generated on the date provided.
    member charge_date : ::Time, "chargeDate", converter: AWS::JSON::EpochSecondsConverter

    # The price that the customer would pay on the scheduled date
    # (chargeDate).
    member charge_amount : ::String, "chargeAmount"

    define_shape_methods
  end

  class SearchAgreementsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The catalog in which the agreement was created.
    member catalog : ::String, "catalog"

    # The filter name and value pair used to return a specific list of
    # results.
    #
    # The following filters are supported:
    #
    # - `ResourceIdentifier` – The unique identifier of the resource. This
    #   filter is supported for a `PurchaseAgreement`, not for a
    #   `PrincipalPurchaseAgreement`.
    # - `ResourceType` – Type of the resource, which is the product
    #   (`AmiProduct`, `ContainerProduct`, `SaaSProduct`,
    #   `ProfessionalServicesProduct`, or `MachineLearningProduct`). This
    #   filter is supported for a `PurchaseAgreement`, not for a
    #   `PrincipalPurchaseAgreement`.
    # - `PartyType` – The party type of the caller. Use `Proposer` or
    #   `Acceptor`.
    # - `AcceptorAccountId` – The AWS account ID of the party accepting
    #   the agreement terms.
    # - `OfferId` – The unique identifier of the offer in which the terms
    #   are registered in the agreement token.
    # - `Status` – The current status of the agreement. Values include
    #   `ACTIVE`, `CANCELLED`, `EXPIRED`, `RENEWED`, `REPLACED`, and
    #   `TERMINATED`.
    # - `BeforeEndTime` – A date used to filter agreements with a date
    #   before the `endTime` of an agreement.
    # - `AfterEndTime` – A date used to filter agreements with a date
    #   after the `endTime` of an agreement.
    # - `BeforeStartTime` – A date used to filter agreements with a date
    #   before the `startTime` of an agreement.
    # - `AfterStartTime` – A date used to filter agreements with a date
    #   after the `startTime` of an agreement.
    # - `BeforeLastUpdateTime` – A date used to filter agreements with a
    #   date before the `lastUpdateTime` of an agreement.
    # - `AfterLastUpdateTime` – A date used to filter agreements with a
    #   date after the `lastUpdateTime` of an agreement.
    # - `AgreementType` – The type of agreement. Supported values include
    #   `PurchaseAgreement` and `PrincipalPurchaseAgreement`.
    # - `OfferSetId` – A unique identifier for the offer set containing
    #   this offer. All agreements created from offers in this set include
    #   this identifier as context.
    # - `EndTimeBehaviorType` – What happens to the agreement when it
    #   reaches its end date. Values include `RENEW`, `REPLACE`, and
    #   `EXPIRE`.
    # - `EndTimeBehaviorReasonCode` – The reason why the agreement doesn't
    #   renew at its end date. Values include `PROPOSER_RENEW_OPTED_OUT`,
    #   `ACCEPTOR_RENEW_OPTED_OUT`, `NO_RENEWAL_TERM`, and
    #   `RENEWAL_LIMIT_EXHAUSTED`.
    # - `InitialAgreementId` – The unique identifier of the very first
    #   agreement in a chain of related agreements. Use this filter to
    #   return every agreement in the same chain.
    # - `LicenseArn` – The Amazon Resource Name (ARN) of the AWS License
    #   Manager license associated with an entitlement granted by the
    #   agreement.
    # - `IncludesContactOfType` – The type of contact information on file
    #   for the agreement. Supported value includes `ACCEPTOR`.
    #
    # The `PartyType` filter is required. If you omit `AgreementType`, the
    # search returns `PurchaseAgreement` agreements.
    #
    # When the `PartyType` is `Proposer`, you can use any combination of the
    # preceding filters that the requested agreement type supports.
    #
    # The following filter combinations are supported when the `PartyType`
    # is `Acceptor` and the `AgreementType` is `PurchaseAgreement`:
    #
    # - `AgreementType`
    # - `AgreementType` + `Status`
    # - `AgreementType` + `EndTime`
    # - `AgreementType` + `Status` + `EndTime`
    # - `AgreementType` + `ResourceIdentifier`
    # - `AgreementType` + `ResourceIdentifier` + `EndTime`
    # - `AgreementType` + `ResourceIdentifier` + `Status`
    # - `AgreementType` + `ResourceIdentifier` + `Status` + `EndTime`
    # - `AgreementType` + `ResourceType`
    # - `AgreementType` + `ResourceType` + `EndTime`
    # - `AgreementType` + `OfferId`
    # - `AgreementType` + `OfferId` + `EndTime`
    # - `AgreementType` + `OfferId` + `Status`
    # - `AgreementType` + `OfferId` + `Status` + `EndTime`
    # - `AgreementType` + `OfferSetId`
    # - `AgreementType` + `OfferSetId` + `EndTime`
    # - `AgreementType` + `OfferSetId` + `Status`
    # - `AgreementType` + `OfferSetId` + `Status` + `EndTime`
    #
    # The following filter combinations are supported when the `PartyType`
    # is `Acceptor` and the `AgreementType` is `PrincipalPurchaseAgreement`:
    #
    # - `AgreementType`
    # - `AgreementType` + `Status`
    # - `AgreementType` + `EndTime`
    # - `AgreementType` + `Status` + `EndTime`
    #
    # **Note:**
    #
    # To filter by `EndTime`, you can use `BeforeEndTime`, `AfterEndTime`,
    # or both.
    member filters : ::Array(AWS::MarketplaceAgreement::Filter), "filters"

    # An object that contains the `SortBy` and `SortOrder` attributes. For
    # `SearchAgreements`, `SortBy` supports `EndTime` for both party types,
    # and `StartTime` and `LastUpdateTime` only when `PartyType` is
    # `Proposer`. The default `SortBy` value is `EndTime`.
    member sort : AWS::MarketplaceAgreement::Sort, "sort"

    # The maximum number of agreements to return in the response.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class SearchAgreementsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A summary of the agreement, including top-level attributes (for
    # example, the agreement ID, proposer, and acceptor).
    member agreement_view_summaries : ::Array(AWS::MarketplaceAgreement::AgreementViewSummary), "agreementViewSummaries"

    # The token used for pagination. The field is `null` if there are no
    # more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Differentiates between the mutually exclusive rate cards in the same
  # pricing term to be selected by the buyer.
  class Selector
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Category of selector.
    member type_ : ::String, "type"

    # Contract duration. This field supports the ISO 8601 format.
    member value : ::String, "value"

    define_shape_methods
  end

  class SendAgreementCancellationRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement for which the cancellation
    # request is being submitted.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The reason code for the cancellation request.
    member reason_code : (AWS::MarketplaceAgreement::AgreementCancellationRequestReasonCode | ::String), "reasonCode", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestReasonCode, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # An optional detailed description of the cancellation reason (1-2000
    # characters).
    member description : ::String, "description"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_id="
      @agreement_id.inspect(io)
      io << ", reason_code="
      @reason_code.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendAgreementCancellationRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier of the agreement.
    member agreement_id : ::String, "agreementId"

    # The unique identifier for the created cancellation request.
    member agreement_cancellation_request_id : ::String, "agreementCancellationRequestId"

    # The current status of the cancellation request. The initial status is
    # `PENDING_APPROVAL`.
    member status : (AWS::MarketplaceAgreement::AgreementCancellationRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestStatus

    # The reason code provided for the cancellation.
    member reason_code : (AWS::MarketplaceAgreement::AgreementCancellationRequestReasonCode | ::String), "reasonCode", converter: AWS::MarketplaceAgreement::Converters::AgreementCancellationRequestReasonCode

    # The detailed description of the cancellation reason, if provided.
    member description : ::String, "description"

    # The time when the cancellation request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the cancellation request was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_id="
      @agreement_id.inspect(io)
      io << ", agreement_cancellation_request_id="
      @agreement_cancellation_request_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", reason_code="
      @reason_code.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class SendAgreementPaymentRequestRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The unique identifier of the agreement for which the payment request
    # is being submitted. Use `GetAgreementTerms` to retrieve agreement term
    # details.
    member agreement_id : ::String, "agreementId", required: true

    # **Required.**
    # The unique identifier of the `VariablePaymentTerm` for the agreement
    # that the payment request is being sent for.
    member term_id : ::String, "termId", required: true

    # **Required.**
    # A descriptive name for the payment request (5-64 characters).
    member name : ::String, "name", required: true

    # **Required.**
    # The amount requested to be charged to the buyer, positive decimal
    # value in the currency of the accepted term.
    #
    # **Note:**
    #
    # A `ValidationException` is returned if the `chargeAmount` exceeds the
    # available balance, if the agreement doesn't have an active
    # `VariablePaymentTerm`, or if the `termId` is invalid.
    member charge_amount : ::String, "chargeAmount", required: true

    # An optional detailed description of the payment request (1-2000
    # characters).
    member description : ::String, "description"

    # An optional description to include on the invoice generated for the
    # payment request.
    member invoice_description : ::String, "invoiceDescription"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_token="
      @client_token.inspect(io)
      io << ", agreement_id="
      @agreement_id.inspect(io)
      io << ", term_id="
      @term_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", charge_amount="
      @charge_amount.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", invoice_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendAgreementPaymentRequestResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the sent payment request.
    member payment_request_id : ::String, "paymentRequestId"

    # The agreement identifier for this payment request.
    member agreement_id : ::String, "agreementId"

    # The current status of the payment request. The initial status is
    # `PENDING_APPROVAL`.
    member status : (AWS::MarketplaceAgreement::PaymentRequestStatus | ::String), "status", converter: AWS::MarketplaceAgreement::Converters::PaymentRequestStatus

    # The descriptive name of the payment request.
    member name : ::String, "name"

    # The detailed description of the payment request, if provided.
    member description : ::String, "description"

    # The description included on the invoice for the payment request.
    member invoice_description : ::String, "invoiceDescription"

    # The amount being charged to the buyer.
    member charge_amount : ::String, "chargeAmount"

    # The currency code for the charge amount (e.g., `USD`).
    member currency_code : ::String, "currencyCode"

    # The time when the payment request was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_request_id="
      @payment_request_id.inspect(io)
      io << ", agreement_id="
      @agreement_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", invoice_description="
      io << "[REDACTED]"
      io << ", charge_amount="
      @charge_amount.inspect(io)
      io << ", currency_code="
      @currency_code.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the error.
    member request_id : ::String, "requestId"

    # Description of the error.
    member message : ::String, "message"

    # The code of the quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    # The code of the service whose quota was exceeded.
    member service_code : ::String, "serviceCode"

    # The type of the resource that exceeded the quota.
    member resource_type : ::String, "resourceType"

    # The unique identifier of the resource that exceeded the quota.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # Request exceeded the maximum allowed limit (quota) for a specific
  # resource or API operation.
  class ServiceQuotaExceededException < ServiceError
    cbor_error ServiceQuotaExceededExceptionPayload, message: message
  end

  # An object that contains the `SortBy` and `SortOrder` attributes.
  class Sort
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The attribute on which the data is grouped, which can be `EndTime`,
    # `StartTime`, or `LastUpdateTime`. `StartTime` and `LastUpdateTime` are
    # supported only when `PartyType` is `Proposer`. The default value is
    # `EndTime`.
    member sort_by : ::String, "sortBy"

    # The sorting order, which can be `ASCENDING` or `DESCENDING`. The
    # default value is `ASCENDING`.
    member sort_order : (AWS::MarketplaceAgreement::SortOrder | ::String), "sortOrder", converter: AWS::MarketplaceAgreement::Converters::SortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  class StartAgreementApprovalsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the agreement request to start approvals for.
    member agreement_request_id : ::String, "agreementRequestId", required: true

    # **Required.**
    # The approval plans to start agreement approvals for.
    member plan_inputs : ::Array(AWS::MarketplaceAgreement::AgreementApprovalPlanInput::Type), "planInputs", converter: AWS::MarketplaceAgreement::AgreementApprovalPlanInput::JSONArrayConverter, required: true

    # An optional list of purchase order references to associate with
    # charges on the agreement request.
    member purchase_orders : ::Array(AWS::MarketplaceAgreement::AgreementApprovalPurchaseOrder), "purchaseOrders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_request_id="
      @agreement_request_id.inspect(io)
      io << ", plan_inputs="
      io << "[REDACTED]"
      io << ", purchase_orders="
      @purchase_orders.inspect(io)
      io << ">"
    end
  end

  class StartAgreementApprovalsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # An array of `AgreementApprovalSummary` objects, one for each agreement
    # approval that was started.
    member approval_summaries : ::Array(AWS::MarketplaceAgreement::AgreementApprovalSummary), "approvalSummaries", required: true

    define_shape_methods
  end

  # Defines the customer support available for the acceptors when they
  # purchase the software.
  class SupportTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Category of the term being updated.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    # Free-text field about the refund policy description that will be shown
    # to customers as is on the website and console.
    member refund_policy : ::String, "refundPolicy"

    define_shape_methods
  end

  # Represents a single tax breakdown entry with amount, rate, and type.
  class TaxBreakdownItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated tax amount.
    member amount : ::String, "amount"

    # The tax rate, in decimals.
    member rate : ::String, "rate"

    # The type of tax (for example, VAT, ST, or GST).
    member type_ : ::String, "type"

    define_shape_methods
  end

  # Configuration controls for tax estimation in the agreement request.
  class TaxConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Toggle to estimate tax as part of the response. Values include
    # `ENABLED` and `DISABLED`. Default is `DISABLED`.
    member tax_estimation : (AWS::MarketplaceAgreement::TaxEstimation | ::String), "taxEstimation", default: AWS::MarketplaceAgreement::TaxEstimation::Disabled, converter: AWS::MarketplaceAgreement::Converters::TaxEstimation

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::TaxEstimation, TaxEstimation,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Defines how a specific type of term changes each time the agreement
  # renews. Exactly one of the following fields is set.
  module TermTemplate
    module Readers
      define_variant_readers(
        {as_payment_schedule_term_template, Variants::PaymentScheduleTermTemplate, AWS::MarketplaceAgreement::PaymentScheduleTermTemplate},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers

      def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
        ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call(self.class.name))
        raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
      end
    end

    module Variants
      # Defines the payment schedule that is applied to the renewed agreement.
      class PaymentScheduleTermTemplate
        getter value : AWS::MarketplaceAgreement::PaymentScheduleTermTemplate

        def initialize(@value : AWS::MarketplaceAgreement::PaymentScheduleTermTemplate)
        end

        include Readers
        override_variant_reader(as_payment_schedule_term_template, AWS::MarketplaceAgreement::PaymentScheduleTermTemplate)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("paymentScheduleTermTemplate")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::PaymentScheduleTermTemplate | Unknown

    define_variant_factories(
      {payment_schedule_term_template, PaymentScheduleTermTemplate, AWS::MarketplaceAgreement::PaymentScheduleTermTemplate},
    )

    def self.from_cbor(decoder : ::AWS::Core::CBOR::Decoder) : Type
      value : Type? = nil
      decoder.read_map do |union_tag|
        next if decoder.null?
        if union_tag == "__type"
          decoder.skip
          next
        end
        parsed = case union_tag
                 when "paymentScheduleTermTemplate" then Variants::PaymentScheduleTermTemplate.new(::AWS::Core::CBOR.read_value(decoder, AWS::MarketplaceAgreement::PaymentScheduleTermTemplate))
                 else                                    (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TermTemplate", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("TermTemplate", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier for the error.
    member request_id : ::String, "requestId"

    # Description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Request was denied due to request throttling.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::Timing, Timing,
    {OnAcceptance, "ON_ACCEPTANCE", ""},
    {Scheduled, "SCHEDULED", ""},
    {BillingPeriod, "BILLING_PERIOD", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
  )

  class UpdatePurchaseOrdersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Contains information about purchase order associations.
    member purchase_orders : ::Array(AWS::MarketplaceAgreement::PurchaseOrder), "purchaseOrders", required: true

    define_shape_methods
  end

  class UpdatePurchaseOrdersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # Defines a usage-based pricing model (typically, pay-as-you-go pricing),
  # where the customers are charged based on product usage.
  class UsageBasedPricingTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Category of the term.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    # Defines the currency for the prices mentioned in the term.
    member currency_code : ::String, "currencyCode"

    # List of rate cards.
    member rate_cards : ::Array(AWS::MarketplaceAgreement::UsageBasedRateCardItem), "rateCards"

    define_shape_methods
  end

  # Within the pay-as-you-go model defined under `UsageBasedPricingTerm`,
  # the `UsageBasedRateCardItem` defines an individual rate for a product
  # dimension.
  class UsageBasedRateCardItem
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Defines the per unit rates for product dimensions.
    member rate_card : ::Array(AWS::MarketplaceAgreement::RateCardItem), "rateCard"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique identifier associated with the error.
    member request_id : ::String, "requestId"

    # Description of the error.
    member message : ::String, "message"

    # The reason associated with the error.
    member reason : (AWS::MarketplaceAgreement::ValidationExceptionReason | ::String), "reason", converter: AWS::MarketplaceAgreement::Converters::ValidationExceptionReason

    # The fields associated with the error.
    member fields : ::Array(AWS::MarketplaceAgreement::ValidationExceptionField), "fields"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  class ValidationException < ServiceError
    cbor_error ValidationExceptionPayload, message: message
  end

  # The input fails to satisfy the constraints specified by the service.
  class ValidationExceptionField
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the field associated with the error.
    member name : ::String, "name", required: true

    # **Required.**
    # See applicable actions.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MarketplaceAgreement::ValidationExceptionReason, ValidationExceptionReason,
    {ClosedAgreementApproval, "CLOSED_AGREEMENT_APPROVAL", ""},
    {QueuedAgreementApproval, "QUEUED_AGREEMENT_APPROVAL", ""},
    {InvalidAgreementApprovalId, "INVALID_AGREEMENT_APPROVAL_ID", ""},
    {MissingAgreementApprovalId, "MISSING_AGREEMENT_APPROVAL_ID", ""},
    {DuplicatePlanReference, "DUPLICATE_PLAN_REFERENCE", ""},
    {InvalidPlanInputs, "INVALID_PLAN_INPUTS", ""},
    {PendingApprovalAgreementRequest, "PENDING_APPROVAL_AGREEMENT_REQUEST", ""},
    {MissingBillingAdjustments, "MISSING_BILLING_ADJUSTMENTS", ""},
    {BillingAdjustmentsLimitExceeded, "BILLING_ADJUSTMENTS_LIMIT_EXCEEDED", ""},
    {MissingInvoiceId, "MISSING_INVOICE_ID", ""},
    {InvalidAdjustmentAmount, "INVALID_ADJUSTMENT_AMOUNT", ""},
    {MissingAdjustmentAmount, "MISSING_ADJUSTMENT_AMOUNT", ""},
    {InvalidReasonCode, "INVALID_REASON_CODE", ""},
    {MissingReasonCode, "MISSING_REASON_CODE", ""},
    {MissingDescription, "MISSING_DESCRIPTION", ""},
    {InvalidInvoiceAdjustmentPeriod, "INVALID_INVOICE_ADJUSTMENT_PERIOD", ""},
    {InvalidCurrencyCode, "INVALID_CURRENCY_CODE", ""},
    {MissingCurrencyCode, "MISSING_CURRENCY_CODE", ""},
    {ExceededMaximumAdjustmentAmount, "EXCEEDED_MAXIMUM_ADJUSTMENT_AMOUNT", ""},
    {MissingBillingAdjustmentRequestEntry, "MISSING_BILLING_ADJUSTMENT_REQUEST_ENTRY", ""},
    {MultipleAgreementIds, "MULTIPLE_AGREEMENT_IDS", ""},
    {InvalidAgreementCancellationRequestId, "INVALID_AGREEMENT_CANCELLATION_REQUEST_ID", ""},
    {MissingAgreementCancellationRequestId, "MISSING_AGREEMENT_CANCELLATION_REQUEST_ID", ""},
    {MissingReason, "MISSING_REASON", ""},
    {InvalidReason, "INVALID_REASON", ""},
    {InvalidStatus, "INVALID_STATUS", ""},
    {InvalidAgreementId, "INVALID_AGREEMENT_ID", ""},
    {MissingAgreementId, "MISSING_AGREEMENT_ID", ""},
    {InvalidCatalog, "INVALID_CATALOG", ""},
    {InvalidFilters, "INVALID_FILTERS", ""},
    {InvalidFilterName, "INVALID_FILTER_NAME", ""},
    {MissingFilterName, "MISSING_FILTER_NAME", ""},
    {InvalidFilterValues, "INVALID_FILTER_VALUES", ""},
    {MissingFilterValues, "MISSING_FILTER_VALUES", ""},
    {InvalidSortBy, "INVALID_SORT_BY", ""},
    {InvalidSortOrder, "INVALID_SORT_ORDER", ""},
    {InvalidNextToken, "INVALID_NEXT_TOKEN", ""},
    {InvalidMaxResults, "INVALID_MAX_RESULTS", ""},
    {InvalidTermId, "INVALID_TERM_ID", ""},
    {MissingTermId, "MISSING_TERM_ID", ""},
    {MissingName, "MISSING_NAME", ""},
    {InvalidName, "INVALID_NAME", ""},
    {InvalidDescription, "INVALID_DESCRIPTION", ""},
    {MissingChargeAmount, "MISSING_CHARGE_AMOUNT", ""},
    {InvalidChargeAmount, "INVALID_CHARGE_AMOUNT", ""},
    {MissingPaymentRequestId, "MISSING_PAYMENT_REQUEST_ID", ""},
    {InvalidPaymentRequestId, "INVALID_PAYMENT_REQUEST_ID", ""},
    {MissingPartyType, "MISSING_PARTY_TYPE", ""},
    {InvalidPartyType, "INVALID_PARTY_TYPE", ""},
    {UnsupportedFilters, "UNSUPPORTED_FILTERS", ""},
    {InvalidClientToken, "INVALID_CLIENT_TOKEN", ""},
    {InvalidIntent, "INVALID_INTENT", ""},
    {MissingIntent, "MISSING_INTENT", ""},
    {InvalidSourceAgreementIdentifier, "INVALID_SOURCE_AGREEMENT_IDENTIFIER", ""},
    {MissingSourceAgreementIdentifier, "MISSING_SOURCE_AGREEMENT_IDENTIFIER", ""},
    {InvalidAgreementProposalIdentifier, "INVALID_AGREEMENT_PROPOSAL_IDENTIFIER", ""},
    {MissingAgreementProposalIdentifier, "MISSING_AGREEMENT_PROPOSAL_IDENTIFIER", ""},
    {InvalidRequestedTerms, "INVALID_REQUESTED_TERMS", ""},
    {MissingRequestedTerms, "MISSING_REQUESTED_TERMS", ""},
    {InvalidRequestedTermId, "INVALID_REQUESTED_TERM_ID", ""},
    {MissingRequestedTermId, "MISSING_REQUESTED_TERM_ID", ""},
    {InvalidRequestedTermConfiguration, "INVALID_REQUESTED_TERM_CONFIGURATION", ""},
    {MissingRequestedTermConfiguration, "MISSING_REQUESTED_TERM_CONFIGURATION", ""},
    {InvalidAgreementRequestId, "INVALID_AGREEMENT_REQUEST_ID", ""},
    {MissingAgreementRequestId, "MISSING_AGREEMENT_REQUEST_ID", ""},
    {InvalidPurchaseOrders, "INVALID_PURCHASE_ORDERS", ""},
    {MissingPurchaseOrders, "MISSING_PURCHASE_ORDERS", ""},
    {InvalidChargeId, "INVALID_CHARGE_ID", ""},
    {MissingChargeId, "MISSING_CHARGE_ID", ""},
    {InvalidChargeRevision, "INVALID_CHARGE_REVISION", ""},
    {MissingChargeRevision, "MISSING_CHARGE_REVISION", ""},
    {InvalidAgreementType, "INVALID_AGREEMENT_TYPE", ""},
    {InvalidPurchaseOrderReference, "INVALID_PURCHASE_ORDER_REFERENCE", ""},
    {InactiveAgreement, "INACTIVE_AGREEMENT", ""},
    {SupersededAgreementProposal, "SUPERSEDED_AGREEMENT_PROPOSAL", ""},
    {ExpiredAgreementProposal, "EXPIRED_AGREEMENT_PROPOSAL", ""},
    {InvalidAcceptorContact, "INVALID_ACCEPTOR_CONTACT", ""},
    {MissingMandatoryTerms, "MISSING_MANDATORY_TERMS", ""},
    {IncompatibleTerms, "INCOMPATIBLE_TERMS", ""},
    {MissingUsageAgreement, "MISSING_USAGE_AGREEMENT", ""},
    {InvalidIncrementalCharge, "INVALID_INCREMENTAL_CHARGE", ""},
    {MissingAccountAddress, "MISSING_ACCOUNT_ADDRESS", ""},
    {UnsupportedAction, "UNSUPPORTED_ACTION", ""},
    {InvalidRejectionReason, "INVALID_REJECTION_REASON", ""},
    {InvalidPaymentRequestStatus, "INVALID_PAYMENT_REQUEST_STATUS", ""},
    {Other, "OTHER", ""},
    {DuplicateCharges, "DUPLICATE_CHARGES", ""},
    {UnsupportedAccountPlan, "UNSUPPORTED_ACCOUNT_PLAN", ""},
    {DuplicateAgreementInOrganization, "DUPLICATE_AGREEMENT_IN_ORGANIZATION", ""},
    {MissingAwsLicenseManagerUserSubscriptionsSlr, "MISSING_AWS_LICENSE_MANAGER_USER_SUBSCRIPTIONS_SLR", ""},
    {MissingPurchaseOrderReference, "MISSING_PURCHASE_ORDER_REFERENCE", ""},
    {InvalidResourceId, "INVALID_RESOURCE_ID", ""},
    {ClosedAgreementRequest, "CLOSED_AGREEMENT_REQUEST", ""},
    {IncompatibleAgreementRequest, "INCOMPATIBLE_AGREEMENT_REQUEST", ""},
    {RejectedByAgreementApprovalPolicy, "REJECTED_BY_AGREEMENT_APPROVAL_POLICY", ""},
    {MissingPlanInputs, "MISSING_PLAN_INPUTS", ""},
    {InvalidApproverOutcomeIdToOverride, "INVALID_APPROVER_OUTCOME_ID_TO_OVERRIDE", ""},
    {InvalidNote, "INVALID_NOTE", ""},
    {MissingNote, "MISSING_NOTE", ""},
    {InvalidApprovalType, "INVALID_APPROVAL_TYPE", ""},
    {MissingSortBy, "MISSING_SORT_BY", ""},
  )

  # Defines the conditions that will keep an agreement created from this
  # offer valid.
  class ValidityTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Category of the term being updated.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    # Defines the duration that the agreement remains active. If
    # `AgreementStartDate` isn't provided, the agreement duration is
    # relative to the agreement signature time. The duration is represented
    # in the ISO_8601 format.
    member agreement_duration : ::String, "agreementDuration"

    # Defines the date when agreement starts. The agreement starts at
    # 00:00:00.000 UTC on the date provided. If `AgreementStartDate` isn't
    # provided, the agreement start date is determined based on agreement
    # signature time.
    member agreement_start_date : ::Time, "agreementStartDate", converter: AWS::JSON::EpochSecondsConverter

    # Defines the date when the agreement ends. The agreement ends at
    # 23:59:59.999 UTC on the date provided. If `AgreementEndDate` isn't
    # provided, the agreement end date is determined by the validity of
    # individual terms.
    member agreement_end_date : ::Time, "agreementEndDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Defines a payment model where sellers can submit variable payment
  # requests up to a maximum charge amount, with configurable approval
  # strategies and expiration timelines.
  class VariablePaymentTerm
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Type of the term.
    member type_ : ::String, "type"

    # The unique identifier for the term.
    member id : ::String, "id"

    # Defines the currency for the prices mentioned in the term.
    member currency_code : ::String, "currencyCode"

    # The maximum total amount that can be charged to the customer through
    # variable payment requests under this term.
    member max_total_charge_amount : ::String, "maxTotalChargeAmount"

    # Additional parameters specified by the acceptor while accepting the
    # term.
    member configuration : AWS::MarketplaceAgreement::VariablePaymentTermConfiguration, "configuration"

    # The payment request approval strategies that the proposer allows
    # acceptors to select when accepting the term. Supported values are
    # `AUTO_APPROVE_ON_EXPIRATION`, `WAIT_FOR_APPROVAL`, and
    # `AUTO_APPROVE_ON_CREATION`.
    member payment_request_approval_strategies : ::Array((AWS::MarketplaceAgreement::PaymentRequestApprovalStrategy | ::String)), "paymentRequestApprovalStrategies", converter: ::JSON::ArrayConverter(AWS::MarketplaceAgreement::Converters::PaymentRequestApprovalStrategy)

    define_shape_methods
  end

  # Additional parameters specified by the acceptor while accepting the
  # variable payment term.
  class VariablePaymentTermConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Defines the strategy for approving payment requests. Values include
    # `AUTO_APPROVE_ON_EXPIRATION` and `WAIT_FOR_APPROVAL`
    member payment_request_approval_strategy : (AWS::MarketplaceAgreement::PaymentRequestApprovalStrategy | ::String), "paymentRequestApprovalStrategy", converter: AWS::MarketplaceAgreement::Converters::PaymentRequestApprovalStrategy, required: true

    # Defines the duration after which a payment request is automatically
    # approved if no further action is taken. This only applies when the
    # payment request approval strategy is set to
    # `AUTO_APPROVE_ON_EXPIRATION`. The duration is represented in the
    # ISO_8601 format (for example, P10D for 10 days).
    member expiration_duration : ::String, "expirationDuration"

    define_shape_methods
  end
end
