require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PaymentCryptographyData
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # Parameters to derive the confidentiality and integrity keys for a
  # payment card using Amex derivation method.
  class AmexAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The method to use when deriving the master key for a payment card
    # using Amex derivation.
    member major_key_derivation_mode : (AWS::PaymentCryptographyData::MajorKeyDerivationMode | ::String), "MajorKeyDerivationMode", converter: AWS::PaymentCryptographyData::Converters::MajorKeyDerivationMode, required: true

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN). Typically 00 is used, if no value
    # is provided by the terminal.
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The transaction counter of the current transaction that is provided by
    # the terminal during transaction processing.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    # **Required.**
    # The `keyArn` of the issuer master key for cryptogram (IMK-AC) for the
    # payment card.
    member authorization_request_key_identifier : ::String, "AuthorizationRequestKeyIdentifier", required: true

    # The encrypted pinblock of the old pin stored on the chip card.
    member current_pin_attributes : AWS::PaymentCryptographyData::CurrentPinAttributes, "CurrentPinAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " major_key_derivation_mode="
      @major_key_derivation_mode.inspect(io)
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", application_transaction_counter="
      @application_transaction_counter.inspect(io)
      io << ", authorization_request_key_identifier="
      @authorization_request_key_identifier.inspect(io)
      io << ", current_pin_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Card data parameters that are required to generate a Card Security Code
  # (CSC2) for an AMEX payment card.
  class AmexCardSecurityCodeVersion1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expiry date of a payment card.
    member card_expiry_date : ::String, "CardExpiryDate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " card_expiry_date="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Card data parameters that are required to generate a Card Security Code
  # (CSC2) for an AMEX payment card.
  class AmexCardSecurityCodeVersion2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expiry date of a payment card.
    member card_expiry_date : ::String, "CardExpiryDate", required: true

    # **Required.**
    # The service code of the AMEX payment card. This is different from the
    # Card Security Code (CSC).
    member service_code : ::String, "ServiceCode", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " card_expiry_date="
      io << "[REDACTED]"
      io << ", service_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameter information for generating a random key for KEK validation to
  # perform node-to-node initialization.
  module As2805KekValidationType
    module Readers
      define_variant_readers(
        {as_kek_validation_request, Variants::KekValidationRequest, AWS::PaymentCryptographyData::KekValidationRequest},
        {as_kek_validation_response, Variants::KekValidationResponse, AWS::PaymentCryptographyData::KekValidationResponse},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameter information for generating a KEK validation request during
      # node-to-node initialization.
      class KekValidationRequest
        getter value : AWS::PaymentCryptographyData::KekValidationRequest

        def initialize(@value : AWS::PaymentCryptographyData::KekValidationRequest)
        end

        include Readers
        override_variant_reader(as_kek_validation_request, AWS::PaymentCryptographyData::KekValidationRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::KekValidationRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameter information for generating a KEK validation response during
      # node-to-node initialization.
      class KekValidationResponse
        getter value : AWS::PaymentCryptographyData::KekValidationResponse

        def initialize(@value : AWS::PaymentCryptographyData::KekValidationResponse)
        end

        include Readers
        override_variant_reader(as_kek_validation_response, AWS::PaymentCryptographyData::KekValidationResponse)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::KekValidationResponse.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::KekValidationRequest | Variants::KekValidationResponse | Unknown

    define_variant_factories(
      {kek_validation_request, KekValidationRequest, AWS::PaymentCryptographyData::KekValidationRequest},
      {kek_validation_response, KekValidationResponse, AWS::PaymentCryptographyData::KekValidationResponse},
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
                 when "KekValidationRequest"  then Variants::KekValidationRequest.new(pull)
                 when "KekValidationResponse" then Variants::KekValidationResponse.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "As2805KekValidationType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "As2805KekValidationType",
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
              in Variants::KekValidationRequest  then "KekValidationRequest"
              in Variants::KekValidationResponse then "KekValidationResponse"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::As2805KekValidationType::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::As2805KekValidationType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::As2805KekValidationType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::As2805KekValidationType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::As2805KekValidationType.to_json(__v, json) } }
        end
      end
    end
  end

  # Parameter information to use a PEK derived using AS2805.
  class As2805PekDerivationAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The system trace audit number for the transaction.
    member system_trace_audit_number : ::String, "SystemTraceAuditNumber", required: true

    # **Required.**
    # The transaction amount for the transaction.
    member transaction_amount : ::String, "TransactionAmount", required: true

    define_shape_methods
  end

  # Parameters for plaintext encryption using asymmetric keys.
  class AsymmetricEncryptionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The padding to be included with the data.
    member padding_type : (AWS::PaymentCryptographyData::PaddingType | ::String), "PaddingType", converter: AWS::PaymentCryptographyData::Converters::PaddingType

    define_shape_methods
  end

  # Card data parameters that are required to generate Card Verification
  # Values (CVV/CVV2), Dynamic Card Verification Values (dCVV/dCVV2), or Card
  # Security Codes (CSC).
  module CardGenerationAttributes
    module Readers
      define_variant_readers(
        {as_amex_card_security_code_version1, Variants::AmexCardSecurityCodeVersion1, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1},
        {as_amex_card_security_code_version2, Variants::AmexCardSecurityCodeVersion2, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2},
        {as_card_verification_value1, Variants::CardVerificationValue1, AWS::PaymentCryptographyData::CardVerificationValue1},
        {as_card_verification_value2, Variants::CardVerificationValue2, AWS::PaymentCryptographyData::CardVerificationValue2},
        {as_card_holder_verification_value, Variants::CardHolderVerificationValue, AWS::PaymentCryptographyData::CardHolderVerificationValue},
        {as_dynamic_card_verification_code, Variants::DynamicCardVerificationCode, AWS::PaymentCryptographyData::DynamicCardVerificationCode},
        {as_dynamic_card_verification_value, Variants::DynamicCardVerificationValue, AWS::PaymentCryptographyData::DynamicCardVerificationValue},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class AmexCardSecurityCodeVersion1
        getter value : AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1

        def initialize(@value : AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1)
        end

        include Readers
        override_variant_reader(as_amex_card_security_code_version1, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to generate a Card Security
      # Code (CSC2) for an AMEX payment card.
      class AmexCardSecurityCodeVersion2
        getter value : AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2

        def initialize(@value : AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2)
        end

        include Readers
        override_variant_reader(as_amex_card_security_code_version2, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to generate Card Verification
      # Value (CVV) for the payment card.
      class CardVerificationValue1
        getter value : AWS::PaymentCryptographyData::CardVerificationValue1

        def initialize(@value : AWS::PaymentCryptographyData::CardVerificationValue1)
        end

        include Readers
        override_variant_reader(as_card_verification_value1, AWS::PaymentCryptographyData::CardVerificationValue1)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::CardVerificationValue1.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to generate Card Verification
      # Value (CVV2) for the payment card.
      class CardVerificationValue2
        getter value : AWS::PaymentCryptographyData::CardVerificationValue2

        def initialize(@value : AWS::PaymentCryptographyData::CardVerificationValue2)
        end

        include Readers
        override_variant_reader(as_card_verification_value2, AWS::PaymentCryptographyData::CardVerificationValue2)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::CardVerificationValue2.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to generate a cardholder
      # verification value for the payment card.
      class CardHolderVerificationValue
        getter value : AWS::PaymentCryptographyData::CardHolderVerificationValue

        def initialize(@value : AWS::PaymentCryptographyData::CardHolderVerificationValue)
        end

        include Readers
        override_variant_reader(as_card_holder_verification_value, AWS::PaymentCryptographyData::CardHolderVerificationValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::CardHolderVerificationValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to generate CDynamic Card
      # Verification Code (dCVC) for the payment card.
      class DynamicCardVerificationCode
        getter value : AWS::PaymentCryptographyData::DynamicCardVerificationCode

        def initialize(@value : AWS::PaymentCryptographyData::DynamicCardVerificationCode)
        end

        include Readers
        override_variant_reader(as_dynamic_card_verification_code, AWS::PaymentCryptographyData::DynamicCardVerificationCode)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::DynamicCardVerificationCode.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to generate CDynamic Card
      # Verification Value (dCVV) for the payment card.
      class DynamicCardVerificationValue
        getter value : AWS::PaymentCryptographyData::DynamicCardVerificationValue

        def initialize(@value : AWS::PaymentCryptographyData::DynamicCardVerificationValue)
        end

        include Readers
        override_variant_reader(as_dynamic_card_verification_value, AWS::PaymentCryptographyData::DynamicCardVerificationValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::DynamicCardVerificationValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AmexCardSecurityCodeVersion1 | Variants::AmexCardSecurityCodeVersion2 | Variants::CardVerificationValue1 | Variants::CardVerificationValue2 | Variants::CardHolderVerificationValue | Variants::DynamicCardVerificationCode | Variants::DynamicCardVerificationValue | Unknown

    define_variant_factories(
      {amex_card_security_code_version1, AmexCardSecurityCodeVersion1, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1},
      {amex_card_security_code_version2, AmexCardSecurityCodeVersion2, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2},
      {card_verification_value1, CardVerificationValue1, AWS::PaymentCryptographyData::CardVerificationValue1},
      {card_verification_value2, CardVerificationValue2, AWS::PaymentCryptographyData::CardVerificationValue2},
      {card_holder_verification_value, CardHolderVerificationValue, AWS::PaymentCryptographyData::CardHolderVerificationValue},
      {dynamic_card_verification_code, DynamicCardVerificationCode, AWS::PaymentCryptographyData::DynamicCardVerificationCode},
      {dynamic_card_verification_value, DynamicCardVerificationValue, AWS::PaymentCryptographyData::DynamicCardVerificationValue},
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
                 when "AmexCardSecurityCodeVersion1" then Variants::AmexCardSecurityCodeVersion1.new(pull)
                 when "AmexCardSecurityCodeVersion2" then Variants::AmexCardSecurityCodeVersion2.new(pull)
                 when "CardVerificationValue1"       then Variants::CardVerificationValue1.new(pull)
                 when "CardVerificationValue2"       then Variants::CardVerificationValue2.new(pull)
                 when "CardHolderVerificationValue"  then Variants::CardHolderVerificationValue.new(pull)
                 when "DynamicCardVerificationCode"  then Variants::DynamicCardVerificationCode.new(pull)
                 when "DynamicCardVerificationValue" then Variants::DynamicCardVerificationValue.new(pull)
                 else                                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CardGenerationAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CardGenerationAttributes",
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
              in Variants::AmexCardSecurityCodeVersion1 then "AmexCardSecurityCodeVersion1"
              in Variants::AmexCardSecurityCodeVersion2 then "AmexCardSecurityCodeVersion2"
              in Variants::CardVerificationValue1       then "CardVerificationValue1"
              in Variants::CardVerificationValue2       then "CardVerificationValue2"
              in Variants::CardHolderVerificationValue  then "CardHolderVerificationValue"
              in Variants::DynamicCardVerificationCode  then "DynamicCardVerificationCode"
              in Variants::DynamicCardVerificationValue then "DynamicCardVerificationValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::CardGenerationAttributes::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::CardGenerationAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::CardGenerationAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::CardGenerationAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::CardGenerationAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  # Card data parameters that are required to generate a cardholder
  # verification value for the payment card.
  class CardHolderVerificationValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A random number generated by the issuer.
    member unpredictable_number : ::String, "UnpredictableNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN).
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The transaction counter value that comes from a point of sale
    # terminal.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    define_shape_methods
  end

  # Card data parameters that are requried to verify Card Verification Values
  # (CVV/CVV2), Dynamic Card Verification Values (dCVV/dCVV2), or Card
  # Security Codes (CSC).
  module CardVerificationAttributes
    module Readers
      define_variant_readers(
        {as_amex_card_security_code_version1, Variants::AmexCardSecurityCodeVersion1, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1},
        {as_amex_card_security_code_version2, Variants::AmexCardSecurityCodeVersion2, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2},
        {as_card_verification_value1, Variants::CardVerificationValue1, AWS::PaymentCryptographyData::CardVerificationValue1},
        {as_card_verification_value2, Variants::CardVerificationValue2, AWS::PaymentCryptographyData::CardVerificationValue2},
        {as_card_holder_verification_value, Variants::CardHolderVerificationValue, AWS::PaymentCryptographyData::CardHolderVerificationValue},
        {as_dynamic_card_verification_code, Variants::DynamicCardVerificationCode, AWS::PaymentCryptographyData::DynamicCardVerificationCode},
        {as_dynamic_card_verification_value, Variants::DynamicCardVerificationValue, AWS::PaymentCryptographyData::DynamicCardVerificationValue},
        {as_discover_dynamic_card_verification_code, Variants::DiscoverDynamicCardVerificationCode, AWS::PaymentCryptographyData::DiscoverDynamicCardVerificationCode},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class AmexCardSecurityCodeVersion1
        getter value : AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1

        def initialize(@value : AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1)
        end

        include Readers
        override_variant_reader(as_amex_card_security_code_version1, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to verify a Card Security Code
      # (CSC2) for an AMEX payment card.
      class AmexCardSecurityCodeVersion2
        getter value : AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2

        def initialize(@value : AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2)
        end

        include Readers
        override_variant_reader(as_amex_card_security_code_version2, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to verify Card Verification
      # Value (CVV) for the payment card.
      class CardVerificationValue1
        getter value : AWS::PaymentCryptographyData::CardVerificationValue1

        def initialize(@value : AWS::PaymentCryptographyData::CardVerificationValue1)
        end

        include Readers
        override_variant_reader(as_card_verification_value1, AWS::PaymentCryptographyData::CardVerificationValue1)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::CardVerificationValue1.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to verify Card Verification
      # Value (CVV2) for the payment card.
      class CardVerificationValue2
        getter value : AWS::PaymentCryptographyData::CardVerificationValue2

        def initialize(@value : AWS::PaymentCryptographyData::CardVerificationValue2)
        end

        include Readers
        override_variant_reader(as_card_verification_value2, AWS::PaymentCryptographyData::CardVerificationValue2)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::CardVerificationValue2.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to verify a cardholder
      # verification value for the payment card.
      class CardHolderVerificationValue
        getter value : AWS::PaymentCryptographyData::CardHolderVerificationValue

        def initialize(@value : AWS::PaymentCryptographyData::CardHolderVerificationValue)
        end

        include Readers
        override_variant_reader(as_card_holder_verification_value, AWS::PaymentCryptographyData::CardHolderVerificationValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::CardHolderVerificationValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to verify CDynamic Card
      # Verification Code (dCVC) for the payment card.
      class DynamicCardVerificationCode
        getter value : AWS::PaymentCryptographyData::DynamicCardVerificationCode

        def initialize(@value : AWS::PaymentCryptographyData::DynamicCardVerificationCode)
        end

        include Readers
        override_variant_reader(as_dynamic_card_verification_code, AWS::PaymentCryptographyData::DynamicCardVerificationCode)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::DynamicCardVerificationCode.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to verify CDynamic Card
      # Verification Value (dCVV) for the payment card.
      class DynamicCardVerificationValue
        getter value : AWS::PaymentCryptographyData::DynamicCardVerificationValue

        def initialize(@value : AWS::PaymentCryptographyData::DynamicCardVerificationValue)
        end

        include Readers
        override_variant_reader(as_dynamic_card_verification_value, AWS::PaymentCryptographyData::DynamicCardVerificationValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::DynamicCardVerificationValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Card data parameters that are required to verify CDynamic Card
      # Verification Code (dCVC) for the payment card.
      class DiscoverDynamicCardVerificationCode
        getter value : AWS::PaymentCryptographyData::DiscoverDynamicCardVerificationCode

        def initialize(@value : AWS::PaymentCryptographyData::DiscoverDynamicCardVerificationCode)
        end

        include Readers
        override_variant_reader(as_discover_dynamic_card_verification_code, AWS::PaymentCryptographyData::DiscoverDynamicCardVerificationCode)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::DiscoverDynamicCardVerificationCode.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AmexCardSecurityCodeVersion1 | Variants::AmexCardSecurityCodeVersion2 | Variants::CardVerificationValue1 | Variants::CardVerificationValue2 | Variants::CardHolderVerificationValue | Variants::DynamicCardVerificationCode | Variants::DynamicCardVerificationValue | Variants::DiscoverDynamicCardVerificationCode | Unknown

    define_variant_factories(
      {amex_card_security_code_version1, AmexCardSecurityCodeVersion1, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion1},
      {amex_card_security_code_version2, AmexCardSecurityCodeVersion2, AWS::PaymentCryptographyData::AmexCardSecurityCodeVersion2},
      {card_verification_value1, CardVerificationValue1, AWS::PaymentCryptographyData::CardVerificationValue1},
      {card_verification_value2, CardVerificationValue2, AWS::PaymentCryptographyData::CardVerificationValue2},
      {card_holder_verification_value, CardHolderVerificationValue, AWS::PaymentCryptographyData::CardHolderVerificationValue},
      {dynamic_card_verification_code, DynamicCardVerificationCode, AWS::PaymentCryptographyData::DynamicCardVerificationCode},
      {dynamic_card_verification_value, DynamicCardVerificationValue, AWS::PaymentCryptographyData::DynamicCardVerificationValue},
      {discover_dynamic_card_verification_code, DiscoverDynamicCardVerificationCode, AWS::PaymentCryptographyData::DiscoverDynamicCardVerificationCode},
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
                 when "AmexCardSecurityCodeVersion1"        then Variants::AmexCardSecurityCodeVersion1.new(pull)
                 when "AmexCardSecurityCodeVersion2"        then Variants::AmexCardSecurityCodeVersion2.new(pull)
                 when "CardVerificationValue1"              then Variants::CardVerificationValue1.new(pull)
                 when "CardVerificationValue2"              then Variants::CardVerificationValue2.new(pull)
                 when "CardHolderVerificationValue"         then Variants::CardHolderVerificationValue.new(pull)
                 when "DynamicCardVerificationCode"         then Variants::DynamicCardVerificationCode.new(pull)
                 when "DynamicCardVerificationValue"        then Variants::DynamicCardVerificationValue.new(pull)
                 when "DiscoverDynamicCardVerificationCode" then Variants::DiscoverDynamicCardVerificationCode.new(pull)
                 else                                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CardVerificationAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CardVerificationAttributes",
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
              in Variants::AmexCardSecurityCodeVersion1        then "AmexCardSecurityCodeVersion1"
              in Variants::AmexCardSecurityCodeVersion2        then "AmexCardSecurityCodeVersion2"
              in Variants::CardVerificationValue1              then "CardVerificationValue1"
              in Variants::CardVerificationValue2              then "CardVerificationValue2"
              in Variants::CardHolderVerificationValue         then "CardHolderVerificationValue"
              in Variants::DynamicCardVerificationCode         then "DynamicCardVerificationCode"
              in Variants::DynamicCardVerificationValue        then "DynamicCardVerificationValue"
              in Variants::DiscoverDynamicCardVerificationCode then "DiscoverDynamicCardVerificationCode"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::CardVerificationAttributes::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::CardVerificationAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::CardVerificationAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::CardVerificationAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::CardVerificationAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  # Card data parameters that are required to verify CVV (Card Verification
  # Value) for the payment card.
  class CardVerificationValue1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expiry date of a payment card.
    member card_expiry_date : ::String, "CardExpiryDate", required: true

    # **Required.**
    # The service code of the payment card. This is different from Card
    # Security Code (CSC).
    member service_code : ::String, "ServiceCode", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " card_expiry_date="
      io << "[REDACTED]"
      io << ", service_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Card data parameters that are required to verify Card Verification Value
  # (CVV2) for the payment card.
  class CardVerificationValue2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expiry date of a payment card.
    member card_expiry_date : ::String, "CardExpiryDate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " card_expiry_date="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required for Authorization Response Cryptogram (ARPC)
  # generation after Authorization Request Cryptogram (ARQC) verification is
  # successful.
  module CryptogramAuthResponse
    module Readers
      define_variant_readers(
        {as_arpc_method1, Variants::ArpcMethod1, AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod1},
        {as_arpc_method2, Variants::ArpcMethod2, AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod2},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameters that are required for ARPC response generation using
      # method1 after ARQC verification is successful.
      class ArpcMethod1
        getter value : AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod1

        def initialize(@value : AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod1)
        end

        include Readers
        override_variant_reader(as_arpc_method1, AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod1)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod1.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required for ARPC response generation using
      # method2 after ARQC verification is successful.
      class ArpcMethod2
        getter value : AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod2

        def initialize(@value : AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod2)
        end

        include Readers
        override_variant_reader(as_arpc_method2, AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod2)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod2.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ArpcMethod1 | Variants::ArpcMethod2 | Unknown

    define_variant_factories(
      {arpc_method1, ArpcMethod1, AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod1},
      {arpc_method2, ArpcMethod2, AWS::PaymentCryptographyData::CryptogramVerificationArpcMethod2},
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
                 when "ArpcMethod1" then Variants::ArpcMethod1.new(pull)
                 when "ArpcMethod2" then Variants::ArpcMethod2.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CryptogramAuthResponse",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CryptogramAuthResponse",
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
              in Variants::ArpcMethod1 then "ArpcMethod1"
              in Variants::ArpcMethod2 then "ArpcMethod2"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::CryptogramAuthResponse::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::CryptogramAuthResponse.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::CryptogramAuthResponse.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::CryptogramAuthResponse.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::CryptogramAuthResponse.to_json(__v, json) } }
        end
      end
    end
  end

  # Parameters that are required for ARPC response generation using method1
  # after ARQC verification is successful.
  class CryptogramVerificationArpcMethod1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The auth code used to calculate APRC after ARQC verification is
    # successful. This is the same auth code used for ARQC generation
    # outside of Amazon Web Services Payment Cryptography.
    member auth_response_code : ::String, "AuthResponseCode", required: true

    define_shape_methods
  end

  # Parameters that are required for ARPC response generation using method2
  # after ARQC verification is successful.
  class CryptogramVerificationArpcMethod2
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data indicating whether the issuer approves or declines an online
    # transaction using an EMV chip card.
    member card_status_update : ::String, "CardStatusUpdate", required: true

    # The proprietary authentication data used by issuer for communication
    # during online transaction using an EMV chip card.
    member proprietary_authentication_data : ::String, "ProprietaryAuthenticationData"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " card_status_update="
      @card_status_update.inspect(io)
      io << ", proprietary_authentication_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The parameter values of the current PIN to be changed on the EMV chip
  # card.
  class CurrentPinAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyArn` of the current PIN PEK.
    member current_pin_pek_identifier : ::String, "CurrentPinPekIdentifier", required: true

    # **Required.**
    # The encrypted pinblock of the current pin stored on the chip card.
    member current_encrypted_pin_block : ::String, "CurrentEncryptedPinBlock", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " current_pin_pek_identifier="
      @current_pin_pek_identifier.inspect(io)
      io << ", current_encrypted_pin_block="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DecryptDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the encryption key that Amazon Web Services Payment
    # Cryptography uses for ciphertext decryption.
    #
    # When a WrappedKeyBlock is provided, this value will be the identifier
    # to the key wrapping key. Otherwise, it is the key identifier used to
    # perform the operation.
    member key_identifier : ::String, "KeyIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "KeyIdentifier"}

    # **Required.**
    # The ciphertext to decrypt.
    member cipher_text : ::String, "CipherText", required: true

    # **Required.**
    # The encryption key type and attributes for ciphertext decryption.
    member decryption_attributes : AWS::PaymentCryptographyData::EncryptionDecryptionAttributes::Type, "DecryptionAttributes", converter: AWS::PaymentCryptographyData::EncryptionDecryptionAttributes, required: true

    # The WrappedKeyBlock containing the encryption key for ciphertext
    # decryption.
    member wrapped_key : AWS::PaymentCryptographyData::WrappedKey, "WrappedKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_identifier="
      @key_identifier.inspect(io)
      io << ", cipher_text="
      io << "[REDACTED]"
      io << ", decryption_attributes="
      io << "[REDACTED]"
      io << ", wrapped_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DecryptDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the encryption key that Amazon Web Services Payment
    # Cryptography uses for ciphertext decryption.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # **Required.**
    # The decrypted plaintext data in hexBinary format.
    member plain_text : ::String, "PlainText", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_arn="
      @key_arn.inspect(io)
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", plain_text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters to derive the payment card specific confidentiality and
  # integrity keys.
  module DerivationMethodAttributes
    module Readers
      define_variant_readers(
        {as_emv_common, Variants::EmvCommon, AWS::PaymentCryptographyData::EmvCommonAttributes},
        {as_amex, Variants::Amex, AWS::PaymentCryptographyData::AmexAttributes},
        {as_visa, Variants::Visa, AWS::PaymentCryptographyData::VisaAttributes},
        {as_emv2000, Variants::Emv2000, AWS::PaymentCryptographyData::Emv2000Attributes},
        {as_mastercard, Variants::Mastercard, AWS::PaymentCryptographyData::MasterCardAttributes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameters to derive the confidentiality and integrity keys for a
      # payment card using Emv common derivation method.
      class EmvCommon
        getter value : AWS::PaymentCryptographyData::EmvCommonAttributes

        def initialize(@value : AWS::PaymentCryptographyData::EmvCommonAttributes)
        end

        include Readers
        override_variant_reader(as_emv_common, AWS::PaymentCryptographyData::EmvCommonAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::EmvCommonAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters to derive the confidentiality and integrity keys for a
      # payment card using Amex derivation method.
      class Amex
        getter value : AWS::PaymentCryptographyData::AmexAttributes

        def initialize(@value : AWS::PaymentCryptographyData::AmexAttributes)
        end

        include Readers
        override_variant_reader(as_amex, AWS::PaymentCryptographyData::AmexAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::AmexAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters to derive the confidentiality and integrity keys for a a
      # payment card using Visa derivation method.
      class Visa
        getter value : AWS::PaymentCryptographyData::VisaAttributes

        def initialize(@value : AWS::PaymentCryptographyData::VisaAttributes)
        end

        include Readers
        override_variant_reader(as_visa, AWS::PaymentCryptographyData::VisaAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::VisaAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters to derive the confidentiality and integrity keys for a
      # payment card using Emv2000 derivation method.
      class Emv2000
        getter value : AWS::PaymentCryptographyData::Emv2000Attributes

        def initialize(@value : AWS::PaymentCryptographyData::Emv2000Attributes)
        end

        include Readers
        override_variant_reader(as_emv2000, AWS::PaymentCryptographyData::Emv2000Attributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::Emv2000Attributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters to derive the confidentiality and integrity keys for a
      # payment card using Mastercard derivation method.
      class Mastercard
        getter value : AWS::PaymentCryptographyData::MasterCardAttributes

        def initialize(@value : AWS::PaymentCryptographyData::MasterCardAttributes)
        end

        include Readers
        override_variant_reader(as_mastercard, AWS::PaymentCryptographyData::MasterCardAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::MasterCardAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EmvCommon | Variants::Amex | Variants::Visa | Variants::Emv2000 | Variants::Mastercard | Unknown

    define_variant_factories(
      {emv_common, EmvCommon, AWS::PaymentCryptographyData::EmvCommonAttributes},
      {amex, Amex, AWS::PaymentCryptographyData::AmexAttributes},
      {visa, Visa, AWS::PaymentCryptographyData::VisaAttributes},
      {emv2000, Emv2000, AWS::PaymentCryptographyData::Emv2000Attributes},
      {mastercard, Mastercard, AWS::PaymentCryptographyData::MasterCardAttributes},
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
                 when "EmvCommon"  then Variants::EmvCommon.new(pull)
                 when "Amex"       then Variants::Amex.new(pull)
                 when "Visa"       then Variants::Visa.new(pull)
                 when "Emv2000"    then Variants::Emv2000.new(pull)
                 when "Mastercard" then Variants::Mastercard.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DerivationMethodAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DerivationMethodAttributes",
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
              in Variants::EmvCommon  then "EmvCommon"
              in Variants::Amex       then "Amex"
              in Variants::Visa       then "Visa"
              in Variants::Emv2000    then "Emv2000"
              in Variants::Mastercard then "Mastercard"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::DerivationMethodAttributes::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::DerivationMethodAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::DerivationMethodAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::DerivationMethodAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::DerivationMethodAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  # The shared information used when deriving a key using ECDH.
  module DiffieHellmanDerivationData
    module Readers
      define_variant_readers(
        {as_shared_information, Variants::SharedInformation, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A string containing information that binds the ECDH derived key to the
      # two parties involved or to the context of the key.
      #
      # It may include details like identities of the two parties deriving the
      # key, context of the operation, session IDs, and optionally a nonce. It
      # must not contain zero bytes. It is not recommended to reuse shared
      # information for multiple ECDH key derivations, as it could result in
      # derived key material being the same across different derivations.
      class SharedInformation
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_shared_information, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SharedInformation | Unknown

    define_variant_factories(
      {shared_information, SharedInformation, ::String},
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
                 when "SharedInformation" then Variants::SharedInformation.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DiffieHellmanDerivationData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DiffieHellmanDerivationData",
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
              in Variants::SharedInformation then "SharedInformation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::DiffieHellmanDerivationData::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::DiffieHellmanDerivationData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::DiffieHellmanDerivationData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::DiffieHellmanDerivationData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::DiffieHellmanDerivationData.to_json(__v, json) } }
        end
      end
    end
  end

  # Parameters that are required to generate or verify dCVC (Dynamic Card
  # Verification Code).
  class DiscoverDynamicCardVerificationCode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expiry date of a payment card.
    member card_expiry_date : ::String, "CardExpiryDate", required: true

    # **Required.**
    # A random number that is generated by the issuer.
    member unpredictable_number : ::String, "UnpredictableNumber", required: true

    # **Required.**
    # The transaction counter value that comes from the terminal.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " card_expiry_date="
      io << "[REDACTED]"
      io << ", unpredictable_number="
      @unpredictable_number.inspect(io)
      io << ", application_transaction_counter="
      @application_transaction_counter.inspect(io)
      io << ">"
    end
  end

  # Parameters that are used for Derived Unique Key Per Transaction (DUKPT)
  # derivation algorithm.
  class DukptAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier known as Key Serial Number (KSN) that comes from
    # an encrypting device using DUKPT encryption method. The KSN is derived
    # from the encrypting device unique identifier and an internal
    # transaction counter.
    member key_serial_number : ::String, "KeySerialNumber", required: true

    # **Required.**
    # The key type derived using DUKPT from a Base Derivation Key (BDK) and
    # Key Serial Number (KSN). This must be less than or equal to the
    # strength of the BDK. For example, you can't use `AES_128` as a
    # derivation type for a BDK of `AES_128` or `TDES_2KEY`.
    member dukpt_derivation_type : (AWS::PaymentCryptographyData::DukptDerivationType | ::String), "DukptDerivationType", converter: AWS::PaymentCryptographyData::Converters::DukptDerivationType, required: true

    define_shape_methods
  end

  # Parameters required for encryption or decryption of data using DUKPT.
  class DukptDerivationAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier known as Key Serial Number (KSN) that comes from
    # an encrypting device using DUKPT encryption method. The KSN is derived
    # from the encrypting device unique identifier and an internal
    # transaction counter.
    member key_serial_number : ::String, "KeySerialNumber", required: true

    # The key type derived using DUKPT from a Base Derivation Key (BDK) and
    # Key Serial Number (KSN). This must be less than or equal to the
    # strength of the BDK. For example, you can't use `AES_128` as a
    # derivation type for a BDK of `AES_128` or `TDES_2KEY`
    member dukpt_key_derivation_type : (AWS::PaymentCryptographyData::DukptDerivationType | ::String), "DukptKeyDerivationType", converter: AWS::PaymentCryptographyData::Converters::DukptDerivationType

    # The type of use of DUKPT, which can be for incoming data decryption,
    # outgoing data encryption, or both.
    member dukpt_key_variant : (AWS::PaymentCryptographyData::DukptKeyVariant | ::String), "DukptKeyVariant", converter: AWS::PaymentCryptographyData::Converters::DukptKeyVariant

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::DukptDerivationType, DukptDerivationType,
    {Tdes2Key, "TDES_2KEY", ""},
    {Tdes3Key, "TDES_3KEY", ""},
    {Aes128, "AES_128", ""},
    {Aes192, "AES_192", ""},
    {Aes256, "AES_256", ""},
  )

  # Parameters that are required to encrypt plaintext data using DUKPT.
  class DukptEncryptionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier known as Key Serial Number (KSN) that comes from
    # an encrypting device using DUKPT encryption method. The KSN is derived
    # from the encrypting device unique identifier and an internal
    # transaction counter.
    member key_serial_number : ::String, "KeySerialNumber", required: true

    # The block cipher method to use for encryption.
    #
    # The default is CBC.
    member mode : (AWS::PaymentCryptographyData::DukptEncryptionMode | ::String), "Mode", converter: AWS::PaymentCryptographyData::Converters::DukptEncryptionMode

    # The key type encrypted using DUKPT from a Base Derivation Key (BDK)
    # and Key Serial Number (KSN). This must be less than or equal to the
    # strength of the BDK. For example, you can't use `AES_128` as a
    # derivation type for a BDK of `AES_128` or `TDES_2KEY`
    member dukpt_key_derivation_type : (AWS::PaymentCryptographyData::DukptDerivationType | ::String), "DukptKeyDerivationType", converter: AWS::PaymentCryptographyData::Converters::DukptDerivationType

    # The type of use of DUKPT, which can be incoming data decryption,
    # outgoing data encryption, or both.
    member dukpt_key_variant : (AWS::PaymentCryptographyData::DukptKeyVariant | ::String), "DukptKeyVariant", converter: AWS::PaymentCryptographyData::Converters::DukptKeyVariant

    # An input used to provide the intial state. If no value is provided,
    # Amazon Web Services Payment Cryptography defaults it to zero.
    member initialization_vector : ::String, "InitializationVector"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_serial_number="
      @key_serial_number.inspect(io)
      io << ", mode="
      @mode.inspect(io)
      io << ", dukpt_key_derivation_type="
      @dukpt_key_derivation_type.inspect(io)
      io << ", dukpt_key_variant="
      @dukpt_key_variant.inspect(io)
      io << ", initialization_vector="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::DukptEncryptionMode, DukptEncryptionMode,
    {Ecb, "ECB", ""},
    {Cbc, "CBC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::DukptKeyVariant, DukptKeyVariant,
    {Bidirectional, "BIDIRECTIONAL", ""},
    {Request, "REQUEST", ""},
    {Response, "RESPONSE", ""},
  )

  # Parameters that are required to generate or verify Dynamic Card
  # Verification Value (dCVV).
  class DynamicCardVerificationCode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A random number generated by the issuer.
    member unpredictable_number : ::String, "UnpredictableNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN).
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The transaction counter value that comes from the terminal.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    # **Required.**
    # The data on the two tracks of magnetic cards used for financial
    # transactions. This includes the cardholder name, PAN, expiration date,
    # bank ID (BIN) and several other numbers the issuing bank uses to
    # validate the data received.
    member track_data : ::String, "TrackData", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " unpredictable_number="
      @unpredictable_number.inspect(io)
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", application_transaction_counter="
      @application_transaction_counter.inspect(io)
      io << ", track_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required to generate or verify Dynamic Card
  # Verification Value (dCVV).
  class DynamicCardVerificationValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN).
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The expiry date of a payment card.
    member card_expiry_date : ::String, "CardExpiryDate", required: true

    # **Required.**
    # The service code of the payment card. This is different from Card
    # Security Code (CSC).
    member service_code : ::String, "ServiceCode", required: true

    # **Required.**
    # The transaction counter value that comes from the terminal.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", card_expiry_date="
      io << "[REDACTED]"
      io << ", service_code="
      io << "[REDACTED]"
      io << ", application_transaction_counter="
      @application_transaction_counter.inspect(io)
      io << ">"
    end
  end

  # Parameters required to establish ECDH based key exchange.
  class EcdhDerivationAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyArn` of the certificate that signed the client's
    # `PublicKeyCertificate`.
    member certificate_authority_public_key_identifier : ::String, "CertificateAuthorityPublicKeyIdentifier", required: true

    # **Required.**
    # The client's public key certificate in PEM format (base64 encoded) to
    # use for ECDH key derivation.
    member public_key_certificate : ::String, "PublicKeyCertificate", required: true

    # **Required.**
    # The key algorithm of the derived ECDH key.
    member key_algorithm : (AWS::PaymentCryptographyData::SymmetricKeyAlgorithm | ::String), "KeyAlgorithm", converter: AWS::PaymentCryptographyData::Converters::SymmetricKeyAlgorithm, required: true

    # **Required.**
    # The key derivation function to use for deriving a key using ECDH.
    member key_derivation_function : (AWS::PaymentCryptographyData::KeyDerivationFunction | ::String), "KeyDerivationFunction", converter: AWS::PaymentCryptographyData::Converters::KeyDerivationFunction, required: true

    # **Required.**
    # The hash type to use for deriving a key using ECDH.
    member key_derivation_hash_algorithm : (AWS::PaymentCryptographyData::KeyDerivationHashAlgorithm | ::String), "KeyDerivationHashAlgorithm", converter: AWS::PaymentCryptographyData::Converters::KeyDerivationHashAlgorithm, required: true

    # **Required.**
    # A byte string containing information that binds the ECDH derived key
    # to the two parties involved or to the context of the key.
    #
    # It may include details like identities of the two parties deriving the
    # key, context of the operation, session IDs, and optionally a nonce. It
    # must not contain zero bytes, and re-using shared information for
    # multiple ECDH key derivations is not recommended.
    member shared_information : ::String, "SharedInformation", required: true

    define_shape_methods
  end

  # Parameters to derive the confidentiality and integrity keys for a
  # payment card using EMV2000 deruv.
  class Emv2000Attributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The method to use when deriving the master key for the payment card.
    member major_key_derivation_mode : (AWS::PaymentCryptographyData::MajorKeyDerivationMode | ::String), "MajorKeyDerivationMode", converter: AWS::PaymentCryptographyData::Converters::MajorKeyDerivationMode, required: true

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN). Typically 00 is used, if no value
    # is provided by the terminal.
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The transaction counter of the current transaction that is provided by
    # the terminal during transaction processing.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " major_key_derivation_mode="
      @major_key_derivation_mode.inspect(io)
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", application_transaction_counter="
      @application_transaction_counter.inspect(io)
      io << ">"
    end
  end

  # Parameters to derive the confidentiality and integrity keys for an Emv
  # common payment card.
  class EmvCommonAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The method to use when deriving the master key for the payment card.
    member major_key_derivation_mode : (AWS::PaymentCryptographyData::MajorKeyDerivationMode | ::String), "MajorKeyDerivationMode", converter: AWS::PaymentCryptographyData::Converters::MajorKeyDerivationMode, required: true

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN). Typically 00 is used, if no value
    # is provided by the terminal.
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The application cryptogram for the current transaction that is
    # provided by the terminal during transaction processing.
    member application_cryptogram : ::String, "ApplicationCryptogram", required: true

    # **Required.**
    # The block cipher method to use for encryption.
    member mode : (AWS::PaymentCryptographyData::EmvEncryptionMode | ::String), "Mode", converter: AWS::PaymentCryptographyData::Converters::EmvEncryptionMode, required: true

    # **Required.**
    # The padding to be added to the PIN block prior to encryption.
    #
    # Padding type should be `ISO_IEC_7816_4`, if `PinBlockLengthPosition`
    # is set to `FRONT_OF_PIN_BLOCK`. No padding is required, if
    # `PinBlockLengthPosition` is set to `NONE`.
    member pin_block_padding_type : (AWS::PaymentCryptographyData::PinBlockPaddingType | ::String), "PinBlockPaddingType", converter: AWS::PaymentCryptographyData::Converters::PinBlockPaddingType, required: true

    # **Required.**
    # Specifies if PIN block length should be added to front of the pin
    # block.
    #
    # If value is set to `FRONT_OF_PIN_BLOCK`, then PIN block padding type
    # should be `ISO_IEC_7816_4`.
    member pin_block_length_position : (AWS::PaymentCryptographyData::PinBlockLengthPosition | ::String), "PinBlockLengthPosition", converter: AWS::PaymentCryptographyData::Converters::PinBlockLengthPosition, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " major_key_derivation_mode="
      @major_key_derivation_mode.inspect(io)
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", application_cryptogram="
      io << "[REDACTED]"
      io << ", mode="
      @mode.inspect(io)
      io << ", pin_block_padding_type="
      @pin_block_padding_type.inspect(io)
      io << ", pin_block_length_position="
      @pin_block_length_position.inspect(io)
      io << ">"
    end
  end

  # Parameters for plaintext encryption using EMV keys.
  class EmvEncryptionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The EMV derivation mode to use for ICC master key derivation as per
    # EMV version 4.3 book 2.
    member major_key_derivation_mode : (AWS::PaymentCryptographyData::EmvMajorKeyDerivationMode | ::String), "MajorKeyDerivationMode", converter: AWS::PaymentCryptographyData::Converters::EmvMajorKeyDerivationMode, required: true

    # **Required.**
    # The Primary Account Number (PAN), a unique identifier for a payment
    # credit or debit card and associates the card to a specific account
    # holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN). Typically 00 is used, if no value
    # is provided by the terminal.
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The derivation value used to derive the ICC session key. It is
    # typically the application transaction counter value padded with zeros
    # or previous ARQC value padded with zeros as per EMV version 4.3 book
    # 2.
    member session_derivation_data : ::String, "SessionDerivationData", required: true

    # The block cipher method to use for encryption.
    member mode : (AWS::PaymentCryptographyData::EmvEncryptionMode | ::String), "Mode", converter: AWS::PaymentCryptographyData::Converters::EmvEncryptionMode

    # An input used to provide the intial state. If no value is provided,
    # Amazon Web Services Payment Cryptography defaults it to zero.
    member initialization_vector : ::String, "InitializationVector"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " major_key_derivation_mode="
      @major_key_derivation_mode.inspect(io)
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", session_derivation_data="
      io << "[REDACTED]"
      io << ", mode="
      @mode.inspect(io)
      io << ", initialization_vector="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::EmvEncryptionMode, EmvEncryptionMode,
    {Ecb, "ECB", ""},
    {Cbc, "CBC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::EmvMajorKeyDerivationMode, EmvMajorKeyDerivationMode,
    {EmvOptionA, "EMV_OPTION_A", ""},
    {EmvOptionB, "EMV_OPTION_B", ""},
  )

  class EncryptDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the encryption key that Amazon Web Services Payment
    # Cryptography uses for plaintext encryption.
    #
    # When a WrappedKeyBlock is provided, this value will be the identifier
    # to the key wrapping key. Otherwise, it is the key identifier used to
    # perform the operation.
    member key_identifier : ::String, "KeyIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "KeyIdentifier"}

    # **Required.**
    # The plaintext to be encrypted.
    #
    # **Note:**
    #
    # For encryption using asymmetric keys, plaintext data length is
    # constrained by encryption key strength that you define in
    # `KeyAlgorithm` and padding type that you define in
    # `AsymmetricEncryptionAttributes`. For more information, see [Encrypt
    # data](https://docs.aws.amazon.com/payment-cryptography/latest/userguide/encrypt-data.html)
    # in the *Amazon Web Services Payment Cryptography User Guide*.
    member plain_text : ::String, "PlainText", required: true

    # **Required.**
    # The encryption key type and attributes for plaintext encryption.
    member encryption_attributes : AWS::PaymentCryptographyData::EncryptionDecryptionAttributes::Type, "EncryptionAttributes", converter: AWS::PaymentCryptographyData::EncryptionDecryptionAttributes, required: true

    # The WrappedKeyBlock containing the encryption key for plaintext
    # encryption.
    member wrapped_key : AWS::PaymentCryptographyData::WrappedKey, "WrappedKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_identifier="
      @key_identifier.inspect(io)
      io << ", plain_text="
      io << "[REDACTED]"
      io << ", encryption_attributes="
      io << "[REDACTED]"
      io << ", wrapped_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class EncryptDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the encryption key that Amazon Web Services Payment
    # Cryptography uses for plaintext encryption.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The encrypted ciphertext.
    member cipher_text : ::String, "CipherText", required: true

    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member key_check_value : ::String, "KeyCheckValue"

    # This is the random value used to derive the data session key. Amazon
    # Web Services Payment Cryptography returns it only when
    # `EncryptionAttributes` is `ZkaEncrypt`. If you provided a
    # `RandomValue` in the request, this is the same value.
    member random_value : ::String, "RandomValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_arn="
      @key_arn.inspect(io)
      io << ", cipher_text="
      io << "[REDACTED]"
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", random_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required to perform encryption and decryption
  # operations.
  module EncryptionDecryptionAttributes
    module Readers
      define_variant_readers(
        {as_symmetric, Variants::Symmetric, AWS::PaymentCryptographyData::SymmetricEncryptionAttributes},
        {as_asymmetric, Variants::Asymmetric, AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes},
        {as_dukpt, Variants::Dukpt, AWS::PaymentCryptographyData::DukptEncryptionAttributes},
        {as_emv, Variants::Emv, AWS::PaymentCryptographyData::EmvEncryptionAttributes},
        {as_zka_encrypt, Variants::ZkaEncrypt, AWS::PaymentCryptographyData::ZkaEncryptAttributes},
        {as_zka_decrypt, Variants::ZkaDecrypt, AWS::PaymentCryptographyData::ZkaDecryptAttributes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameters that are required to perform encryption and decryption
      # using symmetric keys.
      class Symmetric
        getter value : AWS::PaymentCryptographyData::SymmetricEncryptionAttributes

        def initialize(@value : AWS::PaymentCryptographyData::SymmetricEncryptionAttributes)
        end

        include Readers
        override_variant_reader(as_symmetric, AWS::PaymentCryptographyData::SymmetricEncryptionAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::SymmetricEncryptionAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Asymmetric
        getter value : AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes

        def initialize(@value : AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes)
        end

        include Readers
        override_variant_reader(as_asymmetric, AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      class Dukpt
        getter value : AWS::PaymentCryptographyData::DukptEncryptionAttributes

        def initialize(@value : AWS::PaymentCryptographyData::DukptEncryptionAttributes)
        end

        include Readers
        override_variant_reader(as_dukpt, AWS::PaymentCryptographyData::DukptEncryptionAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::DukptEncryptionAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters for plaintext encryption using EMV keys.
      class Emv
        getter value : AWS::PaymentCryptographyData::EmvEncryptionAttributes

        def initialize(@value : AWS::PaymentCryptographyData::EmvEncryptionAttributes)
        end

        include Readers
        override_variant_reader(as_emv, AWS::PaymentCryptographyData::EmvEncryptionAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::EmvEncryptionAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters for plaintext encryption using DK (ZKA) keys. You can use
      # these parameters only with `EncryptData`.
      class ZkaEncrypt
        getter value : AWS::PaymentCryptographyData::ZkaEncryptAttributes

        def initialize(@value : AWS::PaymentCryptographyData::ZkaEncryptAttributes)
        end

        include Readers
        override_variant_reader(as_zka_encrypt, AWS::PaymentCryptographyData::ZkaEncryptAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::ZkaEncryptAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters for ciphertext decryption using DK (ZKA) keys. You can use
      # these parameters only with `DecryptData`.
      class ZkaDecrypt
        getter value : AWS::PaymentCryptographyData::ZkaDecryptAttributes

        def initialize(@value : AWS::PaymentCryptographyData::ZkaDecryptAttributes)
        end

        include Readers
        override_variant_reader(as_zka_decrypt, AWS::PaymentCryptographyData::ZkaDecryptAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::ZkaDecryptAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Symmetric | Variants::Asymmetric | Variants::Dukpt | Variants::Emv | Variants::ZkaEncrypt | Variants::ZkaDecrypt | Unknown

    define_variant_factories(
      {symmetric, Symmetric, AWS::PaymentCryptographyData::SymmetricEncryptionAttributes},
      {asymmetric, Asymmetric, AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes},
      {dukpt, Dukpt, AWS::PaymentCryptographyData::DukptEncryptionAttributes},
      {emv, Emv, AWS::PaymentCryptographyData::EmvEncryptionAttributes},
      {zka_encrypt, ZkaEncrypt, AWS::PaymentCryptographyData::ZkaEncryptAttributes},
      {zka_decrypt, ZkaDecrypt, AWS::PaymentCryptographyData::ZkaDecryptAttributes},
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
                 when "Symmetric"  then Variants::Symmetric.new(pull)
                 when "Asymmetric" then Variants::Asymmetric.new(pull)
                 when "Dukpt"      then Variants::Dukpt.new(pull)
                 when "Emv"        then Variants::Emv.new(pull)
                 when "ZkaEncrypt" then Variants::ZkaEncrypt.new(pull)
                 when "ZkaDecrypt" then Variants::ZkaDecrypt.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EncryptionDecryptionAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EncryptionDecryptionAttributes",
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
              in Variants::Symmetric  then "Symmetric"
              in Variants::Asymmetric then "Asymmetric"
              in Variants::Dukpt      then "Dukpt"
              in Variants::Emv        then "Emv"
              in Variants::ZkaEncrypt then "ZkaEncrypt"
              in Variants::ZkaDecrypt then "ZkaDecrypt"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::EncryptionDecryptionAttributes::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::EncryptionDecryptionAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::EncryptionDecryptionAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::EncryptionDecryptionAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::EncryptionDecryptionAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::EncryptionMode, EncryptionMode,
    {Ecb, "ECB", ""},
    {Cbc, "CBC", ""},
    {Cfb, "CFB", ""},
    {Cfb1, "CFB1", ""},
    {Cfb8, "CFB8", ""},
    {Cfb64, "CFB64", ""},
    {Cfb128, "CFB128", ""},
    {Ofb, "OFB", ""},
  )

  class GenerateAs2805KekValidationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of sending KEK that Amazon Web Services Payment
    # Cryptography uses for node-to-node initialization
    member key_identifier : ::String, "KeyIdentifier", required: true

    # **Required.**
    # Defines whether to generate a KEK validation request or KEK validation
    # response for node-to-node initialization.
    member kek_validation_type : AWS::PaymentCryptographyData::As2805KekValidationType::Type, "KekValidationType", converter: AWS::PaymentCryptographyData::As2805KekValidationType, required: true

    # **Required.**
    # The key variant to use for generating a random key for KEK validation
    # during node-to-node initialization.
    member random_key_send_variant_mask : (AWS::PaymentCryptographyData::RandomKeySendVariantMask | ::String), "RandomKeySendVariantMask", converter: AWS::PaymentCryptographyData::Converters::RandomKeySendVariantMask, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_identifier="
      @key_identifier.inspect(io)
      io << ", kek_validation_type="
      io << "[REDACTED]"
      io << ", random_key_send_variant_mask="
      @random_key_send_variant_mask.inspect(io)
      io << ">"
    end
  end

  class GenerateAs2805KekValidationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of sending KEK that Amazon Web Services Payment
    # Cryptography validates for node-to-node initialization
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the sending KEK that Amazon Web Services
    # Payment Cryptography validates for node-to-node initialization.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # **Required.**
    # The random key generated for sending KEK validation.
    member random_key_send : ::String, "RandomKeySend", required: true

    # **Required.**
    # The random key generated for receiving KEK validation. The initiating
    # node sends this key to its partner node for validation.
    member random_key_receive : ::String, "RandomKeyReceive", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_arn="
      @key_arn.inspect(io)
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", random_key_send="
      io << "[REDACTED]"
      io << ", random_key_receive="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GenerateAuthRequestCryptogramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the IMK-AC (TR31_E0_EMV_MKEY_APP_CRYPTOGRAMS) that
    # Amazon Web Services Payment Cryptography uses to generate the ARQC.
    member key_identifier : ::String, "KeyIdentifier", required: true

    # **Required.**
    # The transaction data that Amazon Web Services Payment Cryptography
    # uses for ARQC generation. The same transaction data is used for ARQC
    # verification by the issuer using VerifyAuthRequestCryptogram.
    member transaction_data : ::String, "TransactionData", required: true

    # **Required.**
    # The method to use when deriving the major encryption key for ARQC
    # generation within Amazon Web Services Payment Cryptography.
    member major_key_derivation_mode : (AWS::PaymentCryptographyData::MajorKeyDerivationMode | ::String), "MajorKeyDerivationMode", converter: AWS::PaymentCryptographyData::Converters::MajorKeyDerivationMode, required: true

    # **Required.**
    # The attributes and values to use for deriving a session key for ARQC
    # generation within Amazon Web Services Payment Cryptography.
    member session_key_derivation_attributes : AWS::PaymentCryptographyData::SessionKeyDerivation::Type, "SessionKeyDerivationAttributes", converter: AWS::PaymentCryptographyData::SessionKeyDerivation, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_identifier="
      @key_identifier.inspect(io)
      io << ", transaction_data="
      io << "[REDACTED]"
      io << ", major_key_derivation_mode="
      @major_key_derivation_mode.inspect(io)
      io << ", session_key_derivation_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GenerateAuthRequestCryptogramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the IMK-AC that Amazon Web Services Payment
    # Cryptography uses for ARQC generation.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # **Required.**
    # The Authorization Request Cryptogram (ARQC) generated by Amazon Web
    # Services Payment Cryptography using the specified key and transaction
    # data.
    member auth_request_cryptogram : ::String, "AuthRequestCryptogram", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_arn="
      @key_arn.inspect(io)
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", auth_request_cryptogram="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GenerateCardValidationDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the CVK encryption key that Amazon Web Services
    # Payment Cryptography uses to generate card data.
    member key_identifier : ::String, "KeyIdentifier", required: true

    # **Required.**
    # The Primary Account Number (PAN), a unique identifier for a payment
    # credit or debit card that associates the card with a specific account
    # holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # The algorithm for generating CVV or CSC values for the card within
    # Amazon Web Services Payment Cryptography.
    member generation_attributes : AWS::PaymentCryptographyData::CardGenerationAttributes::Type, "GenerationAttributes", converter: AWS::PaymentCryptographyData::CardGenerationAttributes, required: true

    # The length of the CVV or CSC to be generated. The default value is 3.
    member validation_data_length : ::Int32, "ValidationDataLength"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_identifier="
      @key_identifier.inspect(io)
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", generation_attributes="
      io << "[REDACTED]"
      io << ", validation_data_length="
      @validation_data_length.inspect(io)
      io << ">"
    end
  end

  class GenerateCardValidationDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the CVK encryption key that Amazon Web Services
    # Payment Cryptography uses to generate CVV or CSC.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # **Required.**
    # The CVV or CSC value that Amazon Web Services Payment Cryptography
    # generates for the card.
    member validation_data : ::String, "ValidationData", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_arn="
      @key_arn.inspect(io)
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", validation_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GenerateMacEmvPinChangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the PEK protecting the incoming new encrypted PIN
    # block.
    member new_pin_pek_identifier : ::String, "NewPinPekIdentifier", required: true

    # **Required.**
    # The incoming new encrypted PIN block data for offline pin change on an
    # EMV card.
    member new_encrypted_pin_block : ::String, "NewEncryptedPinBlock", required: true

    # **Required.**
    # The PIN encoding format of the incoming new encrypted PIN block as
    # specified in ISO 9564.
    member pin_block_format : (AWS::PaymentCryptographyData::PinBlockFormatForEmvPinChange | ::String), "PinBlockFormat", converter: AWS::PaymentCryptographyData::Converters::PinBlockFormatForEmvPinChange, required: true

    # **Required.**
    # The `keyARN` of the issuer master key (IMK-SMI) used to authenticate
    # the issuer script response.
    member secure_messaging_integrity_key_identifier : ::String, "SecureMessagingIntegrityKeyIdentifier", required: true

    # **Required.**
    # The `keyARN` of the issuer master key (IMK-SMC) used to protect the
    # PIN block data in the issuer script response.
    member secure_messaging_confidentiality_key_identifier : ::String, "SecureMessagingConfidentialityKeyIdentifier", required: true

    # **Required.**
    # The message data is the APDU command from the card reader or terminal.
    # The target encrypted PIN block, after translation to ISO2 format, is
    # appended to this message data to generate an issuer script response.
    member message_data : ::String, "MessageData", required: true

    # **Required.**
    # The attributes and data values to derive payment card specific
    # confidentiality and integrity keys.
    member derivation_method_attributes : AWS::PaymentCryptographyData::DerivationMethodAttributes::Type, "DerivationMethodAttributes", converter: AWS::PaymentCryptographyData::DerivationMethodAttributes, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " new_pin_pek_identifier="
      @new_pin_pek_identifier.inspect(io)
      io << ", new_encrypted_pin_block="
      io << "[REDACTED]"
      io << ", pin_block_format="
      @pin_block_format.inspect(io)
      io << ", secure_messaging_integrity_key_identifier="
      @secure_messaging_integrity_key_identifier.inspect(io)
      io << ", secure_messaging_confidentiality_key_identifier="
      @secure_messaging_confidentiality_key_identifier.inspect(io)
      io << ", message_data="
      io << "[REDACTED]"
      io << ", derivation_method_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GenerateMacEmvPinChangeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns the `keyArn` of the PEK protecting the incoming new encrypted
    # PIN block.
    member new_pin_pek_arn : ::String, "NewPinPekArn", required: true

    # **Required.**
    # Returns the `keyArn` of the IMK-SMI used by the operation.
    member secure_messaging_integrity_key_arn : ::String, "SecureMessagingIntegrityKeyArn", required: true

    # **Required.**
    # Returns the `keyArn` of the IMK-SMC used by the operation.
    member secure_messaging_confidentiality_key_arn : ::String, "SecureMessagingConfidentialityKeyArn", required: true

    # **Required.**
    # Returns the mac of the issuer script containing message data and
    # appended target encrypted pin block in ISO2 format.
    member mac : ::String, "Mac", required: true

    # **Required.**
    # Returns the incoming new encrpted PIN block.
    member encrypted_pin_block : ::String, "EncryptedPinBlock", required: true

    # **Required.**
    # The key check value (KCV) of the PEK uprotecting the incoming new
    # encrypted PIN block.
    member new_pin_pek_key_check_value : ::String, "NewPinPekKeyCheckValue", required: true

    # **Required.**
    # The key check value (KCV) of the SMI issuer master key used by the
    # operation.
    member secure_messaging_integrity_key_check_value : ::String, "SecureMessagingIntegrityKeyCheckValue", required: true

    # **Required.**
    # The key check value (KCV) of the SMC issuer master key used by the
    # operation.
    member secure_messaging_confidentiality_key_check_value : ::String, "SecureMessagingConfidentialityKeyCheckValue", required: true

    # The attribute values used for Amex and Visa derivation methods.
    member visa_amex_derivation_outputs : AWS::PaymentCryptographyData::VisaAmexDerivationOutputs, "VisaAmexDerivationOutputs"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " new_pin_pek_arn="
      @new_pin_pek_arn.inspect(io)
      io << ", secure_messaging_integrity_key_arn="
      @secure_messaging_integrity_key_arn.inspect(io)
      io << ", secure_messaging_confidentiality_key_arn="
      @secure_messaging_confidentiality_key_arn.inspect(io)
      io << ", mac="
      io << "[REDACTED]"
      io << ", encrypted_pin_block="
      io << "[REDACTED]"
      io << ", new_pin_pek_key_check_value="
      @new_pin_pek_key_check_value.inspect(io)
      io << ", secure_messaging_integrity_key_check_value="
      @secure_messaging_integrity_key_check_value.inspect(io)
      io << ", secure_messaging_confidentiality_key_check_value="
      @secure_messaging_confidentiality_key_check_value.inspect(io)
      io << ", visa_amex_derivation_outputs="
      @visa_amex_derivation_outputs.inspect(io)
      io << ">"
    end
  end

  class GenerateMacRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the MAC generation encryption key.
    member key_identifier : ::String, "KeyIdentifier", required: true

    # **Required.**
    # The data for which a MAC is under generation. This value must be
    # hexBinary.
    member message_data : ::String, "MessageData", required: true

    # **Required.**
    # The attributes and data values to use for MAC generation within Amazon
    # Web Services Payment Cryptography.
    member generation_attributes : AWS::PaymentCryptographyData::MacAttributes::Type, "GenerationAttributes", converter: AWS::PaymentCryptographyData::MacAttributes, required: true

    # The length of a MAC under generation. The unit and valid values depend
    # on the MAC algorithm:
    #
    # - `ISO9797_ALGORITHM1`, `ISO9797_ALGORITHM3`, and `CMAC` with a TDES
    #   key: 8 or 16 hexadecimal characters.
    # - `CMAC` with an AES key: 8, 16, or 32 hexadecimal characters.
    # - `AS2805_4_1`: 8 hexadecimal characters.
    # - `DukptCmac`, `DukptIso9797Algorithm1`, and `DukptIso9797Algorithm3`:
    #   TDES working key: 8 or 16 hexadecimal characters.
    # - AES working key: 8, 16, or 32 hexadecimal characters.
    #
    # `EmvMac`: 4 or 8 bytes.
    #
    # `ZkaGenerate`: 8 or 16 hexadecimal characters.
    #
    # HMAC: this value is currently ignored. The MAC is always the full
    # output of the hash algorithm: 56, 64, 96, or 128 hexadecimal
    # characters for SHA-224, SHA-256, SHA-384, or SHA-512.
    member mac_length : ::Int32, "MacLength"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_identifier="
      @key_identifier.inspect(io)
      io << ", message_data="
      io << "[REDACTED]"
      io << ", generation_attributes="
      io << "[REDACTED]"
      io << ", mac_length="
      @mac_length.inspect(io)
      io << ">"
    end
  end

  class GenerateMacResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the encryption key that Amazon Web Services Payment
    # Cryptography uses for MAC generation.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # **Required.**
    # The MAC cryptogram generated within Amazon Web Services Payment
    # Cryptography.
    member mac : ::String, "Mac", required: true

    # This is the random value used to derive the MAC session key. Amazon
    # Web Services Payment Cryptography returns it only when
    # `GenerationAttributes` is `ZkaGenerate`. If you provided a
    # `RandomValue` in the request, this is the same value.
    member random_value : ::String, "RandomValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_arn="
      @key_arn.inspect(io)
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", mac="
      io << "[REDACTED]"
      io << ", random_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GeneratePinDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the PEK that Amazon Web Services Payment Cryptography
    # uses for pin data generation.
    member generation_key_identifier : ::String, "GenerationKeyIdentifier", required: true

    # **Required.**
    # The `keyARN` of the PEK that Amazon Web Services Payment Cryptography
    # uses to encrypt the PIN Block. For ECDH, it is the `keyARN` of the
    # asymmetric ECC key.
    member encryption_key_identifier : ::String, "EncryptionKeyIdentifier", required: true

    # **Required.**
    # The attributes and values to use for PIN, PVV, or PIN Offset
    # generation.
    member generation_attributes : AWS::PaymentCryptographyData::PinGenerationAttributes::Type, "GenerationAttributes", converter: AWS::PaymentCryptographyData::PinGenerationAttributes, required: true

    # The length of PIN under generation.
    member pin_data_length : ::Int32, "PinDataLength"

    # The Primary Account Number (PAN), a unique identifier for a payment
    # credit or debit card that associates the card with a specific account
    # holder.
    #
    # For the PAN field of `ISO_FORMAT_0` and `ISO_FORMAT_3` PIN blocks,
    # Amazon Web Services Payment Cryptography assumes that a PAN of exactly
    # 12 digits does not include a check digit, and uses all 12 digits.
    # `ISO_FORMAT_4` PIN blocks use the full PAN.
    member primary_account_number : ::String, "PrimaryAccountNumber"

    # **Required.**
    # The PIN encoding format for pin data generation as specified in ISO
    # 9564. Amazon Web Services Payment Cryptography supports
    # `ISO_Format_0`, `ISO_Format_3` and `ISO_Format_4`.
    #
    # The `ISO_Format_0` PIN block format is equivalent to the ANSI X9.8,
    # VISA-1, and ECI-1 PIN block formats. It is similar to a VISA-4 PIN
    # block format. It supports a PIN from 4 to 12 digits in length.
    #
    # The `ISO_Format_3` PIN block format is the same as `ISO_Format_0`
    # except that the fill digits are random values from 10 to 15.
    #
    # The `ISO_Format_4` PIN block format is the only one supporting AES
    # encryption.
    member pin_block_format : (AWS::PaymentCryptographyData::PinBlockFormatForPinData | ::String), "PinBlockFormat", converter: AWS::PaymentCryptographyData::Converters::PinBlockFormatForPinData, required: true

    member encryption_wrapped_key : AWS::PaymentCryptographyData::WrappedKey, "EncryptionWrappedKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " generation_key_identifier="
      @generation_key_identifier.inspect(io)
      io << ", encryption_key_identifier="
      @encryption_key_identifier.inspect(io)
      io << ", generation_attributes="
      io << "[REDACTED]"
      io << ", pin_data_length="
      @pin_data_length.inspect(io)
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", pin_block_format="
      @pin_block_format.inspect(io)
      io << ", encryption_wrapped_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GeneratePinDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the pin data generation key that Amazon Web Services
    # Payment Cryptography uses for PIN, PVV or PIN Offset generation.
    member generation_key_arn : ::String, "GenerationKeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member generation_key_check_value : ::String, "GenerationKeyCheckValue", required: true

    # **Required.**
    # The `keyARN` of the PEK that Amazon Web Services Payment Cryptography
    # uses for encrypted pin block generation. For ECDH, it is the `keyARN`
    # of the asymmetric ECC key.
    member encryption_key_arn : ::String, "EncryptionKeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member encryption_key_check_value : ::String, "EncryptionKeyCheckValue", required: true

    # **Required.**
    # The PIN block encrypted under PEK from Amazon Web Services Payment
    # Cryptography. The encrypted PIN block is a composite of PAN (Primary
    # Account Number) and PIN (Personal Identification Number), generated in
    # accordance with ISO 9564 standard.
    member encrypted_pin_block : ::String, "EncryptedPinBlock", required: true

    # **Required.**
    # The attributes and values Amazon Web Services Payment Cryptography
    # uses for pin data generation.
    member pin_data : AWS::PaymentCryptographyData::PinData::Type, "PinData", converter: AWS::PaymentCryptographyData::PinData, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " generation_key_arn="
      @generation_key_arn.inspect(io)
      io << ", generation_key_check_value="
      @generation_key_check_value.inspect(io)
      io << ", encryption_key_arn="
      @encryption_key_arn.inspect(io)
      io << ", encryption_key_check_value="
      @encryption_key_check_value.inspect(io)
      io << ", encrypted_pin_block="
      io << "[REDACTED]"
      io << ", pin_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required to generate or verify Ibm3624 natural PIN.
  class Ibm3624NaturalPin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The decimalization table to use for IBM 3624 PIN algorithm. The table
    # is used to convert the algorithm intermediate result from hexadecimal
    # characters to decimal.
    member decimalization_table : ::String, "DecimalizationTable", required: true

    # **Required.**
    # The padding character for validation data.
    member pin_validation_data_pad_character : ::String, "PinValidationDataPadCharacter", required: true

    # **Required.**
    # The unique data for cardholder identification.
    member pin_validation_data : ::String, "PinValidationData", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " decimalization_table="
      io << "[REDACTED]"
      io << ", pin_validation_data_pad_character="
      @pin_validation_data_pad_character.inspect(io)
      io << ", pin_validation_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required to generate or verify Ibm3624 PIN from
  # offset PIN.
  class Ibm3624PinFromOffset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The decimalization table to use for IBM 3624 PIN algorithm. The table
    # is used to convert the algorithm intermediate result from hexadecimal
    # characters to decimal.
    member decimalization_table : ::String, "DecimalizationTable", required: true

    # **Required.**
    # The padding character for validation data.
    member pin_validation_data_pad_character : ::String, "PinValidationDataPadCharacter", required: true

    # **Required.**
    # The unique data for cardholder identification.
    member pin_validation_data : ::String, "PinValidationData", required: true

    # **Required.**
    # The PIN offset value.
    member pin_offset : ::String, "PinOffset", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " decimalization_table="
      io << "[REDACTED]"
      io << ", pin_validation_data_pad_character="
      @pin_validation_data_pad_character.inspect(io)
      io << ", pin_validation_data="
      io << "[REDACTED]"
      io << ", pin_offset="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Pparameters that are required to generate or verify Ibm3624 PIN offset
  # PIN.
  class Ibm3624PinOffset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encrypted PIN block data. According to ISO 9564 standard, a PIN
    # Block is an encoded representation of a payment card Personal Account
    # Number (PAN) and the cardholder Personal Identification Number (PIN).
    member encrypted_pin_block : ::String, "EncryptedPinBlock", required: true

    # **Required.**
    # The decimalization table to use for IBM 3624 PIN algorithm. The table
    # is used to convert the algorithm intermediate result from hexadecimal
    # characters to decimal.
    member decimalization_table : ::String, "DecimalizationTable", required: true

    # **Required.**
    # The padding character for validation data.
    member pin_validation_data_pad_character : ::String, "PinValidationDataPadCharacter", required: true

    # **Required.**
    # The unique data for cardholder identification.
    member pin_validation_data : ::String, "PinValidationData", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " encrypted_pin_block="
      io << "[REDACTED]"
      io << ", decimalization_table="
      io << "[REDACTED]"
      io << ", pin_validation_data_pad_character="
      @pin_validation_data_pad_character.inspect(io)
      io << ", pin_validation_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required to generate or verify Ibm3624 PIN
  # verification PIN.
  class Ibm3624PinVerification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The decimalization table to use for IBM 3624 PIN algorithm. The table
    # is used to convert the algorithm intermediate result from hexadecimal
    # characters to decimal.
    member decimalization_table : ::String, "DecimalizationTable", required: true

    # **Required.**
    # The padding character for validation data.
    member pin_validation_data_pad_character : ::String, "PinValidationDataPadCharacter", required: true

    # **Required.**
    # The unique data for cardholder identification.
    member pin_validation_data : ::String, "PinValidationData", required: true

    # **Required.**
    # The PIN offset value.
    member pin_offset : ::String, "PinOffset", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " decimalization_table="
      io << "[REDACTED]"
      io << ", pin_validation_data_pad_character="
      @pin_validation_data_pad_character.inspect(io)
      io << ", pin_validation_data="
      io << "[REDACTED]"
      io << ", pin_offset="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required to generate or verify Ibm3624 random PIN.
  class Ibm3624RandomPin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The decimalization table to use for IBM 3624 PIN algorithm. The table
    # is used to convert the algorithm intermediate result from hexadecimal
    # characters to decimal.
    member decimalization_table : ::String, "DecimalizationTable", required: true

    # **Required.**
    # The padding character for validation data.
    member pin_validation_data_pad_character : ::String, "PinValidationDataPadCharacter", required: true

    # **Required.**
    # The unique data for cardholder identification.
    member pin_validation_data : ::String, "PinValidationData", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " decimalization_table="
      io << "[REDACTED]"
      io << ", pin_validation_data_pad_character="
      @pin_validation_data_pad_character.inspect(io)
      io << ", pin_validation_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameter information of a TR31KeyBlock wrapped using an ECDH derived
  # key.
  class IncomingDiffieHellmanTr31KeyBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the asymmetric ECC key pair.
    member private_key_identifier : ::String, "PrivateKeyIdentifier", required: true

    # **Required.**
    # The `keyArn` of the certificate that signed the client's
    # `PublicKeyCertificate`.
    member certificate_authority_public_key_identifier : ::String, "CertificateAuthorityPublicKeyIdentifier", required: true

    # **Required.**
    # The client's public key certificate in PEM format (base64 encoded) to
    # use for ECDH key derivation.
    member public_key_certificate : ::String, "PublicKeyCertificate", required: true

    # **Required.**
    # The key algorithm of the derived ECDH key.
    member derive_key_algorithm : (AWS::PaymentCryptographyData::SymmetricKeyAlgorithm | ::String), "DeriveKeyAlgorithm", converter: AWS::PaymentCryptographyData::Converters::SymmetricKeyAlgorithm, required: true

    # **Required.**
    # The key derivation function to use for deriving a key using ECDH.
    member key_derivation_function : (AWS::PaymentCryptographyData::KeyDerivationFunction | ::String), "KeyDerivationFunction", converter: AWS::PaymentCryptographyData::Converters::KeyDerivationFunction, required: true

    # **Required.**
    # The hash type to use for deriving a key using ECDH.
    member key_derivation_hash_algorithm : (AWS::PaymentCryptographyData::KeyDerivationHashAlgorithm | ::String), "KeyDerivationHashAlgorithm", converter: AWS::PaymentCryptographyData::Converters::KeyDerivationHashAlgorithm, required: true

    # **Required.**
    member derivation_data : AWS::PaymentCryptographyData::DiffieHellmanDerivationData::Type, "DerivationData", converter: AWS::PaymentCryptographyData::DiffieHellmanDerivationData, required: true

    # **Required.**
    # The WrappedKeyBlock containing the transaction key wrapped using an
    # ECDH dervied key.
    member wrapped_key_block : ::String, "WrappedKeyBlock", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " private_key_identifier="
      @private_key_identifier.inspect(io)
      io << ", certificate_authority_public_key_identifier="
      @certificate_authority_public_key_identifier.inspect(io)
      io << ", public_key_certificate="
      @public_key_certificate.inspect(io)
      io << ", derive_key_algorithm="
      @derive_key_algorithm.inspect(io)
      io << ", key_derivation_function="
      @key_derivation_function.inspect(io)
      io << ", key_derivation_hash_algorithm="
      @key_derivation_hash_algorithm.inspect(io)
      io << ", derivation_data="
      @derivation_data.inspect(io)
      io << ", wrapped_key_block="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameter information of the incoming WrappedKeyBlock containing the
  # transaction key.
  module IncomingKeyMaterial
    module Readers
      define_variant_readers(
        {as_diffie_hellman_tr31_key_block, Variants::DiffieHellmanTr31KeyBlock, AWS::PaymentCryptographyData::IncomingDiffieHellmanTr31KeyBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameter information of the TR31WrappedKeyBlock containing the
      # transaction key wrapped using an ECDH dervied key.
      class DiffieHellmanTr31KeyBlock
        getter value : AWS::PaymentCryptographyData::IncomingDiffieHellmanTr31KeyBlock

        def initialize(@value : AWS::PaymentCryptographyData::IncomingDiffieHellmanTr31KeyBlock)
        end

        include Readers
        override_variant_reader(as_diffie_hellman_tr31_key_block, AWS::PaymentCryptographyData::IncomingDiffieHellmanTr31KeyBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::IncomingDiffieHellmanTr31KeyBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::DiffieHellmanTr31KeyBlock | Unknown

    define_variant_factories(
      {diffie_hellman_tr31_key_block, DiffieHellmanTr31KeyBlock, AWS::PaymentCryptographyData::IncomingDiffieHellmanTr31KeyBlock},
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
                 when "DiffieHellmanTr31KeyBlock" then Variants::DiffieHellmanTr31KeyBlock.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IncomingKeyMaterial",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IncomingKeyMaterial",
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
              in Variants::DiffieHellmanTr31KeyBlock then "DiffieHellmanTr31KeyBlock"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::IncomingKeyMaterial::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::IncomingKeyMaterial.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::IncomingKeyMaterial.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::IncomingKeyMaterial.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::IncomingKeyMaterial.to_json(__v, json) } }
        end
      end
    end
  end

  # Parameter information to use an incoming PEK derived from a DK (ZKA)
  # key.
  class IncomingZkaPekDerivationAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The random value that you receive from the sending party to derive the
    # incoming PIN block session key.
    member random_value : ::String, "RandomValue", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " random_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error,
  # exception, or failure.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Parameter information for generating a KEK validation request during
  # node-to-node initialization.
  class KekValidationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key derivation algorithm to use for generating a KEK validation
    # request.
    member derive_key_algorithm : (AWS::PaymentCryptographyData::SymmetricKeyAlgorithm | ::String), "DeriveKeyAlgorithm", converter: AWS::PaymentCryptographyData::Converters::SymmetricKeyAlgorithm, required: true

    # The maximum length of the random key to generate for a KEK validation
    # request.
    member random_key_max_length : (AWS::PaymentCryptographyData::RandomKeyMaxLength | ::String), "RandomKeyMaxLength", converter: AWS::PaymentCryptographyData::Converters::RandomKeyMaxLength

    define_shape_methods
  end

  # Parameter information for generating a KEK validation response during
  # node-to-node initialization.
  class KekValidationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The random key send value received from the initiating node to
    # generate a KEK validation response.
    member random_key_send : ::String, "RandomKeySend", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " random_key_send="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::KeyCheckValueAlgorithm, KeyCheckValueAlgorithm,
    {Cmac, "CMAC", ""},
    {AnsiX924, "ANSI_X9_24", ""},
    {Hmac, "HMAC", ""},
    {Sha1, "SHA_1", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::KeyDerivationFunction, KeyDerivationFunction,
    {NistSp800, "NIST_SP800", ""},
    {AnsiX963, "ANSI_X963", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::KeyDerivationHashAlgorithm, KeyDerivationHashAlgorithm,
    {Sha256, "SHA_256", ""},
    {Sha384, "SHA_384", ""},
    {Sha512, "SHA_512", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::MacAlgorithm, MacAlgorithm,
    {Iso9797Algorithm1, "ISO9797_ALGORITHM1", ""},
    {Iso9797Algorithm3, "ISO9797_ALGORITHM3", ""},
    {Cmac, "CMAC", ""},
    {Hmac, "HMAC", ""},
    {HmacSha224, "HMAC_SHA224", ""},
    {HmacSha256, "HMAC_SHA256", ""},
    {HmacSha384, "HMAC_SHA384", ""},
    {HmacSha512, "HMAC_SHA512", ""},
    {As280541, "AS2805_4_1", ""},
  )

  # Parameters required for DUKPT MAC generation and verification.
  class MacAlgorithmDukpt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier known as Key Serial Number (KSN) that comes from
    # an encrypting device using DUKPT encryption method. The KSN is derived
    # from the encrypting device unique identifier and an internal
    # transaction counter.
    member key_serial_number : ::String, "KeySerialNumber", required: true

    # **Required.**
    # The type of use of DUKPT, which can be MAC generation, MAC
    # verification, or both.
    member dukpt_key_variant : (AWS::PaymentCryptographyData::DukptKeyVariant | ::String), "DukptKeyVariant", converter: AWS::PaymentCryptographyData::Converters::DukptKeyVariant, required: true

    # The key type derived using DUKPT from a Base Derivation Key (BDK) and
    # Key Serial Number (KSN). This must be less than or equal to the
    # strength of the BDK. For example, you can't use `AES_128` as a
    # derivation type for a BDK of `AES_128` or `TDES_2KEY`.
    member dukpt_derivation_type : (AWS::PaymentCryptographyData::DukptDerivationType | ::String), "DukptDerivationType", converter: AWS::PaymentCryptographyData::Converters::DukptDerivationType

    define_shape_methods
  end

  # Parameters that are required for EMV MAC generation and verification.
  class MacAlgorithmEmv
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The method to use when deriving the master key for EMV MAC generation
    # or verification.
    member major_key_derivation_mode : (AWS::PaymentCryptographyData::MajorKeyDerivationMode | ::String), "MajorKeyDerivationMode", converter: AWS::PaymentCryptographyData::Converters::MajorKeyDerivationMode, required: true

    # **Required.**
    # The Primary Account Number (PAN), a unique identifier for a payment
    # credit or debit card and associates the card to a specific account
    # holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN).
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The method of deriving a session key for EMV MAC generation or
    # verification.
    member session_key_derivation_mode : (AWS::PaymentCryptographyData::SessionKeyDerivationMode | ::String), "SessionKeyDerivationMode", converter: AWS::PaymentCryptographyData::Converters::SessionKeyDerivationMode, required: true

    # **Required.**
    # Parameters that are required to generate session key for EMV
    # generation and verification.
    member session_key_derivation_value : AWS::PaymentCryptographyData::SessionKeyDerivationValue::Type, "SessionKeyDerivationValue", converter: AWS::PaymentCryptographyData::SessionKeyDerivationValue, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " major_key_derivation_mode="
      @major_key_derivation_mode.inspect(io)
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", session_key_derivation_mode="
      @session_key_derivation_mode.inspect(io)
      io << ", session_key_derivation_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters required for DK (ZKA) MAC generation.
  class MacAlgorithmZkaGenerate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encryption algorithm for MAC generation.
    member algorithm : (AWS::PaymentCryptographyData::ZkaMacAlgorithm | ::String), "Algorithm", converter: AWS::PaymentCryptographyData::Converters::ZkaMacAlgorithm, required: true

    # The random value to derive the MAC session key. If no value is
    # provided, Amazon Web Services Payment Cryptography generates one and
    # returns it in the response.
    member random_value : ::String, "RandomValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " algorithm="
      @algorithm.inspect(io)
      io << ", random_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters required for DK (ZKA) MAC verification.
  class MacAlgorithmZkaVerify
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encryption algorithm for MAC verification.
    member algorithm : (AWS::PaymentCryptographyData::ZkaMacAlgorithm | ::String), "Algorithm", converter: AWS::PaymentCryptographyData::Converters::ZkaMacAlgorithm, required: true

    # **Required.**
    # The random value that you receive from the generating party to derive
    # the MAC session key.
    member random_value : ::String, "RandomValue", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " algorithm="
      @algorithm.inspect(io)
      io << ", random_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required for DUKPT, HMAC, or EMV MAC generation or
  # verification.
  module MacAttributes
    module Readers
      define_variant_readers(
        {as_algorithm, Variants::Algorithm, (AWS::PaymentCryptographyData::MacAlgorithm | ::String)},
        {as_emv_mac, Variants::EmvMac, AWS::PaymentCryptographyData::MacAlgorithmEmv},
        {as_dukpt_iso9797_algorithm1, Variants::DukptIso9797Algorithm1, AWS::PaymentCryptographyData::MacAlgorithmDukpt},
        {as_dukpt_iso9797_algorithm3, Variants::DukptIso9797Algorithm3, AWS::PaymentCryptographyData::MacAlgorithmDukpt},
        {as_dukpt_cmac, Variants::DukptCmac, AWS::PaymentCryptographyData::MacAlgorithmDukpt},
        {as_zka_generate, Variants::ZkaGenerate, AWS::PaymentCryptographyData::MacAlgorithmZkaGenerate},
        {as_zka_verify, Variants::ZkaVerify, AWS::PaymentCryptographyData::MacAlgorithmZkaVerify},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The encryption algorithm for MAC generation or verification.
      #
      # For HMAC, the algorithm you choose depends on the key algorithm of the
      # `TR31_M7_HMAC_KEY` key:
      #
      # - `HMAC`: the key algorithm must be `HMAC_SHA224`, `HMAC_SHA256`,
      #   `HMAC_SHA384`, or `HMAC_SHA512`. The hash algorithm is the one set
      #   by the key.
      # - `HMAC_SHA224`, `HMAC_SHA256`, `HMAC_SHA384`, and `HMAC_SHA512`: the
      #   key algorithm must be `TDES_2KEY`, `TDES_3KEY`, `AES_128`,
      #   `AES_192`, or `AES_256`. You cannot use these values with an
      #   `HMAC_SHA*` key; use `HMAC` instead.
      class Algorithm
        getter value : (AWS::PaymentCryptographyData::MacAlgorithm | ::String)

        def initialize(@value : (AWS::PaymentCryptographyData::MacAlgorithm | ::String))
        end

        include Readers
        override_variant_reader(as_algorithm, (AWS::PaymentCryptographyData::MacAlgorithm | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::Converters::MacAlgorithm.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::PaymentCryptographyData::Converters::MacAlgorithm.to_json(value, json)
        end
      end

      # Parameters that are required for MAC generation or verification using
      # EMV MAC algorithm.
      class EmvMac
        getter value : AWS::PaymentCryptographyData::MacAlgorithmEmv

        def initialize(@value : AWS::PaymentCryptographyData::MacAlgorithmEmv)
        end

        include Readers
        override_variant_reader(as_emv_mac, AWS::PaymentCryptographyData::MacAlgorithmEmv)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::MacAlgorithmEmv.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required for MAC generation or verification using
      # DUKPT ISO 9797 algorithm1.
      class DukptIso9797Algorithm1
        getter value : AWS::PaymentCryptographyData::MacAlgorithmDukpt

        def initialize(@value : AWS::PaymentCryptographyData::MacAlgorithmDukpt)
        end

        include Readers
        override_variant_reader(as_dukpt_iso9797_algorithm1, AWS::PaymentCryptographyData::MacAlgorithmDukpt)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::MacAlgorithmDukpt.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required for MAC generation or verification using
      # DUKPT ISO 9797 algorithm3.
      class DukptIso9797Algorithm3
        getter value : AWS::PaymentCryptographyData::MacAlgorithmDukpt

        def initialize(@value : AWS::PaymentCryptographyData::MacAlgorithmDukpt)
        end

        include Readers
        override_variant_reader(as_dukpt_iso9797_algorithm3, AWS::PaymentCryptographyData::MacAlgorithmDukpt)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::MacAlgorithmDukpt.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required for MAC generation or verification using
      # DUKPT CMAC algorithm.
      class DukptCmac
        getter value : AWS::PaymentCryptographyData::MacAlgorithmDukpt

        def initialize(@value : AWS::PaymentCryptographyData::MacAlgorithmDukpt)
        end

        include Readers
        override_variant_reader(as_dukpt_cmac, AWS::PaymentCryptographyData::MacAlgorithmDukpt)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::MacAlgorithmDukpt.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required for MAC generation using a DK (ZKA) key.
      # You can use these parameters only with `GenerateMac`.
      class ZkaGenerate
        getter value : AWS::PaymentCryptographyData::MacAlgorithmZkaGenerate

        def initialize(@value : AWS::PaymentCryptographyData::MacAlgorithmZkaGenerate)
        end

        include Readers
        override_variant_reader(as_zka_generate, AWS::PaymentCryptographyData::MacAlgorithmZkaGenerate)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::MacAlgorithmZkaGenerate.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required for MAC verification using a DK (ZKA)
      # key. You can use these parameters only with `VerifyMac`.
      class ZkaVerify
        getter value : AWS::PaymentCryptographyData::MacAlgorithmZkaVerify

        def initialize(@value : AWS::PaymentCryptographyData::MacAlgorithmZkaVerify)
        end

        include Readers
        override_variant_reader(as_zka_verify, AWS::PaymentCryptographyData::MacAlgorithmZkaVerify)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::MacAlgorithmZkaVerify.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Algorithm | Variants::EmvMac | Variants::DukptIso9797Algorithm1 | Variants::DukptIso9797Algorithm3 | Variants::DukptCmac | Variants::ZkaGenerate | Variants::ZkaVerify | Unknown

    define_variant_factories(
      {algorithm, Algorithm, (AWS::PaymentCryptographyData::MacAlgorithm | ::String)},
      {emv_mac, EmvMac, AWS::PaymentCryptographyData::MacAlgorithmEmv},
      {dukpt_iso9797_algorithm1, DukptIso9797Algorithm1, AWS::PaymentCryptographyData::MacAlgorithmDukpt},
      {dukpt_iso9797_algorithm3, DukptIso9797Algorithm3, AWS::PaymentCryptographyData::MacAlgorithmDukpt},
      {dukpt_cmac, DukptCmac, AWS::PaymentCryptographyData::MacAlgorithmDukpt},
      {zka_generate, ZkaGenerate, AWS::PaymentCryptographyData::MacAlgorithmZkaGenerate},
      {zka_verify, ZkaVerify, AWS::PaymentCryptographyData::MacAlgorithmZkaVerify},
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
                 when "Algorithm"              then Variants::Algorithm.new(pull)
                 when "EmvMac"                 then Variants::EmvMac.new(pull)
                 when "DukptIso9797Algorithm1" then Variants::DukptIso9797Algorithm1.new(pull)
                 when "DukptIso9797Algorithm3" then Variants::DukptIso9797Algorithm3.new(pull)
                 when "DukptCmac"              then Variants::DukptCmac.new(pull)
                 when "ZkaGenerate"            then Variants::ZkaGenerate.new(pull)
                 when "ZkaVerify"              then Variants::ZkaVerify.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MacAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MacAttributes",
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
              in Variants::Algorithm              then "Algorithm"
              in Variants::EmvMac                 then "EmvMac"
              in Variants::DukptIso9797Algorithm1 then "DukptIso9797Algorithm1"
              in Variants::DukptIso9797Algorithm3 then "DukptIso9797Algorithm3"
              in Variants::DukptCmac              then "DukptCmac"
              in Variants::ZkaGenerate            then "ZkaGenerate"
              in Variants::ZkaVerify              then "ZkaVerify"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::MacAttributes::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::MacAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::MacAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::MacAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::MacAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::MajorKeyDerivationMode, MajorKeyDerivationMode,
    {EmvOptionA, "EMV_OPTION_A", ""},
    {EmvOptionB, "EMV_OPTION_B", ""},
  )

  # Parameters to derive the confidentiality and integrity keys for a
  # Mastercard payment card.
  class MasterCardAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The method to use when deriving the master key for the payment card.
    member major_key_derivation_mode : (AWS::PaymentCryptographyData::MajorKeyDerivationMode | ::String), "MajorKeyDerivationMode", converter: AWS::PaymentCryptographyData::Converters::MajorKeyDerivationMode, required: true

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN). Typically 00 is used, if no value
    # is provided by the terminal.
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The application cryptogram for the current transaction that is
    # provided by the terminal during transaction processing.
    member application_cryptogram : ::String, "ApplicationCryptogram", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " major_key_derivation_mode="
      @major_key_derivation_mode.inspect(io)
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", application_cryptogram="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameter information of the outgoing TR31WrappedKeyBlock containing the
  # transaction key.
  module OutgoingKeyMaterial
    module Readers
      define_variant_readers(
        {as_tr31_key_block, Variants::Tr31KeyBlock, AWS::PaymentCryptographyData::OutgoingTr31KeyBlock},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameter information of the TR31WrappedKeyBlock containing the
      # transaction key wrapped using a KEK.
      class Tr31KeyBlock
        getter value : AWS::PaymentCryptographyData::OutgoingTr31KeyBlock

        def initialize(@value : AWS::PaymentCryptographyData::OutgoingTr31KeyBlock)
        end

        include Readers
        override_variant_reader(as_tr31_key_block, AWS::PaymentCryptographyData::OutgoingTr31KeyBlock)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::OutgoingTr31KeyBlock.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Tr31KeyBlock | Unknown

    define_variant_factories(
      {tr31_key_block, Tr31KeyBlock, AWS::PaymentCryptographyData::OutgoingTr31KeyBlock},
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
                 when "Tr31KeyBlock" then Variants::Tr31KeyBlock.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OutgoingKeyMaterial",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OutgoingKeyMaterial",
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
              in Variants::Tr31KeyBlock then "Tr31KeyBlock"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::OutgoingKeyMaterial::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::OutgoingKeyMaterial.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::OutgoingKeyMaterial.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::OutgoingKeyMaterial.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::OutgoingKeyMaterial.to_json(__v, json) } }
        end
      end
    end
  end

  # Parameter information of the TR31WrappedKeyBlock containing the
  # transaction key wrapped using a KEK.
  class OutgoingTr31KeyBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the KEK used to wrap the transaction key.
    member wrapping_key_identifier : ::String, "WrappingKeyIdentifier", required: true

    define_shape_methods
  end

  # Parameter information to use an outgoing PEK derived from a DK (ZKA)
  # key. Amazon Web Services Payment Cryptography generates the random value
  # for the derivation and returns it in the response.
  class OutgoingZkaPekDerivationAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon Web Services Payment Cryptography generates this value. You
    # can't specify it.
    member random_value : ::String, "RandomValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " random_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::PaddingType, PaddingType,
    {Pkcs1, "PKCS1", ""},
    {OaepSha1, "OAEP_SHA1", ""},
    {OaepSha256, "OAEP_SHA256", ""},
    {OaepSha512, "OAEP_SHA512", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::PinBlockFormatForEmvPinChange, PinBlockFormatForEmvPinChange,
    {IsoFormat0, "ISO_FORMAT_0", ""},
    {IsoFormat1, "ISO_FORMAT_1", ""},
    {IsoFormat3, "ISO_FORMAT_3", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::PinBlockFormatForPinData, PinBlockFormatForPinData,
    {IsoFormat0, "ISO_FORMAT_0", ""},
    {IsoFormat1, "ISO_FORMAT_1", ""},
    {IsoFormat3, "ISO_FORMAT_3", ""},
    {IsoFormat4, "ISO_FORMAT_4", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::PinBlockLengthPosition, PinBlockLengthPosition,
    {None, "NONE", ""},
    {FrontOfPinBlock, "FRONT_OF_PIN_BLOCK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::PinBlockPaddingType, PinBlockPaddingType,
    {NoPadding, "NO_PADDING", ""},
    {IsoIec78164, "ISO_IEC_7816_4", ""},
  )

  # Parameters that are required to generate, translate, or verify PIN data.
  module PinData
    module Readers
      define_variant_readers(
        {as_pin_offset, Variants::PinOffset, ::String},
        {as_verification_value, Variants::VerificationValue, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The PIN offset value.
      class PinOffset
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_pin_offset, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The unique data to identify a cardholder. In most cases, this is the
      # same as cardholder's Primary Account Number (PAN). If a value is not
      # provided, it defaults to PAN.
      class VerificationValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_verification_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PinOffset | Variants::VerificationValue | Unknown

    define_variant_factories(
      {pin_offset, PinOffset, ::String},
      {verification_value, VerificationValue, ::String},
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
                 when "PinOffset"         then Variants::PinOffset.new(pull)
                 when "VerificationValue" then Variants::VerificationValue.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PinData",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PinData",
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
              in Variants::PinOffset         then "PinOffset"
              in Variants::VerificationValue then "VerificationValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::PinData::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::PinData.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::PinData.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::PinData.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::PinData.to_json(__v, json) } }
        end
      end
    end
  end

  # Parameters that are required for PIN data generation.
  module PinGenerationAttributes
    module Readers
      define_variant_readers(
        {as_visa_pin, Variants::VisaPin, AWS::PaymentCryptographyData::VisaPin},
        {as_visa_pin_verification_value, Variants::VisaPinVerificationValue, AWS::PaymentCryptographyData::VisaPinVerificationValue},
        {as_ibm3624_pin_offset, Variants::Ibm3624PinOffset, AWS::PaymentCryptographyData::Ibm3624PinOffset},
        {as_ibm3624_natural_pin, Variants::Ibm3624NaturalPin, AWS::PaymentCryptographyData::Ibm3624NaturalPin},
        {as_ibm3624_random_pin, Variants::Ibm3624RandomPin, AWS::PaymentCryptographyData::Ibm3624RandomPin},
        {as_ibm3624_pin_from_offset, Variants::Ibm3624PinFromOffset, AWS::PaymentCryptographyData::Ibm3624PinFromOffset},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameters that are required to generate or verify Visa PIN.
      class VisaPin
        getter value : AWS::PaymentCryptographyData::VisaPin

        def initialize(@value : AWS::PaymentCryptographyData::VisaPin)
        end

        include Readers
        override_variant_reader(as_visa_pin, AWS::PaymentCryptographyData::VisaPin)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::VisaPin.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required to generate or verify Visa PIN
      # Verification Value (PVV).
      class VisaPinVerificationValue
        getter value : AWS::PaymentCryptographyData::VisaPinVerificationValue

        def initialize(@value : AWS::PaymentCryptographyData::VisaPinVerificationValue)
        end

        include Readers
        override_variant_reader(as_visa_pin_verification_value, AWS::PaymentCryptographyData::VisaPinVerificationValue)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::VisaPinVerificationValue.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required to generate or verify Ibm3624 PIN offset
      # PIN.
      class Ibm3624PinOffset
        getter value : AWS::PaymentCryptographyData::Ibm3624PinOffset

        def initialize(@value : AWS::PaymentCryptographyData::Ibm3624PinOffset)
        end

        include Readers
        override_variant_reader(as_ibm3624_pin_offset, AWS::PaymentCryptographyData::Ibm3624PinOffset)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::Ibm3624PinOffset.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required to generate or verify Ibm3624 natural
      # PIN.
      class Ibm3624NaturalPin
        getter value : AWS::PaymentCryptographyData::Ibm3624NaturalPin

        def initialize(@value : AWS::PaymentCryptographyData::Ibm3624NaturalPin)
        end

        include Readers
        override_variant_reader(as_ibm3624_natural_pin, AWS::PaymentCryptographyData::Ibm3624NaturalPin)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::Ibm3624NaturalPin.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required to generate or verify Ibm3624 random PIN.
      class Ibm3624RandomPin
        getter value : AWS::PaymentCryptographyData::Ibm3624RandomPin

        def initialize(@value : AWS::PaymentCryptographyData::Ibm3624RandomPin)
        end

        include Readers
        override_variant_reader(as_ibm3624_random_pin, AWS::PaymentCryptographyData::Ibm3624RandomPin)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::Ibm3624RandomPin.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required to generate or verify Ibm3624 PIN from
      # offset PIN.
      class Ibm3624PinFromOffset
        getter value : AWS::PaymentCryptographyData::Ibm3624PinFromOffset

        def initialize(@value : AWS::PaymentCryptographyData::Ibm3624PinFromOffset)
        end

        include Readers
        override_variant_reader(as_ibm3624_pin_from_offset, AWS::PaymentCryptographyData::Ibm3624PinFromOffset)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::Ibm3624PinFromOffset.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::VisaPin | Variants::VisaPinVerificationValue | Variants::Ibm3624PinOffset | Variants::Ibm3624NaturalPin | Variants::Ibm3624RandomPin | Variants::Ibm3624PinFromOffset | Unknown

    define_variant_factories(
      {visa_pin, VisaPin, AWS::PaymentCryptographyData::VisaPin},
      {visa_pin_verification_value, VisaPinVerificationValue, AWS::PaymentCryptographyData::VisaPinVerificationValue},
      {ibm3624_pin_offset, Ibm3624PinOffset, AWS::PaymentCryptographyData::Ibm3624PinOffset},
      {ibm3624_natural_pin, Ibm3624NaturalPin, AWS::PaymentCryptographyData::Ibm3624NaturalPin},
      {ibm3624_random_pin, Ibm3624RandomPin, AWS::PaymentCryptographyData::Ibm3624RandomPin},
      {ibm3624_pin_from_offset, Ibm3624PinFromOffset, AWS::PaymentCryptographyData::Ibm3624PinFromOffset},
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
                 when "VisaPin"                  then Variants::VisaPin.new(pull)
                 when "VisaPinVerificationValue" then Variants::VisaPinVerificationValue.new(pull)
                 when "Ibm3624PinOffset"         then Variants::Ibm3624PinOffset.new(pull)
                 when "Ibm3624NaturalPin"        then Variants::Ibm3624NaturalPin.new(pull)
                 when "Ibm3624RandomPin"         then Variants::Ibm3624RandomPin.new(pull)
                 when "Ibm3624PinFromOffset"     then Variants::Ibm3624PinFromOffset.new(pull)
                 else                                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PinGenerationAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PinGenerationAttributes",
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
              in Variants::VisaPin                  then "VisaPin"
              in Variants::VisaPinVerificationValue then "VisaPinVerificationValue"
              in Variants::Ibm3624PinOffset         then "Ibm3624PinOffset"
              in Variants::Ibm3624NaturalPin        then "Ibm3624NaturalPin"
              in Variants::Ibm3624RandomPin         then "Ibm3624RandomPin"
              in Variants::Ibm3624PinFromOffset     then "Ibm3624PinFromOffset"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::PinGenerationAttributes::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::PinGenerationAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::PinGenerationAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::PinGenerationAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::PinGenerationAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  # Parameters that are required for PIN data verification.
  module PinVerificationAttributes
    module Readers
      define_variant_readers(
        {as_visa_pin, Variants::VisaPin, AWS::PaymentCryptographyData::VisaPinVerification},
        {as_ibm3624_pin, Variants::Ibm3624Pin, AWS::PaymentCryptographyData::Ibm3624PinVerification},
        {as_stored_pin_block, Variants::StoredPinBlock, AWS::PaymentCryptographyData::StoredPinBlockVerification},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameters that are required to generate or verify Visa PIN.
      class VisaPin
        getter value : AWS::PaymentCryptographyData::VisaPinVerification

        def initialize(@value : AWS::PaymentCryptographyData::VisaPinVerification)
        end

        include Readers
        override_variant_reader(as_visa_pin, AWS::PaymentCryptographyData::VisaPinVerification)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::VisaPinVerification.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required to generate or verify Ibm3624 PIN.
      class Ibm3624Pin
        getter value : AWS::PaymentCryptographyData::Ibm3624PinVerification

        def initialize(@value : AWS::PaymentCryptographyData::Ibm3624PinVerification)
        end

        include Readers
        override_variant_reader(as_ibm3624_pin, AWS::PaymentCryptographyData::Ibm3624PinVerification)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::Ibm3624PinVerification.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required to verify a PIN by comparing two
      # encrypted PIN blocks. To use this method, you must also specify a
      # `PrimaryAccountNumber` of 12 to 19 digits.
      class StoredPinBlock
        getter value : AWS::PaymentCryptographyData::StoredPinBlockVerification

        def initialize(@value : AWS::PaymentCryptographyData::StoredPinBlockVerification)
        end

        include Readers
        override_variant_reader(as_stored_pin_block, AWS::PaymentCryptographyData::StoredPinBlockVerification)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::StoredPinBlockVerification.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::VisaPin | Variants::Ibm3624Pin | Variants::StoredPinBlock | Unknown

    define_variant_factories(
      {visa_pin, VisaPin, AWS::PaymentCryptographyData::VisaPinVerification},
      {ibm3624_pin, Ibm3624Pin, AWS::PaymentCryptographyData::Ibm3624PinVerification},
      {stored_pin_block, StoredPinBlock, AWS::PaymentCryptographyData::StoredPinBlockVerification},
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
                 when "VisaPin"        then Variants::VisaPin.new(pull)
                 when "Ibm3624Pin"     then Variants::Ibm3624Pin.new(pull)
                 when "StoredPinBlock" then Variants::StoredPinBlock.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PinVerificationAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PinVerificationAttributes",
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
              in Variants::VisaPin        then "VisaPin"
              in Variants::Ibm3624Pin     then "Ibm3624Pin"
              in Variants::StoredPinBlock then "StoredPinBlock"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::PinVerificationAttributes::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::PinVerificationAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::PinVerificationAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::PinVerificationAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::PinVerificationAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::RandomKeyMaxLength, RandomKeyMaxLength,
    {Bytes8, "BYTES_8", ""},
    {Bytes16, "BYTES_16", ""},
    {Bytes24, "BYTES_24", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::RandomKeySendVariantMask, RandomKeySendVariantMask,
    {VariantMask82C0, "VARIANT_MASK_82C0", ""},
    {VariantMask82, "VARIANT_MASK_82", ""},
  )

  class ReEncryptDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the encryption key of incoming ciphertext data.
    #
    # When a WrappedKeyBlock is provided, this value will be the identifier
    # to the key wrapping key. Otherwise, it is the key identifier used to
    # perform the operation.
    member incoming_key_identifier : ::String, "IncomingKeyIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "IncomingKeyIdentifier"}

    # **Required.**
    # The `keyARN` of the encryption key of outgoing ciphertext data after
    # encryption by Amazon Web Services Payment Cryptography.
    member outgoing_key_identifier : ::String, "OutgoingKeyIdentifier", required: true

    # **Required.**
    # Ciphertext to be encrypted. The minimum allowed length is 16 bytes and
    # maximum allowed length is 4096 bytes.
    member cipher_text : ::String, "CipherText", required: true

    # **Required.**
    # The attributes and values for incoming ciphertext.
    member incoming_encryption_attributes : AWS::PaymentCryptographyData::ReEncryptionAttributes::Type, "IncomingEncryptionAttributes", converter: AWS::PaymentCryptographyData::ReEncryptionAttributes, required: true

    # **Required.**
    # The attributes and values for outgoing ciphertext data after
    # encryption by Amazon Web Services Payment Cryptography.
    member outgoing_encryption_attributes : AWS::PaymentCryptographyData::ReEncryptionAttributes::Type, "OutgoingEncryptionAttributes", converter: AWS::PaymentCryptographyData::ReEncryptionAttributes, required: true

    # The WrappedKeyBlock containing the encryption key of incoming
    # ciphertext data.
    member incoming_wrapped_key : AWS::PaymentCryptographyData::WrappedKey, "IncomingWrappedKey"

    # The WrappedKeyBlock containing the encryption key of outgoing
    # ciphertext data after encryption by Amazon Web Services Payment
    # Cryptography.
    member outgoing_wrapped_key : AWS::PaymentCryptographyData::WrappedKey, "OutgoingWrappedKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " incoming_key_identifier="
      @incoming_key_identifier.inspect(io)
      io << ", outgoing_key_identifier="
      @outgoing_key_identifier.inspect(io)
      io << ", cipher_text="
      io << "[REDACTED]"
      io << ", incoming_encryption_attributes="
      io << "[REDACTED]"
      io << ", outgoing_encryption_attributes="
      io << "[REDACTED]"
      io << ", incoming_wrapped_key="
      io << "[REDACTED]"
      io << ", outgoing_wrapped_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ReEncryptDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The keyARN (Amazon Resource Name) of the encryption key that Amazon
    # Web Services Payment Cryptography uses for plaintext encryption.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # **Required.**
    # The encrypted ciphertext.
    member cipher_text : ::String, "CipherText", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_arn="
      @key_arn.inspect(io)
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", cipher_text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required to perform reencryption operation.
  module ReEncryptionAttributes
    module Readers
      define_variant_readers(
        {as_symmetric, Variants::Symmetric, AWS::PaymentCryptographyData::SymmetricEncryptionAttributes},
        {as_asymmetric, Variants::Asymmetric, AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes},
        {as_dukpt, Variants::Dukpt, AWS::PaymentCryptographyData::DukptEncryptionAttributes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies the parameters required to encrypt data using symmetric
      # keys.
      class Symmetric
        getter value : AWS::PaymentCryptographyData::SymmetricEncryptionAttributes

        def initialize(@value : AWS::PaymentCryptographyData::SymmetricEncryptionAttributes)
        end

        include Readers
        override_variant_reader(as_symmetric, AWS::PaymentCryptographyData::SymmetricEncryptionAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::SymmetricEncryptionAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies the parameters required to encrypt data using an asymmetric
      # key pair. You must specify a `PaddingType`.
      class Asymmetric
        getter value : AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes

        def initialize(@value : AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes)
        end

        include Readers
        override_variant_reader(as_asymmetric, AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies the parameters required to encrypt data using DUKPT.
      class Dukpt
        getter value : AWS::PaymentCryptographyData::DukptEncryptionAttributes

        def initialize(@value : AWS::PaymentCryptographyData::DukptEncryptionAttributes)
        end

        include Readers
        override_variant_reader(as_dukpt, AWS::PaymentCryptographyData::DukptEncryptionAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::DukptEncryptionAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Symmetric | Variants::Asymmetric | Variants::Dukpt | Unknown

    define_variant_factories(
      {symmetric, Symmetric, AWS::PaymentCryptographyData::SymmetricEncryptionAttributes},
      {asymmetric, Asymmetric, AWS::PaymentCryptographyData::AsymmetricEncryptionAttributes},
      {dukpt, Dukpt, AWS::PaymentCryptographyData::DukptEncryptionAttributes},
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
                 when "Symmetric"  then Variants::Symmetric.new(pull)
                 when "Asymmetric" then Variants::Asymmetric.new(pull)
                 when "Dukpt"      then Variants::Dukpt.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ReEncryptionAttributes",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ReEncryptionAttributes",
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
              in Variants::Symmetric  then "Symmetric"
              in Variants::Asymmetric then "Asymmetric"
              in Variants::Dukpt      then "Dukpt"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::ReEncryptionAttributes::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::ReEncryptionAttributes.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::ReEncryptionAttributes.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::ReEncryptionAttributes.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::ReEncryptionAttributes.to_json(__v, json) } }
        end
      end
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource that is missing.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # The request was denied due to an invalid resource error.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload
  end

  # Parameters to derive session key for an Amex payment card.
  class SessionKeyAmex
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder. A PAN is a unique
    # identifier for a payment credit or debit card and associates the card
    # to a specific account holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN).
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ">"
    end
  end

  # Parameters to derive a session key for Authorization Response Cryptogram
  # (ARQC) verification.
  module SessionKeyDerivation
    module Readers
      define_variant_readers(
        {as_emv_common, Variants::EmvCommon, AWS::PaymentCryptographyData::SessionKeyEmvCommon},
        {as_mastercard, Variants::Mastercard, AWS::PaymentCryptographyData::SessionKeyMastercard},
        {as_emv2000, Variants::Emv2000, AWS::PaymentCryptographyData::SessionKeyEmv2000},
        {as_amex, Variants::Amex, AWS::PaymentCryptographyData::SessionKeyAmex},
        {as_visa, Variants::Visa, AWS::PaymentCryptographyData::SessionKeyVisa},
        {as_union_pay, Variants::UnionPay, AWS::PaymentCryptographyData::SessionKeyUnionPay},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameters to derive session key for an Emv common payment card for
      # ARQC verification.
      class EmvCommon
        getter value : AWS::PaymentCryptographyData::SessionKeyEmvCommon

        def initialize(@value : AWS::PaymentCryptographyData::SessionKeyEmvCommon)
        end

        include Readers
        override_variant_reader(as_emv_common, AWS::PaymentCryptographyData::SessionKeyEmvCommon)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::SessionKeyEmvCommon.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters to derive session key for a Mastercard payment card for
      # ARQC verification.
      class Mastercard
        getter value : AWS::PaymentCryptographyData::SessionKeyMastercard

        def initialize(@value : AWS::PaymentCryptographyData::SessionKeyMastercard)
        end

        include Readers
        override_variant_reader(as_mastercard, AWS::PaymentCryptographyData::SessionKeyMastercard)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::SessionKeyMastercard.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters to derive session key for an Emv2000 payment card for ARQC
      # verification.
      class Emv2000
        getter value : AWS::PaymentCryptographyData::SessionKeyEmv2000

        def initialize(@value : AWS::PaymentCryptographyData::SessionKeyEmv2000)
        end

        include Readers
        override_variant_reader(as_emv2000, AWS::PaymentCryptographyData::SessionKeyEmv2000)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::SessionKeyEmv2000.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters to derive session key for an Amex payment card for ARQC
      # verification.
      class Amex
        getter value : AWS::PaymentCryptographyData::SessionKeyAmex

        def initialize(@value : AWS::PaymentCryptographyData::SessionKeyAmex)
        end

        include Readers
        override_variant_reader(as_amex, AWS::PaymentCryptographyData::SessionKeyAmex)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::SessionKeyAmex.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters to derive session key for a Visa payment cardfor ARQC
      # verification.
      class Visa
        getter value : AWS::PaymentCryptographyData::SessionKeyVisa

        def initialize(@value : AWS::PaymentCryptographyData::SessionKeyVisa)
        end

        include Readers
        override_variant_reader(as_visa, AWS::PaymentCryptographyData::SessionKeyVisa)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::SessionKeyVisa.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters to derive session key for a UnionPay payment card for
      # Authorization Request Cryptogram (ARQC) generation and verification.
      class UnionPay
        getter value : AWS::PaymentCryptographyData::SessionKeyUnionPay

        def initialize(@value : AWS::PaymentCryptographyData::SessionKeyUnionPay)
        end

        include Readers
        override_variant_reader(as_union_pay, AWS::PaymentCryptographyData::SessionKeyUnionPay)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::SessionKeyUnionPay.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::EmvCommon | Variants::Mastercard | Variants::Emv2000 | Variants::Amex | Variants::Visa | Variants::UnionPay | Unknown

    define_variant_factories(
      {emv_common, EmvCommon, AWS::PaymentCryptographyData::SessionKeyEmvCommon},
      {mastercard, Mastercard, AWS::PaymentCryptographyData::SessionKeyMastercard},
      {emv2000, Emv2000, AWS::PaymentCryptographyData::SessionKeyEmv2000},
      {amex, Amex, AWS::PaymentCryptographyData::SessionKeyAmex},
      {visa, Visa, AWS::PaymentCryptographyData::SessionKeyVisa},
      {union_pay, UnionPay, AWS::PaymentCryptographyData::SessionKeyUnionPay},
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
                 when "EmvCommon"  then Variants::EmvCommon.new(pull)
                 when "Mastercard" then Variants::Mastercard.new(pull)
                 when "Emv2000"    then Variants::Emv2000.new(pull)
                 when "Amex"       then Variants::Amex.new(pull)
                 when "Visa"       then Variants::Visa.new(pull)
                 when "UnionPay"   then Variants::UnionPay.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SessionKeyDerivation",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SessionKeyDerivation",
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
              in Variants::EmvCommon  then "EmvCommon"
              in Variants::Mastercard then "Mastercard"
              in Variants::Emv2000    then "Emv2000"
              in Variants::Amex       then "Amex"
              in Variants::Visa       then "Visa"
              in Variants::UnionPay   then "UnionPay"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::SessionKeyDerivation::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::SessionKeyDerivation.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::SessionKeyDerivation.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::SessionKeyDerivation.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::SessionKeyDerivation.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::SessionKeyDerivationMode, SessionKeyDerivationMode,
    {EmvCommonSessionKey, "EMV_COMMON_SESSION_KEY", ""},
    {Emv2000, "EMV2000", ""},
    {Amex, "AMEX", ""},
    {MastercardSessionKey, "MASTERCARD_SESSION_KEY", ""},
    {Visa, "VISA", ""},
    {UnionPay, "UNION_PAY", ""},
  )

  # Parameters to derive session key value using a MAC EMV algorithm.
  module SessionKeyDerivationValue
    module Readers
      define_variant_readers(
        {as_application_cryptogram, Variants::ApplicationCryptogram, ::String},
        {as_application_transaction_counter, Variants::ApplicationTransactionCounter, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The cryptogram provided by the terminal during transaction processing.
      class ApplicationCryptogram
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_application_cryptogram, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The transaction counter that is provided by the terminal during
      # transaction processing.
      class ApplicationTransactionCounter
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_application_transaction_counter, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ApplicationCryptogram | Variants::ApplicationTransactionCounter | Unknown

    define_variant_factories(
      {application_cryptogram, ApplicationCryptogram, ::String},
      {application_transaction_counter, ApplicationTransactionCounter, ::String},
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
                 when "ApplicationCryptogram"         then Variants::ApplicationCryptogram.new(pull)
                 when "ApplicationTransactionCounter" then Variants::ApplicationTransactionCounter.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SessionKeyDerivationValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SessionKeyDerivationValue",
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
              in Variants::ApplicationCryptogram         then "ApplicationCryptogram"
              in Variants::ApplicationTransactionCounter then "ApplicationTransactionCounter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::SessionKeyDerivationValue::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::SessionKeyDerivationValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::SessionKeyDerivationValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::SessionKeyDerivationValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::SessionKeyDerivationValue.to_json(__v, json) } }
        end
      end
    end
  end

  # Parameters to derive session key for an Emv2000 payment card for ARQC
  # verification.
  class SessionKeyEmv2000
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder. A PAN is a unique
    # identifier for a payment credit or debit card and associates the card
    # to a specific account holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN).
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The transaction counter that is provided by the terminal during
    # transaction processing.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", application_transaction_counter="
      @application_transaction_counter.inspect(io)
      io << ">"
    end
  end

  # Parameters to derive session key for an Emv common payment card for ARQC
  # verification.
  class SessionKeyEmvCommon
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder. A PAN is a unique
    # identifier for a payment credit or debit card and associates the card
    # to a specific account holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN).
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The transaction counter that is provided by the terminal during
    # transaction processing.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", application_transaction_counter="
      @application_transaction_counter.inspect(io)
      io << ">"
    end
  end

  # Parameters to derive session key for Mastercard payment card for ARQC
  # verification.
  class SessionKeyMastercard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder. A PAN is a unique
    # identifier for a payment credit or debit card and associates the card
    # to a specific account holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN).
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The transaction counter that is provided by the terminal during
    # transaction processing.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    # **Required.**
    # A random number generated by the issuer.
    member unpredictable_number : ::String, "UnpredictableNumber", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", application_transaction_counter="
      @application_transaction_counter.inspect(io)
      io << ", unpredictable_number="
      @unpredictable_number.inspect(io)
      io << ">"
    end
  end

  # Parameters to derive session key for a UnionPay payment card for
  # Authorization Request Cryptogram (ARQC) generation and verification.
  class SessionKeyUnionPay
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder. A PAN is a unique
    # identifier for a payment credit or debit card and associates the card
    # to a specific account holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN). If not used, enter `00`.
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The transaction counter that the terminal provides during transaction
    # processing. This value is in hexadecimal format. For example, enter a
    # decimal counter of 109 as `006D`.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", application_transaction_counter="
      @application_transaction_counter.inspect(io)
      io << ">"
    end
  end

  # Parameters to derive session key for Visa payment card for ARQC
  # verification.
  class SessionKeyVisa
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder. A PAN is a unique
    # identifier for a payment credit or debit card and associates the card
    # to a specific account holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN).
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ">"
    end
  end

  # Parameters that are required for verifying a PIN by comparing two
  # encrypted PIN blocks. Both the `VerificationKeyIdentifier` and
  # `EncryptionKeyIdentifier` must be PIN Encryption Keys (PEKs). Each PEK
  # must match the format of the PIN block it encrypts: a TDES PEK for an
  # `ISO_FORMAT_0` or `ISO_FORMAT_3` PIN block, and an AES PEK for an
  # `ISO_FORMAT_4` PIN block. The incoming PIN block is in the request's
  # `PinBlockFormat`, encrypted under the `EncryptionKeyIdentifier` key or,
  # if you specify `EncryptionWrappedKey`, under the key that it provides.
  # The stored PIN block is in the `PinBlockFormat` of this structure,
  # encrypted under the `VerificationKeyIdentifier` key. You must also
  # specify a `PrimaryAccountNumber` of 12 to 19 digits. You can't use DUKPT
  # with this method.
  class StoredPinBlockVerification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encrypted PIN block to compare against, encrypted under the key
    # identified by `VerificationKeyIdentifier`.
    member encrypted_pin_block : ::String, "EncryptedPinBlock", required: true

    # **Required.**
    # The PIN block format of the stored encrypted PIN block. Must be
    # `ISO_FORMAT_0`, `ISO_FORMAT_3`, or `ISO_FORMAT_4`. It can differ from
    # the `PinBlockFormat` value specified in the `VerifyPinData` request.
    #
    # **Note:**
    #
    # If the PAN is 12 digits and you compare an `ISO_FORMAT_4` PIN block
    # with an `ISO_FORMAT_0` or `ISO_FORMAT_3` PIN block, Amazon Web
    # Services Payment Cryptography derives the `ISO_FORMAT_0` or
    # `ISO_FORMAT_3` PAN digits from the full PAN as specified in ISO
    # 9564-1. For this comparison, specify the 12-digit PAN, and build the
    # `ISO_FORMAT_0` or `ISO_FORMAT_3` PIN block with a 0 followed by the
    # first 11 digits of the PAN as its PAN field. To build it with
    # `GeneratePinData`, specify that 12-digit value as the
    # `PrimaryAccountNumber`. If the `ISO_FORMAT_0` or `ISO_FORMAT_3` PIN
    # block was built from the 12-digit PAN as provided, the result is not
    # reliable: the comparison usually fails with a PIN verification failure
    # (`VerificationFailedException`), and for some PANs a PIN other than
    # the one in the PIN block can verify. Do not compare such PIN blocks.
    # This issue doesn't affect PANs of 13 to 19 digits.
    member pin_block_format : (AWS::PaymentCryptographyData::PinBlockFormatForPinData | ::String), "PinBlockFormat", converter: AWS::PaymentCryptographyData::Converters::PinBlockFormatForPinData, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " encrypted_pin_block="
      io << "[REDACTED]"
      io << ", pin_block_format="
      @pin_block_format.inspect(io)
      io << ">"
    end
  end

  # Parameters requried to encrypt plaintext data using symmetric keys.
  class SymmetricEncryptionAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The block cipher method to use for encryption.
    member mode : (AWS::PaymentCryptographyData::EncryptionMode | ::String), "Mode", converter: AWS::PaymentCryptographyData::Converters::EncryptionMode, required: true

    # An input used to provide the intial state. If no value is provided,
    # Amazon Web Services Payment Cryptography defaults it to zero.
    member initialization_vector : ::String, "InitializationVector"

    # The padding to be included with the data.
    member padding_type : (AWS::PaymentCryptographyData::PaddingType | ::String), "PaddingType", converter: AWS::PaymentCryptographyData::Converters::PaddingType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mode="
      @mode.inspect(io)
      io << ", initialization_vector="
      io << "[REDACTED]"
      io << ", padding_type="
      @padding_type.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::SymmetricKeyAlgorithm, SymmetricKeyAlgorithm,
    {Tdes2Key, "TDES_2KEY", ""},
    {Tdes3Key, "TDES_3KEY", ""},
    {Aes128, "AES_128", ""},
    {Aes192, "AES_192", ""},
    {Aes256, "AES_256", ""},
    {HmacSha256, "HMAC_SHA256", ""},
    {HmacSha384, "HMAC_SHA384", ""},
    {HmacSha512, "HMAC_SHA512", ""},
    {HmacSha224, "HMAC_SHA224", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  class TranslateKeyMaterialRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Parameter information of the TR31WrappedKeyBlock containing the
    # transaction key.
    member incoming_key_material : AWS::PaymentCryptographyData::IncomingKeyMaterial::Type, "IncomingKeyMaterial", converter: AWS::PaymentCryptographyData::IncomingKeyMaterial, required: true

    # **Required.**
    # Parameter information of the wrapping key used to wrap the transaction
    # key in the outgoing TR31WrappedKeyBlock.
    member outgoing_key_material : AWS::PaymentCryptographyData::OutgoingKeyMaterial::Type, "OutgoingKeyMaterial", converter: AWS::PaymentCryptographyData::OutgoingKeyMaterial, required: true

    # The key check value (KCV) algorithm used for calculating the KCV of
    # the derived key.
    member key_check_value_algorithm : (AWS::PaymentCryptographyData::KeyCheckValueAlgorithm | ::String), "KeyCheckValueAlgorithm", converter: AWS::PaymentCryptographyData::Converters::KeyCheckValueAlgorithm

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " incoming_key_material="
      io << "[REDACTED]"
      io << ", outgoing_key_material="
      @outgoing_key_material.inspect(io)
      io << ", key_check_value_algorithm="
      @key_check_value_algorithm.inspect(io)
      io << ">"
    end
  end

  class TranslateKeyMaterialResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The outgoing KEK wrapped TR31WrappedKeyBlock.
    member wrapped_key : AWS::PaymentCryptographyData::WrappedWorkingKey, "WrappedKey", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " wrapped_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TranslatePinDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the encryption key under which incoming PIN block data
    # is encrypted. This key type can be PEK, BDK, or DK (ZKA) key.
    #
    # For dynamic keys, it is the `keyARN` of KEK of the TR-31 wrapped PEK.
    # For ECDH, it is the `keyARN` of the asymmetric ECC key.
    member incoming_key_identifier : ::String, "IncomingKeyIdentifier", required: true

    # **Required.**
    # The `keyARN` of the encryption key for encrypting outgoing PIN block
    # data. This key type can be PEK, BDK, or DK (ZKA) key.
    #
    # For ECDH, it is the `keyARN` of the asymmetric ECC key.
    member outgoing_key_identifier : ::String, "OutgoingKeyIdentifier", required: true

    # **Required.**
    # The format of the incoming PIN block data for translation within
    # Amazon Web Services Payment Cryptography.
    member incoming_translation_attributes : AWS::PaymentCryptographyData::TranslationIsoFormats::Type, "IncomingTranslationAttributes", converter: AWS::PaymentCryptographyData::TranslationIsoFormats, required: true

    # **Required.**
    # The format of the outgoing PIN block data after translation by Amazon
    # Web Services Payment Cryptography.
    member outgoing_translation_attributes : AWS::PaymentCryptographyData::TranslationIsoFormats::Type, "OutgoingTranslationAttributes", converter: AWS::PaymentCryptographyData::TranslationIsoFormats, required: true

    # **Required.**
    # The encrypted PIN block data that Amazon Web Services Payment
    # Cryptography translates.
    member encrypted_pin_block : ::String, "EncryptedPinBlock", required: true

    # The attributes and values to use for incoming DUKPT encryption key for
    # PIN block translation.
    member incoming_dukpt_attributes : AWS::PaymentCryptographyData::DukptDerivationAttributes, "IncomingDukptAttributes"

    # The attributes and values to use for outgoing DUKPT encryption key
    # after PIN block translation.
    member outgoing_dukpt_attributes : AWS::PaymentCryptographyData::DukptDerivationAttributes, "OutgoingDukptAttributes"

    # The WrappedKeyBlock containing the encryption key under which incoming
    # PIN block data is encrypted.
    member incoming_wrapped_key : AWS::PaymentCryptographyData::WrappedKey, "IncomingWrappedKey"

    # The WrappedKeyBlock containing the encryption key for encrypting
    # outgoing PIN block data.
    member outgoing_wrapped_key : AWS::PaymentCryptographyData::WrappedKey, "OutgoingWrappedKey"

    # The attributes and values to use for incoming AS2805 encryption key
    # for PIN block translation.
    member incoming_as2805_attributes : AWS::PaymentCryptographyData::As2805PekDerivationAttributes, "IncomingAs2805Attributes"

    # The attributes and values to use for incoming DK (ZKA) key for PIN
    # block translation. These attributes are required when the incoming key
    # is a DK (ZKA) key, and you can't use them with any other incoming key.
    member incoming_zka_attributes : AWS::PaymentCryptographyData::IncomingZkaPekDerivationAttributes, "IncomingZkaAttributes"

    # The attributes and values to use for outgoing DK (ZKA) key after PIN
    # block translation. These attributes are optional, and you can use them
    # only when the outgoing key is a DK (ZKA) key.
    member outgoing_zka_attributes : AWS::PaymentCryptographyData::OutgoingZkaPekDerivationAttributes, "OutgoingZkaAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " incoming_key_identifier="
      @incoming_key_identifier.inspect(io)
      io << ", outgoing_key_identifier="
      @outgoing_key_identifier.inspect(io)
      io << ", incoming_translation_attributes="
      io << "[REDACTED]"
      io << ", outgoing_translation_attributes="
      io << "[REDACTED]"
      io << ", encrypted_pin_block="
      io << "[REDACTED]"
      io << ", incoming_dukpt_attributes="
      @incoming_dukpt_attributes.inspect(io)
      io << ", outgoing_dukpt_attributes="
      @outgoing_dukpt_attributes.inspect(io)
      io << ", incoming_wrapped_key="
      io << "[REDACTED]"
      io << ", outgoing_wrapped_key="
      io << "[REDACTED]"
      io << ", incoming_as2805_attributes="
      @incoming_as2805_attributes.inspect(io)
      io << ", incoming_zka_attributes="
      io << "[REDACTED]"
      io << ", outgoing_zka_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TranslatePinDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The outgoing encrypted PIN block data after translation.
    member pin_block : ::String, "PinBlock", required: true

    # **Required.**
    # The `keyARN` of the encryption key that Amazon Web Services Payment
    # Cryptography uses to encrypt outgoing PIN block data after
    # translation.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # This is the random value used to derive the outgoing PIN block session
    # key. Amazon Web Services Payment Cryptography returns it only when the
    # outgoing key is a DK (ZKA) key.
    member random_value : ::String, "RandomValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pin_block="
      io << "[REDACTED]"
      io << ", key_arn="
      @key_arn.inspect(io)
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", random_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required for translation between ISO9564 PIN block
  # formats 0,1,3,4.
  module TranslationIsoFormats
    module Readers
      define_variant_readers(
        {as_iso_format0, Variants::IsoFormat0, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034},
        {as_iso_format1, Variants::IsoFormat1, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat1},
        {as_iso_format3, Variants::IsoFormat3, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034},
        {as_iso_format4, Variants::IsoFormat4, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034},
        {as_as2805_format0, Variants::As2805Format0, AWS::PaymentCryptographyData::TranslationPinDataAs2805Format0},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Parameters that are required for ISO9564 PIN format 0 translation.
      class IsoFormat0
        getter value : AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034

        def initialize(@value : AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034)
        end

        include Readers
        override_variant_reader(as_iso_format0, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required for ISO9564 PIN format 1 translation.
      class IsoFormat1
        getter value : AWS::PaymentCryptographyData::TranslationPinDataIsoFormat1

        def initialize(@value : AWS::PaymentCryptographyData::TranslationPinDataIsoFormat1)
        end

        include Readers
        override_variant_reader(as_iso_format1, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat1)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::TranslationPinDataIsoFormat1.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required for ISO9564 PIN format 3 translation.
      class IsoFormat3
        getter value : AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034

        def initialize(@value : AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034)
        end

        include Readers
        override_variant_reader(as_iso_format3, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required for ISO9564 PIN format 4 translation.
      class IsoFormat4
        getter value : AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034

        def initialize(@value : AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034)
        end

        include Readers
        override_variant_reader(as_iso_format4, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Parameters that are required for AS2805 PIN format 0 translation.
      class As2805Format0
        getter value : AWS::PaymentCryptographyData::TranslationPinDataAs2805Format0

        def initialize(@value : AWS::PaymentCryptographyData::TranslationPinDataAs2805Format0)
        end

        include Readers
        override_variant_reader(as_as2805_format0, AWS::PaymentCryptographyData::TranslationPinDataAs2805Format0)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::TranslationPinDataAs2805Format0.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::IsoFormat0 | Variants::IsoFormat1 | Variants::IsoFormat3 | Variants::IsoFormat4 | Variants::As2805Format0 | Unknown

    define_variant_factories(
      {iso_format0, IsoFormat0, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034},
      {iso_format1, IsoFormat1, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat1},
      {iso_format3, IsoFormat3, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034},
      {iso_format4, IsoFormat4, AWS::PaymentCryptographyData::TranslationPinDataIsoFormat034},
      {as2805_format0, As2805Format0, AWS::PaymentCryptographyData::TranslationPinDataAs2805Format0},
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
                 when "IsoFormat0"    then Variants::IsoFormat0.new(pull)
                 when "IsoFormat1"    then Variants::IsoFormat1.new(pull)
                 when "IsoFormat3"    then Variants::IsoFormat3.new(pull)
                 when "IsoFormat4"    then Variants::IsoFormat4.new(pull)
                 when "As2805Format0" then Variants::As2805Format0.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TranslationIsoFormats",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TranslationIsoFormats",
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
              in Variants::IsoFormat0    then "IsoFormat0"
              in Variants::IsoFormat1    then "IsoFormat1"
              in Variants::IsoFormat3    then "IsoFormat3"
              in Variants::IsoFormat4    then "IsoFormat4"
              in Variants::As2805Format0 then "As2805Format0"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::TranslationIsoFormats::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::TranslationIsoFormats.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::TranslationIsoFormats.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::TranslationIsoFormats.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::TranslationIsoFormats.to_json(__v, json) } }
        end
      end
    end
  end

  # Parameters that are required for translation between AS2805 PIN format 0
  # translation.
  class TranslationPinDataAs2805Format0
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder. A PAN is a unique
    # identifier for a payment credit or debit card and associates the card
    # to a specific account holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " primary_account_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required for translation between ISO9564 PIN format
  # 0,3,4 translation.
  class TranslationPinDataIsoFormat034
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder. A PAN is a unique
    # identifier for a payment credit or debit card and associates the card
    # to a specific account holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " primary_account_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required for ISO9564 PIN format 1 translation.
  class TranslationPinDataIsoFormat1
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The request was denied due to an invalid request error.
    member field_list : ::Array(AWS::PaymentCryptographyData::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request was denied due to an invalid request error.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The request was denied due to an invalid request error.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The request was denied due to an invalid request error.
    member path : ::String, "path", required: true

    # **Required.**
    # The request was denied due to an invalid request error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  struct VerificationFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason for the exception.
    member reason : (AWS::PaymentCryptographyData::VerificationFailedReason | ::String), "Reason", converter: AWS::PaymentCryptographyData::Converters::VerificationFailedReason

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # This request failed verification.
  class VerificationFailedException < ServiceError
    json_error VerificationFailedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::VerificationFailedReason, VerificationFailedReason,
    {InvalidMac, "INVALID_MAC", ""},
    {InvalidPin, "INVALID_PIN", ""},
    {InvalidValidationData, "INVALID_VALIDATION_DATA", ""},
    {InvalidAuthRequestCryptogram, "INVALID_AUTH_REQUEST_CRYPTOGRAM", ""},
  )

  class VerifyAuthRequestCryptogramRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the major encryption key that Amazon Web Services
    # Payment Cryptography uses for ARQC verification.
    member key_identifier : ::String, "KeyIdentifier", required: true

    # **Required.**
    # The transaction data that Amazon Web Services Payment Cryptography
    # uses for ARQC verification. The same transaction is used for ARQC
    # generation outside of Amazon Web Services Payment Cryptography.
    member transaction_data : ::String, "TransactionData", required: true

    # **Required.**
    # The auth request cryptogram imported into Amazon Web Services Payment
    # Cryptography for ARQC verification using a major encryption key and
    # transaction data.
    member auth_request_cryptogram : ::String, "AuthRequestCryptogram", required: true

    # **Required.**
    # The method to use when deriving the major encryption key for ARQC
    # verification within Amazon Web Services Payment Cryptography. The same
    # key derivation mode was used for ARQC generation outside of Amazon Web
    # Services Payment Cryptography.
    member major_key_derivation_mode : (AWS::PaymentCryptographyData::MajorKeyDerivationMode | ::String), "MajorKeyDerivationMode", converter: AWS::PaymentCryptographyData::Converters::MajorKeyDerivationMode, required: true

    # **Required.**
    # The attributes and values to use for deriving a session key for ARQC
    # verification within Amazon Web Services Payment Cryptography. The same
    # attributes were used for ARQC generation outside of Amazon Web
    # Services Payment Cryptography.
    member session_key_derivation_attributes : AWS::PaymentCryptographyData::SessionKeyDerivation::Type, "SessionKeyDerivationAttributes", converter: AWS::PaymentCryptographyData::SessionKeyDerivation, required: true

    # The attributes and values for auth request cryptogram verification.
    # These parameters are required in case using ARPC Method 1 or Method 2
    # for ARQC verification.
    member auth_response_attributes : AWS::PaymentCryptographyData::CryptogramAuthResponse::Type, "AuthResponseAttributes", converter: AWS::PaymentCryptographyData::CryptogramAuthResponse

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_identifier="
      @key_identifier.inspect(io)
      io << ", transaction_data="
      io << "[REDACTED]"
      io << ", auth_request_cryptogram="
      io << "[REDACTED]"
      io << ", major_key_derivation_mode="
      @major_key_derivation_mode.inspect(io)
      io << ", session_key_derivation_attributes="
      io << "[REDACTED]"
      io << ", auth_response_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class VerifyAuthRequestCryptogramResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the major encryption key that Amazon Web Services
    # Payment Cryptography uses for ARQC verification.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # The result for ARQC verification or ARPC generation within Amazon Web
    # Services Payment Cryptography.
    member auth_response_value : ::String, "AuthResponseValue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_arn="
      @key_arn.inspect(io)
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", auth_response_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class VerifyCardValidationDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the CVK encryption key that Amazon Web Services
    # Payment Cryptography uses to verify card data.
    member key_identifier : ::String, "KeyIdentifier", required: true

    # **Required.**
    # The Primary Account Number (PAN), a unique identifier for a payment
    # credit or debit card that associates the card with a specific account
    # holder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # The algorithm to use for verification of card data within Amazon Web
    # Services Payment Cryptography.
    member verification_attributes : AWS::PaymentCryptographyData::CardVerificationAttributes::Type, "VerificationAttributes", converter: AWS::PaymentCryptographyData::CardVerificationAttributes, required: true

    # **Required.**
    # The CVV or CSC value for use for card data verification within Amazon
    # Web Services Payment Cryptography.
    member validation_data : ::String, "ValidationData", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_identifier="
      @key_identifier.inspect(io)
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", verification_attributes="
      io << "[REDACTED]"
      io << ", validation_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class VerifyCardValidationDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the CVK encryption key that Amazon Web Services
    # Payment Cryptography uses to verify CVV or CSC.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member key_check_value : ::String, "KeyCheckValue", required: true

    define_shape_methods
  end

  class VerifyMacRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the encryption key that Amazon Web Services Payment
    # Cryptography uses to verify MAC data.
    member key_identifier : ::String, "KeyIdentifier", required: true

    # **Required.**
    # The data on for which MAC is under verification. This value must be
    # hexBinary.
    member message_data : ::String, "MessageData", required: true

    # **Required.**
    # The MAC being verified.
    member mac : ::String, "Mac", required: true

    # **Required.**
    # The attributes and data values to use for MAC verification within
    # Amazon Web Services Payment Cryptography.
    member verification_attributes : AWS::PaymentCryptographyData::MacAttributes::Type, "VerificationAttributes", converter: AWS::PaymentCryptographyData::MacAttributes, required: true

    # The length of the MAC. The unit and valid values depend on the MAC
    # algorithm:
    #
    # - `ISO9797_ALGORITHM1`, `ISO9797_ALGORITHM3`, and `CMAC` with a TDES
    #   key: 8 or 16 hexadecimal characters.
    # - `CMAC` with an AES key: 8, 16, or 32 hexadecimal characters.
    # - `AS2805_4_1`: 8 hexadecimal characters.
    # - `DukptCmac`, `DukptIso9797Algorithm1`, and `DukptIso9797Algorithm3`:
    #   TDES working key: 8 or 16 hexadecimal characters.
    # - AES working key: 8, 16, or 32 hexadecimal characters.
    #
    # `EmvMac`: 4 or 8 bytes.
    #
    # `ZkaVerify`: 8 or 16 hexadecimal characters.
    #
    # HMAC: this value is currently ignored. `Mac` must be the full output
    # of the hash algorithm: 56, 64, 96, or 128 hexadecimal characters for
    # SHA-224, SHA-256, SHA-384, or SHA-512.
    #
    # For `ISO9797_ALGORITHM1`, `ISO9797_ALGORITHM3`, `CMAC`, and
    # `ZkaVerify`, the number of hexadecimal characters in `Mac` must equal
    # this value.
    member mac_length : ::Int32, "MacLength"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key_identifier="
      @key_identifier.inspect(io)
      io << ", message_data="
      io << "[REDACTED]"
      io << ", mac="
      io << "[REDACTED]"
      io << ", verification_attributes="
      io << "[REDACTED]"
      io << ", mac_length="
      @mac_length.inspect(io)
      io << ">"
    end
  end

  class VerifyMacResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the encryption key that Amazon Web Services Payment
    # Cryptography uses for MAC verification.
    member key_arn : ::String, "KeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member key_check_value : ::String, "KeyCheckValue", required: true

    define_shape_methods
  end

  class VerifyPinDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The `keyARN` of the PIN verification key. For VISA PVV and IBM3624
    # methods, this is a PIN Verification Key (PVK). For the stored PIN
    # block comparison method (`StoredPinBlock`), this is a PIN Encryption
    # Key (PEK) that corresponds to the stored encrypted PIN block.
    member verification_key_identifier : ::String, "VerificationKeyIdentifier", required: true

    # **Required.**
    # The `keyARN` of the encryption key under which the PIN block data is
    # encrypted. This key type can be PEK or BDK. For the `StoredPinBlock`
    # verification method, the key under which the PIN block is encrypted
    # must be a PEK.
    member encryption_key_identifier : ::String, "EncryptionKeyIdentifier", required: true

    # **Required.**
    # The attributes and values for PIN data verification.
    member verification_attributes : AWS::PaymentCryptographyData::PinVerificationAttributes::Type, "VerificationAttributes", converter: AWS::PaymentCryptographyData::PinVerificationAttributes, required: true

    # **Required.**
    # The encrypted PIN block data that Amazon Web Services Payment
    # Cryptography verifies.
    member encrypted_pin_block : ::String, "EncryptedPinBlock", required: true

    # The Primary Account Number (PAN), a unique identifier for a payment
    # credit or debit card that associates the card with a specific account
    # holder.
    #
    # For the PAN field of `ISO_FORMAT_0` and `ISO_FORMAT_3` PIN blocks,
    # Amazon Web Services Payment Cryptography assumes that a PAN of exactly
    # 12 digits does not include a check digit, and uses all 12 digits.
    # `ISO_FORMAT_4` PIN blocks use the full PAN.
    #
    # To use the `StoredPinBlock` verification method, you must specify the
    # PAN. Specify the card's full PAN, without truncating or padding it. If
    # the PAN is 12 digits, see the `PinBlockFormat` member of
    # `StoredPinBlockVerification` for how to build the PIN blocks.
    member primary_account_number : ::String, "PrimaryAccountNumber"

    # **Required.**
    # The PIN encoding format for pin data generation as specified in ISO
    # 9564. Amazon Web Services Payment Cryptography supports
    # `ISO_FORMAT_0`, `ISO_FORMAT_3`, and `ISO_FORMAT_4`.
    #
    # The `ISO_FORMAT_0` PIN block format is equivalent to the ANSI X9.8,
    # VISA-1, and ECI-1 PIN block formats. It is similar to a VISA-4 PIN
    # block format. It supports a PIN from 4 to 12 digits in length.
    #
    # The `ISO_FORMAT_3` PIN block format is the same as `ISO_FORMAT_0`
    # except that the fill digits are random values from 10 to 15.
    #
    # The `ISO_FORMAT_4` PIN block format is the AES PIN block format, so
    # the key that encrypts it must be an AES key.
    #
    # For the `StoredPinBlock` verification method, this format can differ
    # from the format of the stored PIN block.
    member pin_block_format : (AWS::PaymentCryptographyData::PinBlockFormatForPinData | ::String), "PinBlockFormat", converter: AWS::PaymentCryptographyData::Converters::PinBlockFormatForPinData, required: true

    # The length of PIN being verified. This value can be from 4 to 12
    # digits. If you do not specify this parameter, the entire PIN length
    # that is protected by the offset value is validated. The
    # `StoredPinBlock` verification method doesn't use this parameter and
    # always compares the whole PIN.
    #
    # **Important:**
    #
    # If you want to validate only a part of the PIN, use the
    # `PinDataLength` parameter. For example, if `PinDataLength` is set to 4
    # but the actual PIN is 6 digits, only the rightmost 4 digits are
    # validated and 2 digits are not checked. You might do this
    # intentionally if the cardholder PIN is 6 digits but the incoming PIN
    # is only 4 digits, such as when the incoming network or merchant only
    # supports a 4-digit PIN.
    member pin_data_length : ::Int32, "PinDataLength"

    # The attributes and values for the DUKPT encrypted PIN block data.
    member dukpt_attributes : AWS::PaymentCryptographyData::DukptAttributes, "DukptAttributes"

    member encryption_wrapped_key : AWS::PaymentCryptographyData::WrappedKey, "EncryptionWrappedKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " verification_key_identifier="
      @verification_key_identifier.inspect(io)
      io << ", encryption_key_identifier="
      @encryption_key_identifier.inspect(io)
      io << ", verification_attributes="
      io << "[REDACTED]"
      io << ", encrypted_pin_block="
      io << "[REDACTED]"
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", pin_block_format="
      @pin_block_format.inspect(io)
      io << ", pin_data_length="
      @pin_data_length.inspect(io)
      io << ", dukpt_attributes="
      @dukpt_attributes.inspect(io)
      io << ", encryption_wrapped_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class VerifyPinDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyARN` of the PIN encryption key that Amazon Web Services
    # Payment Cryptography uses for PIN or PIN Offset verification.
    member verification_key_arn : ::String, "VerificationKeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member verification_key_check_value : ::String, "VerificationKeyCheckValue", required: true

    # **Required.**
    # The `keyARN` of the PEK that Amazon Web Services Payment Cryptography
    # uses for encrypted pin block generation.
    member encryption_key_arn : ::String, "EncryptionKeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the encryption key. The KCV is used to
    # check if all parties holding a given key have the same key or to
    # detect that a key has changed.
    #
    # Amazon Web Services Payment Cryptography computes the KCV according to
    # the CMAC specification.
    member encryption_key_check_value : ::String, "EncryptionKeyCheckValue", required: true

    define_shape_methods
  end

  # The attributes values used for Amex and Visa derivation methods.
  class VisaAmexDerivationOutputs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `keyArn` of the issuer master key for cryptogram (IMK-AC) used by
    # the operation.
    member authorization_request_key_arn : ::String, "AuthorizationRequestKeyArn", required: true

    # **Required.**
    # The key check value (KCV) of the issuer master key for cryptogram
    # (IMK-AC) used by the operation.
    member authorization_request_key_check_value : ::String, "AuthorizationRequestKeyCheckValue", required: true

    # The `keyArn` of the current PIN PEK.
    member current_pin_pek_arn : ::String, "CurrentPinPekArn"

    # The key check value (KCV) of the current PIN PEK.
    member current_pin_pek_key_check_value : ::String, "CurrentPinPekKeyCheckValue"

    define_shape_methods
  end

  # Parameters to derive the confidentiality and integrity keys for a Visa
  # payment card.
  class VisaAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The method to use when deriving the master key for the payment card.
    member major_key_derivation_mode : (AWS::PaymentCryptographyData::MajorKeyDerivationMode | ::String), "MajorKeyDerivationMode", converter: AWS::PaymentCryptographyData::Converters::MajorKeyDerivationMode, required: true

    # **Required.**
    # The Primary Account Number (PAN) of the cardholder.
    member primary_account_number : ::String, "PrimaryAccountNumber", required: true

    # **Required.**
    # A number that identifies and differentiates payment cards with the
    # same Primary Account Number (PAN). Typically 00 is used, if no value
    # is provided by the terminal.
    member pan_sequence_number : ::String, "PanSequenceNumber", required: true

    # **Required.**
    # The transaction counter of the current transaction that is provided by
    # the terminal during transaction processing.
    member application_transaction_counter : ::String, "ApplicationTransactionCounter", required: true

    # **Required.**
    # The `keyArn` of the issuer master key for cryptogram (IMK-AC) for the
    # payment card.
    member authorization_request_key_identifier : ::String, "AuthorizationRequestKeyIdentifier", required: true

    # The encrypted pinblock of the old pin stored on the chip card.
    member current_pin_attributes : AWS::PaymentCryptographyData::CurrentPinAttributes, "CurrentPinAttributes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " major_key_derivation_mode="
      @major_key_derivation_mode.inspect(io)
      io << ", primary_account_number="
      io << "[REDACTED]"
      io << ", pan_sequence_number="
      @pan_sequence_number.inspect(io)
      io << ", application_transaction_counter="
      @application_transaction_counter.inspect(io)
      io << ", authorization_request_key_identifier="
      @authorization_request_key_identifier.inspect(io)
      io << ", current_pin_attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required to generate or verify Visa PIN.
  class VisaPin
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value for PIN verification index. It is used in the Visa PIN
    # algorithm to calculate the PVV (PIN Verification Value).
    member pin_verification_key_index : ::Int32, "PinVerificationKeyIndex", required: true

    define_shape_methods
  end

  # Parameters that are required to generate or verify Visa PIN.
  class VisaPinVerification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value for PIN verification index. It is used in the Visa PIN
    # algorithm to calculate the PVV (PIN Verification Value).
    member pin_verification_key_index : ::Int32, "PinVerificationKeyIndex", required: true

    # **Required.**
    # Parameters that are required to generate or verify Visa PVV (PIN
    # Verification Value).
    member verification_value : ::String, "VerificationValue", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pin_verification_key_index="
      @pin_verification_key_index.inspect(io)
      io << ", verification_value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required to generate or verify Visa PVV (PIN
  # Verification Value).
  class VisaPinVerificationValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The encrypted PIN block data to verify.
    member encrypted_pin_block : ::String, "EncryptedPinBlock", required: true

    # **Required.**
    # The value for PIN verification index. It is used in the Visa PIN
    # algorithm to calculate the PVV (PIN Verification Value).
    member pin_verification_key_index : ::Int32, "PinVerificationKeyIndex", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " encrypted_pin_block="
      io << "[REDACTED]"
      io << ", pin_verification_key_index="
      @pin_verification_key_index.inspect(io)
      io << ">"
    end
  end

  # Parameter information of a WrappedKeyBlock for encryption key exchange.
  class WrappedKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Parameter information of a WrappedKeyBlock for encryption key
    # exchange.
    member wrapped_key_material : AWS::PaymentCryptographyData::WrappedKeyMaterial::Type, "WrappedKeyMaterial", converter: AWS::PaymentCryptographyData::WrappedKeyMaterial, required: true

    # The algorithm that Amazon Web Services Payment Cryptography uses to
    # calculate the key check value (KCV). It is used to validate the key
    # integrity.
    #
    # For TDES keys, the KCV is computed by encrypting 8 bytes, each with
    # value of zero, with the key to be checked and retaining the 3 highest
    # order bytes of the encrypted result. For AES keys, the KCV is computed
    # using a CMAC algorithm where the input data is 16 bytes of zero and
    # retaining the 3 highest order bytes of the encrypted result.
    member key_check_value_algorithm : (AWS::PaymentCryptographyData::KeyCheckValueAlgorithm | ::String), "KeyCheckValueAlgorithm", converter: AWS::PaymentCryptographyData::Converters::KeyCheckValueAlgorithm

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " wrapped_key_material="
      io << "[REDACTED]"
      io << ", key_check_value_algorithm="
      @key_check_value_algorithm.inspect(io)
      io << ">"
    end
  end

  # Parameter information of a WrappedKeyBlock for encryption key exchange.
  module WrappedKeyMaterial
    module Readers
      define_variant_readers(
        {as_tr31_key_block, Variants::Tr31KeyBlock, ::String},
        {as_diffie_hellman_symmetric_key, Variants::DiffieHellmanSymmetricKey, AWS::PaymentCryptographyData::EcdhDerivationAttributes},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The TR-31 wrapped key block.
      class Tr31KeyBlock
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_tr31_key_block, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The parameter information for deriving a ECDH shared key.
      class DiffieHellmanSymmetricKey
        getter value : AWS::PaymentCryptographyData::EcdhDerivationAttributes

        def initialize(@value : AWS::PaymentCryptographyData::EcdhDerivationAttributes)
        end

        include Readers
        override_variant_reader(as_diffie_hellman_symmetric_key, AWS::PaymentCryptographyData::EcdhDerivationAttributes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PaymentCryptographyData::EcdhDerivationAttributes.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Tr31KeyBlock | Variants::DiffieHellmanSymmetricKey | Unknown

    define_variant_factories(
      {tr31_key_block, Tr31KeyBlock, ::String},
      {diffie_hellman_symmetric_key, DiffieHellmanSymmetricKey, AWS::PaymentCryptographyData::EcdhDerivationAttributes},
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
                 when "Tr31KeyBlock"              then Variants::Tr31KeyBlock.new(pull)
                 when "DiffieHellmanSymmetricKey" then Variants::DiffieHellmanSymmetricKey.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WrappedKeyMaterial",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WrappedKeyMaterial",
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
              in Variants::Tr31KeyBlock              then "Tr31KeyBlock"
              in Variants::DiffieHellmanSymmetricKey then "DiffieHellmanSymmetricKey"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PaymentCryptographyData::WrappedKeyMaterial::Unknown"))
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
        pull.read_array { arr << ::AWS::PaymentCryptographyData::WrappedKeyMaterial.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PaymentCryptographyData::WrappedKeyMaterial.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PaymentCryptographyData::WrappedKeyMaterial.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PaymentCryptographyData::WrappedKeyMaterial.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::WrappedKeyMaterialFormat, WrappedKeyMaterialFormat,
    {KeyCryptogram, "KEY_CRYPTOGRAM", ""},
    {Tr31KeyBlock, "TR31_KEY_BLOCK", ""},
    {Tr34KeyBlock, "TR34_KEY_BLOCK", ""},
  )

  # The parameter information of the outgoing wrapped key block.
  class WrappedWorkingKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The wrapped key block of the outgoing transaction key.
    member wrapped_key_material : ::String, "WrappedKeyMaterial", required: true

    # **Required.**
    # The key check value (KCV) of the key contained within the outgoing
    # TR31WrappedKeyBlock.
    #
    # The KCV is used to check if all parties holding a given key have the
    # same key or to detect that a key has changed. For more information on
    # KCV, see
    # [KCV](https://docs.aws.amazon.com/payment-cryptography/latest/userguide/terminology.html#terms.kcv)
    # in the *Amazon Web Services Payment Cryptography User Guide*.
    member key_check_value : ::String, "KeyCheckValue", required: true

    # **Required.**
    # The key block format of the wrapped key.
    member wrapped_key_material_format : (AWS::PaymentCryptographyData::WrappedKeyMaterialFormat | ::String), "WrappedKeyMaterialFormat", converter: AWS::PaymentCryptographyData::Converters::WrappedKeyMaterialFormat, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " wrapped_key_material="
      io << "[REDACTED]"
      io << ", key_check_value="
      @key_check_value.inspect(io)
      io << ", wrapped_key_material_format="
      @wrapped_key_material_format.inspect(io)
      io << ">"
    end
  end

  # Parameters that are required to decrypt ciphertext using a DK (ZKA) key.
  class ZkaDecryptAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The block cipher method to use for decryption.
    member mode : (AWS::PaymentCryptographyData::ZkaEncryptionMode | ::String), "Mode", converter: AWS::PaymentCryptographyData::Converters::ZkaEncryptionMode, required: true

    # **Required.**
    # The random value that you receive from the encrypting party to derive
    # the data session key.
    member random_value : ::String, "RandomValue", required: true

    # An input used to provide the initial state. This value must be 16
    # hexadecimal characters. If no value is provided, Amazon Web Services
    # Payment Cryptography defaults it to zero.
    member initialization_vector : ::String, "InitializationVector"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mode="
      @mode.inspect(io)
      io << ", random_value="
      io << "[REDACTED]"
      io << ", initialization_vector="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Parameters that are required to encrypt plaintext data using a DK (ZKA)
  # key.
  class ZkaEncryptAttributes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The block cipher method to use for encryption.
    member mode : (AWS::PaymentCryptographyData::ZkaEncryptionMode | ::String), "Mode", converter: AWS::PaymentCryptographyData::Converters::ZkaEncryptionMode, required: true

    # The random value to derive the data session key. If no value is
    # provided, Amazon Web Services Payment Cryptography generates one and
    # returns it in the response.
    member random_value : ::String, "RandomValue"

    # An input used to provide the initial state. This value must be 16
    # hexadecimal characters. If no value is provided, Amazon Web Services
    # Payment Cryptography defaults it to zero.
    member initialization_vector : ::String, "InitializationVector"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " mode="
      @mode.inspect(io)
      io << ", random_value="
      io << "[REDACTED]"
      io << ", initialization_vector="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::ZkaEncryptionMode, ZkaEncryptionMode,
    {Cbc, "CBC", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PaymentCryptographyData::ZkaMacAlgorithm, ZkaMacAlgorithm,
    {Iso9797Algorithm3, "ISO9797_ALGORITHM3", ""},
  )
end
