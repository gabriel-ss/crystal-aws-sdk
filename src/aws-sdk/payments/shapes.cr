require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Payments
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The reason that access was denied. The following values are valid:
    #
    # - `NOT_AUTHORIZED` – Your IAM policies don't allow this action.
    # - `INVALID_ACCOUNT_STATE` – Your Amazon Web Services account isn't
    #   in a state that allows this action, for example because registration
    #   isn't complete or the account is suspended.
    # - `OTHER` – Access was denied for another reason.
    member reason : (AWS::Payments::AccessDeniedExceptionReason | ::String), "reason", converter: AWS::Payments::Converters::AccessDeniedExceptionReason

    define_shape_methods
  end

  # The request is denied because you don't have sufficient access to
  # perform this operation. Verify that you have the required permissions
  # and try again. This error is also returned, instead of
  # `ResourceNotFoundException`, when you aren't authorized for the
  # resource, so the response doesn't reveal whether the resource exists.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::AccessDeniedExceptionReason, AccessDeniedExceptionReason,
    {NotAuthorized, "NOT_AUTHORIZED", ""},
    {InvalidAccountState, "INVALID_ACCOUNT_STATE", ""},
    {Other, "OTHER", ""},
  )

  # An amount of the balance that `GetAccountBalance` returns: the total for
  # one merchant of record in one currency.
  class AccountBalance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount, in the currency that the records making up this balance
    # were issued in.
    member amount : AWS::Payments::CurrencyAmount, "amount", required: true

    # **Required.**
    # The merchant of record that issued the invoices or credit memos that
    # make up this amount.
    member merchant_of_record : ::String, "merchantOfRecord", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::BalanceType, BalanceType,
    {InvoicesDue, "INVOICES_DUE", ""},
    {InvoicesPastDue, "INVOICES_PAST_DUE", ""},
    {OutstandingCreditMemos, "OUTSTANDING_CREDIT_MEMOS", ""},
  )

  # How much of the record's `amount` is outstanding, processing, settled,
  # and canceled. The four balances add up to `amount`. Each balance is in
  # the currency of `amount`, and a balance with nothing in it is 0.
  class Balances
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The part of the amount that isn't settled and has no settlement in
    # progress. For an invoice, this is what remains to pay. For a credit
    # memo, this is the credit that isn't yet applied. This balance doesn't
    # include `processing`.
    member outstanding : AWS::Payments::CurrencyAmount, "outstanding", required: true

    # **Required.**
    # The part of the amount with a settlement in progress, for example a
    # payment that's submitted but not yet confirmed. It moves to `settled`
    # when the settlement completes, and back to `outstanding` when the
    # settlement fails. This balance is more than 0 only when the `status`
    # is `PROCESSING`.
    member processing : AWS::Payments::CurrencyAmount, "processing", required: true

    # **Required.**
    # The part of the amount that is settled. For an invoice, this is the
    # amount paid or covered by credit memos. For a credit memo, this is the
    # amount applied to invoices. This balance is 0 when nothing is settled
    # yet.
    member settled : AWS::Payments::CurrencyAmount, "settled", required: true

    # **Required.**
    # The part of the amount that was canceled and isn't settled, for
    # example when an invoice is voided. When a partly settled record is
    # canceled, it keeps its `settled` balance, and the rest of the amount
    # moves to `canceled`. This balance is more than 0 only when the
    # `status` is `CANCELED`.
    member canceled : AWS::Payments::CurrencyAmount, "canceled", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::BankAccountType, BankAccountType,
    {Checking, "CHECKING", ""},
    {Savings, "SAVINGS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Payments::BatchErrorCode, BatchErrorCode,
    {NotFound, "NOT_FOUND", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  class BatchGetFinancialRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The keys of the financial records to retrieve. Each key is either the
    # record's ID or its invoice ID.
    member keys : ::Array(AWS::Payments::FinancialRecordKey::Type), "keys", converter: AWS::Payments::FinancialRecordKey::JSONArrayConverter, required: true

    define_shape_methods
  end

  class BatchGetFinancialRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The financial records that the operation retrieved, in no particular
    # order. This list contains fewer records than you requested when
    # `errors` names one or more keys.
    member financial_records : ::Array(AWS::Payments::FinancialRecord), "financialRecords", required: true

    # **Required.**
    # The errors for the records that the operation couldn't retrieve, one
    # for each record, with the key as you requested it and the reason. This
    # list is empty when the operation retrieved every record.
    member errors : ::Array(AWS::Payments::FinancialRecordError), "errors", required: true

    define_shape_methods
  end

  # A billing period, as a half-open date range: `startDate` is inclusive
  # and `endDate` is exclusive. Both members are calendar dates, carried as
  # the timestamp of 00:00:00 UTC on that day.
  class BillingPeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The first day of the billing period, inclusive, as the timestamp of
    # 00:00:00 UTC on that day.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The day after the last day of the billing period, exclusive, as the
    # timestamp of 00:00:00 UTC on that day. A calendar month runs from the
    # first of the month to the first of the next month.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The Amazon Web Services business unit that issued a financial record. A
  # business unit has two parts: the merchant of record, which is the Amazon
  # Web Services entity that issued the record, and the line of business
  # within that entity.
  class BusinessUnit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Web Services entity that issued the invoice and collects
    # payment for it, such as `Amazon Web Services, Inc.` or `Amazon Web
    # Services EMEA SARL`. This is the invoicing entity shown in the Amazon
    # Web Services Billing and Cost Management console. For Amazon Web
    # Services Marketplace purchases, it can differ from the seller of
    # record.
    member merchant_of_record : ::String, "merchantOfRecord", required: true

    # The line of business within the merchant of record that issued the
    # record. This member is absent when the line of business isn't known
    # for the record. The following values are valid:
    #
    # - `AWS_CLOUD_SERVICES` – Your usage of Amazon Web Services services.
    # - `PROSERVE_MARKETING_AND_TRAINING` – Amazon Web Services
    #   Professional Services, marketing, and training: consulting, events,
    #   and training that Amazon Web Services sells.
    # - `AWS_MARKETPLACE` – Products that you bought from sellers in
    #   Amazon Web Services Marketplace.
    member line_of_business : (AWS::Payments::LineOfBusiness | ::String), "lineOfBusiness", converter: AWS::Payments::Converters::LineOfBusiness

    define_shape_methods
  end

  # The details of a card payment instrument.
  class Card
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The last four digits of the card number.
    member last4 : ::String, "last4", required: true

    # The network the card runs on.
    member brand : (AWS::Payments::CardBrand | ::String), "brand", converter: AWS::Payments::Converters::CardBrand

    # The calendar month that the card expires in.
    member expiration_month : ::Int32, "expirationMonth"

    # The calendar year that the card expires in.
    member expiration_year : ::Int32, "expirationYear"

    # Whether the card is a credit card or a debit card.
    member card_type : (AWS::Payments::CardType | ::String), "cardType", converter: AWS::Payments::Converters::CardType

    # The bank that issued the card.
    member issuing_bank : ::String, "issuingBank"

    # The country of the bank that issued the card.
    member issuer_country : ::String, "issuerCountry"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " last4="
      io << "[REDACTED]"
      io << ", brand="
      @brand.inspect(io)
      io << ", expiration_month="
      io << "[REDACTED]"
      io << ", expiration_year="
      io << "[REDACTED]"
      io << ", card_type="
      @card_type.inspect(io)
      io << ", issuing_bank="
      @issuing_bank.inspect(io)
      io << ", issuer_country="
      @issuer_country.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::CardBrand, CardBrand,
    {Visa, "VISA", ""},
    {Mastercard, "MASTERCARD", ""},
    {Amex, "AMEX", ""},
    {Discover, "DISCOVER", ""},
    {Jcb, "JCB", ""},
    {Rupay, "RUPAY", ""},
    {ChinaUnionpay, "CHINA_UNIONPAY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Payments::CardType, CardType,
    {Credit, "CREDIT", ""},
    {Debit, "DEBIT", ""},
  )

  # The details of a China bank redirect instrument. A retail instrument is
  # registered with one bank and carries that bank's code. A corporate
  # instrument isn't registered with a bank.
  class CnBankRedirect
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code of the bank that the instrument is registered with. This
    # member is present only for retail instruments.
    member bank_code : ::String, "bankCode"

    define_shape_methods
  end

  # The details of a credit memo: the invoice ID that Amazon Web Services
  # Invoicing issued for it and the billing period that it applies to.
  class CreditMemoDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The invoice ID that Amazon Web Services Invoicing issued for the
    # credit memo: the document number printed on it, shown in the Amazon
    # Web Services Billing and Cost Management console and returned by the
    # Amazon Web Services Invoicing API as `InvoiceId`. `GetFinancialRecord`
    # and `BatchGetFinancialRecord` also accept it, as `invoiceIdentifier`.
    member invoice_id : ::String, "invoiceId", required: true

    # **Required.**
    # The billing period the credit memo applies to: the period of the usage
    # it credits.
    member billing_period : AWS::Payments::BillingPeriod, "billingPeriod", required: true

    define_shape_methods
  end

  # A monetary amount expressed as a decimal string in the currency's
  # standard unit.
  class CurrencyAmount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The amount, as a decimal string, such as `10.99`. The number of
    # decimal places can differ between amounts, for example `0.0` and
    # `1000.24`.
    member value : ::String, "value", required: true

    # **Required.**
    # The ISO 4217 currency code for the amount (for example, `USD`).
    member currency : ::String, "currency", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::DueStatus, DueStatus,
    {Due, "DUE", ""},
    {PastDue, "PAST_DUE", ""},
  )

  # An invoice or a credit memo on your account, with the details that are
  # specific to its type.
  class FinancialRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID that Amazon Web Services Payments issued for the record, such
    # as `INV-5364-6253-7364-1342`. To retrieve the record again, pass this
    # value to `GetFinancialRecord` or `BatchGetFinancialRecord` as
    # `identifier`.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the financial record. The populated member of `details`
    # matches this type. The following values are valid:
    #
    # - `INVOICE` – An invoice: a bill from Amazon Web Services. Payments
    #   and credit memos applied to the invoice settle it.
    # - `CREDIT_MEMO` – A credit memo: a credit issued to your account,
    #   for example for a billing correction or a service credit. Applying
    #   it to one or more invoices settles it.
    member type_ : (AWS::Payments::FinancialRecordType | ::String), "type", converter: AWS::Payments::Converters::FinancialRecordType, required: true

    # **Required.**
    # The Amazon Web Services business unit that issued the record: its
    # merchant of record and its line of business.
    member business_unit : AWS::Payments::BusinessUnit, "businessUnit", required: true

    # **Required.**
    # The total amount of the financial record, in the currency that the
    # record was issued in. The amount doesn't change as the record is
    # settled. `balances` shows how much of it is in each settlement state.
    member amount : AWS::Payments::CurrencyAmount, "amount", required: true

    # **Required.**
    # How much of `amount` is outstanding, processing, settled, and
    # canceled.
    member balances : AWS::Payments::Balances, "balances", required: true

    # **Required.**
    # Whether the record is open or closed. If you receive a `status` value
    # that you don't recognize, use this member to tell open records from
    # closed ones. The following values are valid:
    #
    # - `OPEN` – Part of the amount is outstanding or processing. The
    #   `status` is `OUTSTANDING` or `PROCESSING`.
    # - `CLOSED` – The whole amount is settled or canceled. The `status`
    #   is `SETTLED` or `CANCELED`.
    #
    # A `CLOSED` record becomes `OPEN` again if a payment or credit applied
    # to it is reversed. Its `closedAt` is then absent until the record
    # closes again.
    member settlement_status : (AWS::Payments::SettlementStatus | ::String), "settlementStatus", converter: AWS::Payments::Converters::SettlementStatus, required: true

    # **Required.**
    # The settlement stage of the record. The following values are valid:
    #
    # - `OUTSTANDING` – Part of the amount isn't settled, and no
    #   settlement is in progress on the record. For an invoice, `dueStatus`
    #   shows whether it's due or past due. The `settlementStatus` is
    #   `OPEN`.
    # - `PROCESSING` – A settlement of part or all of the amount is in
    #   progress, for example a payment that's submitted but not yet
    #   confirmed. `PROCESSING` takes precedence over `OUTSTANDING`: while
    #   any part of the amount is processing, the status is `PROCESSING`,
    #   even if another part is still outstanding. The `settlementStatus` is
    #   `OPEN`.
    # - `SETTLED` – The whole amount is settled. The `settlementStatus` is
    #   `CLOSED`.
    # - `CANCELED` – The record is canceled. The part of the amount that
    #   wasn't settled isn't collected or applied. The `settlementStatus` is
    #   `CLOSED`.
    member status : (AWS::Payments::FinancialRecordStatus | ::String), "status", converter: AWS::Payments::Converters::FinancialRecordStatus, required: true

    # **Required.**
    # The date and time, in UTC, when this record was issued.
    member issued_at : ::Time, "issuedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The attributes that exist only for the record's type. The populated
    # member matches `type`: `invoiceDetails` for an `INVOICE`,
    # `creditMemoDetails` for a `CREDIT_MEMO`.
    member details : AWS::Payments::FinancialRecordDetails::Type, "details", converter: AWS::Payments::FinancialRecordDetails, required: true

    # The date and time, in UTC, when the record was last closed, that is,
    # when its `status` last became `SETTLED` or `CANCELED`. This member is
    # absent while the `settlementStatus` is `OPEN`, including after a
    # closed record reopens.
    member closed_at : ::Time, "closedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The attributes that exist only for one type of financial record. The
  # populated member matches the record's `type`.
  module FinancialRecordDetails
    module Readers
      define_variant_readers(
        {as_invoice_details, Variants::InvoiceDetails, AWS::Payments::InvoiceDetails},
        {as_credit_memo_details, Variants::CreditMemoDetails, AWS::Payments::CreditMemoDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The details of an invoice. Populated when `type` is `INVOICE`.
      class InvoiceDetails
        getter value : AWS::Payments::InvoiceDetails

        def initialize(@value : AWS::Payments::InvoiceDetails)
        end

        include Readers
        override_variant_reader(as_invoice_details, AWS::Payments::InvoiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Payments::InvoiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of a credit memo. Populated when `type` is `CREDIT_MEMO`.
      class CreditMemoDetails
        getter value : AWS::Payments::CreditMemoDetails

        def initialize(@value : AWS::Payments::CreditMemoDetails)
        end

        include Readers
        override_variant_reader(as_credit_memo_details, AWS::Payments::CreditMemoDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Payments::CreditMemoDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::InvoiceDetails | Variants::CreditMemoDetails | Unknown

    define_variant_factories(
      {invoice_details, InvoiceDetails, AWS::Payments::InvoiceDetails},
      {credit_memo_details, CreditMemoDetails, AWS::Payments::CreditMemoDetails},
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
                 when "invoiceDetails"    then Variants::InvoiceDetails.new(pull)
                 when "creditMemoDetails" then Variants::CreditMemoDetails.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FinancialRecordDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FinancialRecordDetails",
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
              in Variants::InvoiceDetails    then "invoiceDetails"
              in Variants::CreditMemoDetails then "creditMemoDetails"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Payments::FinancialRecordDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Payments::FinancialRecordDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Payments::FinancialRecordDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Payments::FinancialRecordDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Payments::FinancialRecordDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # The reason that one of the records requested from
  # `BatchGetFinancialRecord` couldn't be returned. The other records in the
  # request are unaffected.
  class FinancialRecordError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the record that couldn't be retrieved, as you requested it.
    member key : AWS::Payments::FinancialRecordKey::Type, "key", converter: AWS::Payments::FinancialRecordKey, required: true

    # **Required.**
    # The error code that indicates why the retrieval failed. The following
    # values are valid:
    #
    # - `NOT_FOUND` – No financial record on your account matches the key.
    # - `INTERNAL_ERROR` – An internal error occurred while processing
    #   this record. The other records in the request are unaffected. You
    #   can retry this record.
    member code : (AWS::Payments::BatchErrorCode | ::String), "code", converter: AWS::Payments::Converters::BatchErrorCode, required: true

    # **Required.**
    # A description of why the operation couldn't retrieve this record. The
    # wording can change at any time and isn't localized, so don't parse
    # this value. To handle the error in your code, use `code` instead.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # A way to identify a financial record. Specify exactly one member: the ID
  # that Amazon Web Services Payments issued, in `identifier`, or the invoice
  # ID that Amazon Web Services Invoicing issued, in `invoiceIdentifier`. If
  # you specify both or neither, the request fails with `ValidationException`.
  module FinancialRecordKey
    module Readers
      define_variant_readers(
        {as_identifier, Variants::Identifier, ::String},
        {as_invoice_identifier, Variants::InvoiceIdentifier, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The ID that Amazon Web Services Payments issued for the record.
      class Identifier
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_identifier, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The invoice ID that Amazon Web Services Invoicing issued for an
      # invoice or a credit memo.
      class InvoiceIdentifier
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_invoice_identifier, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Identifier | Variants::InvoiceIdentifier | Unknown

    define_variant_factories(
      {identifier, Identifier, ::String},
      {invoice_identifier, InvoiceIdentifier, ::String},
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
                 when "identifier"        then Variants::Identifier.new(pull)
                 when "invoiceIdentifier" then Variants::InvoiceIdentifier.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FinancialRecordKey",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FinancialRecordKey",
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
              in Variants::Identifier        then "identifier"
              in Variants::InvoiceIdentifier then "invoiceIdentifier"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Payments::FinancialRecordKey::Unknown"))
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
        pull.read_array { arr << ::AWS::Payments::FinancialRecordKey.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Payments::FinancialRecordKey.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Payments::FinancialRecordKey.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Payments::FinancialRecordKey.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::FinancialRecordSortField, FinancialRecordSortField,
    {IssuedAt, "ISSUED_AT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Payments::FinancialRecordStatus, FinancialRecordStatus,
    {Outstanding, "OUTSTANDING", ""},
    {Processing, "PROCESSING", ""},
    {Settled, "SETTLED", ""},
    {Canceled, "CANCELED", ""},
  )

  # A financial record as `ListFinancialRecords` returns it, without the
  # details that are specific to its type. To get the full record, use
  # `GetFinancialRecord` or `BatchGetFinancialRecord`.
  class FinancialRecordSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID that Amazon Web Services Payments issued for the record. To
    # retrieve the full record, pass this value to `GetFinancialRecord` or
    # `BatchGetFinancialRecord` as `identifier`.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the financial record. On the full record, the populated
    # member of `details` matches this type. The following values are valid:
    #
    # - `INVOICE` – An invoice: a bill from Amazon Web Services. Payments
    #   and credit memos applied to the invoice settle it.
    # - `CREDIT_MEMO` – A credit memo: a credit issued to your account,
    #   for example for a billing correction or a service credit. Applying
    #   it to one or more invoices settles it.
    member type_ : (AWS::Payments::FinancialRecordType | ::String), "type", converter: AWS::Payments::Converters::FinancialRecordType, required: true

    # **Required.**
    # The Amazon Web Services business unit that issued the record: its
    # merchant of record and its line of business.
    member business_unit : AWS::Payments::BusinessUnit, "businessUnit", required: true

    # **Required.**
    # The total amount of the financial record, in the currency that the
    # record was issued in. The amount doesn't change as the record is
    # settled. `balances` shows how much of it is in each settlement state.
    member amount : AWS::Payments::CurrencyAmount, "amount", required: true

    # **Required.**
    # How much of `amount` is outstanding, processing, settled, and
    # canceled.
    member balances : AWS::Payments::Balances, "balances", required: true

    # **Required.**
    # Whether the record is open or closed. If you receive a `status` value
    # that you don't recognize, use this member to tell open records from
    # closed ones. The following values are valid:
    #
    # - `OPEN` – Part of the amount is outstanding or processing. The
    #   `status` is `OUTSTANDING` or `PROCESSING`.
    # - `CLOSED` – The whole amount is settled or canceled. The `status`
    #   is `SETTLED` or `CANCELED`.
    #
    # A `CLOSED` record becomes `OPEN` again if a payment or credit applied
    # to it is reversed. Its `closedAt` is then absent until the record
    # closes again.
    member settlement_status : (AWS::Payments::SettlementStatus | ::String), "settlementStatus", converter: AWS::Payments::Converters::SettlementStatus, required: true

    # **Required.**
    # The settlement stage of the record. The following values are valid:
    #
    # - `OUTSTANDING` – Part of the amount isn't settled, and no
    #   settlement is in progress on the record. For an invoice, `dueStatus`
    #   shows whether it's due or past due. The `settlementStatus` is
    #   `OPEN`.
    # - `PROCESSING` – A settlement of part or all of the amount is in
    #   progress, for example a payment that's submitted but not yet
    #   confirmed. `PROCESSING` takes precedence over `OUTSTANDING`: while
    #   any part of the amount is processing, the status is `PROCESSING`,
    #   even if another part is still outstanding. The `settlementStatus` is
    #   `OPEN`.
    # - `SETTLED` – The whole amount is settled. The `settlementStatus` is
    #   `CLOSED`.
    # - `CANCELED` – The record is canceled. The part of the amount that
    #   wasn't settled isn't collected or applied. The `settlementStatus` is
    #   `CLOSED`.
    member status : (AWS::Payments::FinancialRecordStatus | ::String), "status", converter: AWS::Payments::Converters::FinancialRecordStatus, required: true

    # **Required.**
    # The date and time, in UTC, when this record was issued.
    member issued_at : ::Time, "issuedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The date and time, in UTC, when the record was last closed, that is,
    # when its `status` last became `SETTLED` or `CANCELED`. This member is
    # absent while the `settlementStatus` is `OPEN`, including after a
    # closed record reopens.
    member closed_at : ::Time, "closedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::FinancialRecordType, FinancialRecordType,
    {Invoice, "INVOICE", ""},
    {CreditMemo, "CREDIT_MEMO", ""},
  )

  class GetAccountBalanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The balance to retrieve. You can specify only one balance type in a
    # single request. Each balance adds up the `outstanding` balance of the
    # records that have the status `OUTSTANDING`. A record that is
    # `PROCESSING`, `SETTLED`, or `CANCELED` isn't included, even when part
    # of its amount is outstanding. The following values are valid:
    #
    # - `INVOICES_DUE` – The outstanding balance of your `OUTSTANDING`
    #   invoices that aren't past their due date, where `dueStatus` is
    #   `DUE`.
    # - `INVOICES_PAST_DUE` – The outstanding balance of your
    #   `OUTSTANDING` invoices that are past their due date, where
    #   `dueStatus` is `PAST_DUE`.
    # - `OUTSTANDING_CREDIT_MEMOS` – The outstanding balance of your
    #   `OUTSTANDING` credit memos: the credit that isn't yet applied to an
    #   invoice.
    member balance_type : (AWS::Payments::BalanceType | ::String), "balanceType", converter: AWS::Payments::Converters::BalanceType, required: true

    # The pagination token from the `nextToken` of the previous response.
    # Omit it to get the first page. Tokens expire. If the token is
    # malformed or expired, or doesn't match the original request, the
    # request fails with `ValidationException` and the reason
    # `INVALID_PAGINATION_TOKEN`. In that case, start again from the first
    # page.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in one page. The default is
    # 100. A page can contain fewer results even when more remain. Use
    # `nextToken` to find out whether more results are available.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetAccountBalanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The balance, as one amount for each merchant of record and currency.
    # This list is empty when your account has nothing in the requested
    # balance.
    member account_balances : ::Array(AWS::Payments::AccountBalance), "accountBalances", required: true

    # The pagination token that indicates the next set of results to
    # retrieve. This value is absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetFinancialRecordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID that Amazon Web Services Payments issued for the financial
    # record, as returned in `id`.
    member identifier : ::String, "identifier"

    # The invoice ID that Amazon Web Services Invoicing issued for an
    # invoice or a credit memo. The operation returns the record that has
    # this invoice ID.
    member invoice_identifier : ::String, "invoiceIdentifier"

    define_shape_methods
  end

  class GetFinancialRecordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested financial record.
    member financial_record : AWS::Payments::FinancialRecord, "financialRecord", required: true

    define_shape_methods
  end

  class GetPaymentInstrumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The instrument to retrieve. Specify one of the following:
    #
    # - The Amazon Resource Name (ARN) of the instrument, as
    #   `ListPaymentInstruments` returns in `arn`. The ARN must be for an
    #   instrument on your account.
    # - The ID of the instrument, as `ListPaymentInstruments` returns in
    #   `id`.
    member identifier : ::String, "identifier", required: true

    define_shape_methods
  end

  class GetPaymentInstrumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payment instrument, including the details that are specific to its
    # payment method.
    member payment_instrument : AWS::Payments::PaymentInstrument, "paymentInstrument", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " payment_instrument="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of an India net banking instrument. The instrument is
  # registered with one bank.
  class InNetBanking
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code of the bank that the instrument is registered with.
    member bank_code : ::String, "bankCode", required: true

    # The name of the bank that the instrument is registered with.
    member bank_name : ::String, "bankName"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The suggested number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request processing failed because of an unknown error, exception, or
  # failure. Retry your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The details of an invoice: the invoice ID that Amazon Web Services
  # Invoicing issued, the billing period that the invoice covers, its due
  # date and due status, its payment terms, and its frequency.
  class InvoiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The invoice ID that Amazon Web Services Invoicing issued for the
    # invoice: the document number printed on it, shown in the Amazon Web
    # Services Billing and Cost Management console and returned by the
    # Amazon Web Services Invoicing API as `InvoiceId`. `GetFinancialRecord`
    # and `BatchGetFinancialRecord` also accept it, as `invoiceIdentifier`.
    member invoice_id : ::String, "invoiceId", required: true

    # **Required.**
    # The billing period the invoice covers: the period of the usage it
    # bills.
    member billing_period : AWS::Payments::BillingPeriod, "billingPeriod", required: true

    # **Required.**
    # The calendar date by which the invoice must be paid, as the timestamp
    # of 00:00:00 UTC on that day. The invoice is past due from the
    # following day.
    member due_date : ::Time, "dueDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Whether the invoice was issued once or as part of a billing cycle. The
    # following values are valid:
    #
    # - `ONE_TIME` – A single invoice that isn't part of a billing cycle.
    # - `RECURRING` – One invoice of a billing cycle, such as your monthly
    #   invoice.
    member invoice_frequency : (AWS::Payments::InvoiceFrequency | ::String), "invoiceFrequency", converter: AWS::Payments::Converters::InvoiceFrequency, required: true

    # Whether the invoice is due or past its due date. This member is
    # present only while the invoice's `status` is `OUTSTANDING`. It's
    # absent when the `status` is `PROCESSING`, `SETTLED`, or `CANCELED`.
    # The following values are valid:
    #
    # - `DUE` – The due date hasn't passed.
    # - `PAST_DUE` – The due date has passed, and the invoice is still
    #   outstanding.
    member due_status : (AWS::Payments::DueStatus | ::String), "dueStatus", converter: AWS::Payments::Converters::DueStatus

    # The payment terms for the invoice, as Amazon Web Services Invoicing
    # issued them, such as `Net30`. The due date follows from these terms.
    # This member is absent when Amazon Web Services Invoicing didn't issue
    # payment terms for the invoice.
    member payment_terms : ::String, "paymentTerms"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::InvoiceFrequency, InvoiceFrequency,
    {OneTime, "ONE_TIME", ""},
    {Recurring, "RECURRING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Payments::LineOfBusiness, LineOfBusiness,
    {AwsCloudServices, "AWS_CLOUD_SERVICES", ""},
    {ProserveMarketingAndTraining, "PROSERVE_MARKETING_AND_TRAINING", ""},
    {AwsMarketplace, "AWS_MARKETPLACE", ""},
  )

  class ListFinancialRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The financial record types to return. The following values are valid:
    #
    # - `INVOICE` – An invoice: a bill from Amazon Web Services. Payments
    #   and credit memos applied to the invoice settle it.
    # - `CREDIT_MEMO` – A credit memo: a credit issued to your account,
    #   for example for a billing correction or a service credit. Applying
    #   it to one or more invoices settles it.
    member types : ::Array((AWS::Payments::FinancialRecordType | ::String)), "types", converter: ::JSON::ArrayConverter(AWS::Payments::Converters::FinancialRecordType), required: true

    # The settlement statuses to filter by. `OPEN` returns records whose
    # `status` is `OUTSTANDING` or `PROCESSING`. `CLOSED` returns records
    # whose `status` is `SETTLED` or `CANCELED`. When you omit this member,
    # the operation returns records with both settlement statuses.
    member settlement_statuses : ::Array((AWS::Payments::SettlementStatus | ::String)), "settlementStatuses", converter: ::JSON::ArrayConverter(AWS::Payments::Converters::SettlementStatus)

    # The earliest date and time to return records for, inclusive. The
    # operation returns the records that were issued at or after this time.
    member issued_after : ::Time, "issuedAfter", converter: AWS::JSON::EpochSecondsConverter

    # The latest date and time to return records for, exclusive. The
    # operation returns the records that were issued before this time. When
    # you specify both `issuedAfter` and `issuedBefore`, `issuedBefore` must
    # be later than `issuedAfter`.
    member issued_before : ::Time, "issuedBefore", converter: AWS::JSON::EpochSecondsConverter

    # The field to sort the results by. The default is `ISSUED_AT`, the date
    # and time when the record was issued.
    member sort_by : (AWS::Payments::FinancialRecordSortField | ::String), "sortBy", converter: AWS::Payments::Converters::FinancialRecordSortField

    # The order to sort the results in. The default is `DESCENDING`, which
    # returns the newest records first. `ASCENDING` returns the oldest
    # records first.
    member sort_order : (AWS::Payments::SortOrder | ::String), "sortOrder", converter: AWS::Payments::Converters::SortOrder

    # The pagination token from the `nextToken` of the previous response.
    # Omit it to get the first page. Tokens expire. If the token is
    # malformed or expired, or doesn't match the original request, the
    # request fails with `ValidationException` and the reason
    # `INVALID_PAGINATION_TOKEN`. In that case, start again from the first
    # page.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return in one page. The default is
    # 100. A page can contain fewer results even when more remain. Use
    # `nextToken` to find out whether more results are available.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListFinancialRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The financial record summaries that match your filters, in the
    # requested order. This list is empty when no record matches.
    member financial_record_summaries : ::Array(AWS::Payments::FinancialRecordSummary), "financialRecordSummaries", required: true

    # The pagination token that indicates the next set of results to
    # retrieve. This value is absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPaymentInstrumentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token from the `nextToken` of the previous response.
    # Omit it to get the first page. Tokens expire. If the token is
    # malformed or expired, or doesn't match the original request, the
    # request fails with `ValidationException` and the reason
    # `INVALID_PAGINATION_TOKEN`. In that case, start again from the first
    # page.
    member next_token : ::String, "nextToken"

    # The maximum number of payment instruments to return in one page. The
    # default is 25. A page can contain fewer payment instruments even when
    # more remain. Use `nextToken` to find out whether more payment
    # instruments are available.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListPaymentInstrumentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The payment instruments on your account, one summary for each
    # instrument. This list is empty when your account has no payment
    # instruments.
    member payment_instrument_summaries : ::Array(AWS::Payments::PaymentInstrumentSummary), "paymentInstrumentSummaries", required: true

    # The pagination token that indicates the next set of results to
    # retrieve. This value is absent when there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A payment instrument on your account, such as a card or a bank account.
  class PaymentInstrument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the instrument. To allow or deny
    # `GetPaymentInstrument` for this instrument, use the ARN in the
    # `Resource` element of an Amazon Web Services Identity and Access
    # Management (IAM) policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The payment method of the instrument. The following values are valid:
    #
    # - `CARD` – A credit or debit card.
    # - `US_ACH_BANK_ACCOUNT` – A US bank account debited over Automated
    #   Clearing House (ACH).
    # - `SEPA_BANK_ACCOUNT` – A bank account debited over Single Euro
    #   Payments Area (SEPA) Direct Debit.
    # - `UK_BACS_BANK_ACCOUNT` – A UK bank account debited over Bacs
    #   Direct Debit.
    # - `IN_NET_BANKING` – India net banking. You authorize each payment
    #   on your bank's website.
    # - `CN_BANK_REDIRECT` – China bank redirect. You authorize each
    #   payment on your bank's website.
    # - `UPI` – Unified Payments Interface, the India real-time payment
    #   system.
    # - `PIX` – Pix, the Brazilian Central Bank instant payment system.
    # - `PAY_BY_INVOICE` – Pay by invoice. You pay each invoice yourself,
    #   for example by bank transfer, instead of Amazon Web Services
    #   collecting payment from a card or a bank account.
    member payment_method : (AWS::Payments::PaymentMethod | ::String), "paymentMethod", converter: AWS::Payments::Converters::PaymentMethod, required: true

    # **Required.**
    # The current status of the instrument. The following values are valid:
    #
    # - `ACTIVE` – The instrument is set up, and Amazon Web Services can
    #   use it for payments. `ACTIVE` doesn't confirm that the instrument is
    #   verified or that a payment with it will succeed. You don't need to
    #   take action.
    # - `INVALID` – Amazon Web Services can't use the instrument for
    #   payments, for example because its Direct Debit or UPI mandate is no
    #   longer valid. This status is permanent. The instrument doesn't
    #   return to `ACTIVE`. To pay with this payment method again, add a new
    #   payment instrument.
    # - `PENDING_SETUP` – The instrument needs an action from you before
    #   Amazon Web Services can use it, such as resuming a paused UPI
    #   mandate in your UPI app. Amazon Web Services doesn't use the
    #   instrument for payments until you complete that action.
    # - `SETUP_IN_PROGRESS` – You completed the setup steps, and setup of
    #   the instrument is in progress, for example while a Direct Debit or
    #   UPI mandate waits for confirmation. Amazon Web Services doesn't use
    #   the instrument for payments until setup is complete. You don't need
    #   to take action.
    member status : (AWS::Payments::PaymentInstrumentStatus | ::String), "status", converter: AWS::Payments::Converters::PaymentInstrumentStatus, required: true

    # The details that are specific to the instrument's payment method. This
    # member is absent for a payment method that has no additional details.
    member details : AWS::Payments::PaymentInstrumentDetails::Type, "details", converter: AWS::Payments::PaymentInstrumentDetails

    # The date and time, in UTC, when the instrument was registered.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time, in UTC, when the instrument was last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", payment_method="
      @payment_method.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", details="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # The details that are specific to a payment instrument's payment method.
  module PaymentInstrumentDetails
    module Readers
      define_variant_readers(
        {as_card, Variants::Card, AWS::Payments::Card},
        {as_us_ach_bank_account, Variants::UsAchBankAccount, AWS::Payments::UsAchBankAccount},
        {as_sepa_bank_account, Variants::SepaBankAccount, AWS::Payments::SepaBankAccount},
        {as_uk_bacs_bank_account, Variants::UkBacsBankAccount, AWS::Payments::UkBacsBankAccount},
        {as_in_net_banking, Variants::InNetBanking, AWS::Payments::InNetBanking},
        {as_cn_bank_redirect, Variants::CnBankRedirect, AWS::Payments::CnBankRedirect},
        {as_upi, Variants::Upi, AWS::Payments::Upi},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The details of a card payment instrument.
      class Card
        getter value : AWS::Payments::Card

        def initialize(@value : AWS::Payments::Card)
        end

        include Readers
        override_variant_reader(as_card, AWS::Payments::Card)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Payments::Card.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of a bank account that is debited over Automated Clearing
      # House (ACH).
      class UsAchBankAccount
        getter value : AWS::Payments::UsAchBankAccount

        def initialize(@value : AWS::Payments::UsAchBankAccount)
        end

        include Readers
        override_variant_reader(as_us_ach_bank_account, AWS::Payments::UsAchBankAccount)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Payments::UsAchBankAccount.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of a bank account that is debited over Single Euro
      # Payments Area (SEPA) Direct Debit.
      class SepaBankAccount
        getter value : AWS::Payments::SepaBankAccount

        def initialize(@value : AWS::Payments::SepaBankAccount)
        end

        include Readers
        override_variant_reader(as_sepa_bank_account, AWS::Payments::SepaBankAccount)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Payments::SepaBankAccount.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of a bank account that is debited over Bacs Direct Debit.
      class UkBacsBankAccount
        getter value : AWS::Payments::UkBacsBankAccount

        def initialize(@value : AWS::Payments::UkBacsBankAccount)
        end

        include Readers
        override_variant_reader(as_uk_bacs_bank_account, AWS::Payments::UkBacsBankAccount)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Payments::UkBacsBankAccount.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of an India net banking instrument.
      class InNetBanking
        getter value : AWS::Payments::InNetBanking

        def initialize(@value : AWS::Payments::InNetBanking)
        end

        include Readers
        override_variant_reader(as_in_net_banking, AWS::Payments::InNetBanking)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Payments::InNetBanking.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of a China bank redirect instrument.
      class CnBankRedirect
        getter value : AWS::Payments::CnBankRedirect

        def initialize(@value : AWS::Payments::CnBankRedirect)
        end

        include Readers
        override_variant_reader(as_cn_bank_redirect, AWS::Payments::CnBankRedirect)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Payments::CnBankRedirect.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The details of a Unified Payments Interface (UPI) instrument.
      class Upi
        getter value : AWS::Payments::Upi

        def initialize(@value : AWS::Payments::Upi)
        end

        include Readers
        override_variant_reader(as_upi, AWS::Payments::Upi)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Payments::Upi.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Card | Variants::UsAchBankAccount | Variants::SepaBankAccount | Variants::UkBacsBankAccount | Variants::InNetBanking | Variants::CnBankRedirect | Variants::Upi | Unknown

    define_variant_factories(
      {card, Card, AWS::Payments::Card},
      {us_ach_bank_account, UsAchBankAccount, AWS::Payments::UsAchBankAccount},
      {sepa_bank_account, SepaBankAccount, AWS::Payments::SepaBankAccount},
      {uk_bacs_bank_account, UkBacsBankAccount, AWS::Payments::UkBacsBankAccount},
      {in_net_banking, InNetBanking, AWS::Payments::InNetBanking},
      {cn_bank_redirect, CnBankRedirect, AWS::Payments::CnBankRedirect},
      {upi, Upi, AWS::Payments::Upi},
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
                 when "card"              then Variants::Card.new(pull)
                 when "usAchBankAccount"  then Variants::UsAchBankAccount.new(pull)
                 when "sepaBankAccount"   then Variants::SepaBankAccount.new(pull)
                 when "ukBacsBankAccount" then Variants::UkBacsBankAccount.new(pull)
                 when "inNetBanking"      then Variants::InNetBanking.new(pull)
                 when "cnBankRedirect"    then Variants::CnBankRedirect.new(pull)
                 when "upi"               then Variants::Upi.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PaymentInstrumentDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PaymentInstrumentDetails",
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
              in Variants::Card              then "card"
              in Variants::UsAchBankAccount  then "usAchBankAccount"
              in Variants::SepaBankAccount   then "sepaBankAccount"
              in Variants::UkBacsBankAccount then "ukBacsBankAccount"
              in Variants::InNetBanking      then "inNetBanking"
              in Variants::CnBankRedirect    then "cnBankRedirect"
              in Variants::Upi               then "upi"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Payments::PaymentInstrumentDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::Payments::PaymentInstrumentDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Payments::PaymentInstrumentDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Payments::PaymentInstrumentDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Payments::PaymentInstrumentDetails.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::PaymentInstrumentStatus, PaymentInstrumentStatus,
    {Active, "ACTIVE", ""},
    {PendingSetup, "PENDING_SETUP", ""},
    {SetupInProgress, "SETUP_IN_PROGRESS", ""},
    {Invalid, "INVALID", ""},
  )

  # A payment instrument as it appears in `ListPaymentInstruments`. Call
  # `GetPaymentInstrument` for the full instrument, including the details
  # specific to its payment method such as a card's last four digits and
  # expiration.
  class PaymentInstrumentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the instrument, unique within your account. It's the last
    # segment of the instrument's ARN.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the instrument. To allow or deny
    # `GetPaymentInstrument` for this instrument, use the ARN in the
    # `Resource` element of an Amazon Web Services Identity and Access
    # Management (IAM) policy.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The payment method of the instrument. The following values are valid:
    #
    # - `CARD` – A credit or debit card.
    # - `US_ACH_BANK_ACCOUNT` – A US bank account debited over Automated
    #   Clearing House (ACH).
    # - `SEPA_BANK_ACCOUNT` – A bank account debited over Single Euro
    #   Payments Area (SEPA) Direct Debit.
    # - `UK_BACS_BANK_ACCOUNT` – A UK bank account debited over Bacs
    #   Direct Debit.
    # - `IN_NET_BANKING` – India net banking. You authorize each payment
    #   on your bank's website.
    # - `CN_BANK_REDIRECT` – China bank redirect. You authorize each
    #   payment on your bank's website.
    # - `UPI` – Unified Payments Interface, the India real-time payment
    #   system.
    # - `PIX` – Pix, the Brazilian Central Bank instant payment system.
    # - `PAY_BY_INVOICE` – Pay by invoice. You pay each invoice yourself,
    #   for example by bank transfer, instead of Amazon Web Services
    #   collecting payment from a card or a bank account.
    member payment_method : (AWS::Payments::PaymentMethod | ::String), "paymentMethod", converter: AWS::Payments::Converters::PaymentMethod, required: true

    # **Required.**
    # The current status of the instrument. The following values are valid:
    #
    # - `ACTIVE` – The instrument is set up, and Amazon Web Services can
    #   use it for payments. `ACTIVE` doesn't confirm that the instrument is
    #   verified or that a payment with it will succeed. You don't need to
    #   take action.
    # - `INVALID` – Amazon Web Services can't use the instrument for
    #   payments, for example because its Direct Debit or UPI mandate is no
    #   longer valid. This status is permanent. The instrument doesn't
    #   return to `ACTIVE`. To pay with this payment method again, add a new
    #   payment instrument.
    # - `PENDING_SETUP` – The instrument needs an action from you before
    #   Amazon Web Services can use it, such as resuming a paused UPI
    #   mandate in your UPI app. Amazon Web Services doesn't use the
    #   instrument for payments until you complete that action.
    # - `SETUP_IN_PROGRESS` – You completed the setup steps, and setup of
    #   the instrument is in progress, for example while a Direct Debit or
    #   UPI mandate waits for confirmation. Amazon Web Services doesn't use
    #   the instrument for payments until setup is complete. You don't need
    #   to take action.
    member status : (AWS::Payments::PaymentInstrumentStatus | ::String), "status", converter: AWS::Payments::Converters::PaymentInstrumentStatus, required: true

    # The date and time, in UTC, when the instrument was registered.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time, in UTC, when the instrument was last changed.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::PaymentMethod, PaymentMethod,
    {Card, "CARD", ""},
    {UsAchBankAccount, "US_ACH_BANK_ACCOUNT", ""},
    {SepaBankAccount, "SEPA_BANK_ACCOUNT", ""},
    {UkBacsBankAccount, "UK_BACS_BANK_ACCOUNT", ""},
    {InNetBanking, "IN_NET_BANKING", ""},
    {CnBankRedirect, "CN_BANK_REDIRECT", ""},
    {Upi, "UPI", ""},
    {Pix, "PIX", ""},
    {PayByInvoice, "PAY_BY_INVOICE", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The ID of the resource that wasn't found.
    member resource_id : ::String, "resourceId"

    # The type of the resource that wasn't found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The requested resource couldn't be found. Verify that the resource ID is
  # correct. This error is returned only when you're authorized for the
  # resource.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The details of a bank account that is debited over Single Euro Payments
  # Area (SEPA) Direct Debit.
  class SepaBankAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The last one to four characters of the account number. This member is
    # absent until your bank provides the account details, for example
    # before you complete authentication with your bank.
    member account_number_tail : ::String, "accountNumberTail"

    # The name on the account.
    member account_holder_name : ::String, "accountHolderName"

    # The bank holding the account.
    member bank_name : ::String, "bankName"

    # Whether the account is a checking account or a savings account.
    member account_type : (AWS::Payments::BankAccountType | ::String), "accountType", converter: AWS::Payments::Converters::BankAccountType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_number_tail="
      io << "[REDACTED]"
      io << ", account_holder_name="
      io << "[REDACTED]"
      io << ", bank_name="
      @bank_name.inspect(io)
      io << ", account_type="
      @account_type.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::SettlementStatus, SettlementStatus,
    {Open, "OPEN", ""},
    {Closed, "CLOSED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Payments::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The suggested number of seconds to wait before retrying the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request was denied due to request throttling. Reduce the frequency
  # of your requests and try again.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # The details of a bank account that is debited over Bacs Direct Debit.
  class UkBacsBankAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The last one to four characters of the account number. This member is
    # absent until your bank provides the account details, for example
    # before you complete authentication with your bank.
    member account_number_tail : ::String, "accountNumberTail"

    # The name on the account.
    member account_holder_name : ::String, "accountHolderName"

    # The bank holding the account.
    member bank_name : ::String, "bankName"

    # Whether the account is a checking account or a savings account.
    member account_type : (AWS::Payments::BankAccountType | ::String), "accountType", converter: AWS::Payments::Converters::BankAccountType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_number_tail="
      io << "[REDACTED]"
      io << ", account_holder_name="
      io << "[REDACTED]"
      io << ", bank_name="
      @bank_name.inspect(io)
      io << ", account_type="
      @account_type.inspect(io)
      io << ">"
    end
  end

  # The details of a Unified Payments Interface (UPI) instrument.
  class Upi
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the UPI app that the instrument is registered with.
    member app_name : ::String, "appName"

    define_shape_methods
  end

  # The details of a bank account that is debited over Automated Clearing
  # House (ACH).
  class UsAchBankAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The last one to four characters of the account number. This member is
    # absent until your bank provides the account details, for example
    # before you complete authentication with your bank.
    member account_number_tail : ::String, "accountNumberTail"

    # The name on the account.
    member account_holder_name : ::String, "accountHolderName"

    # The bank holding the account.
    member bank_name : ::String, "bankName"

    # Whether the account is a checking account or a savings account.
    member account_type : (AWS::Payments::BankAccountType | ::String), "accountType", converter: AWS::Payments::Converters::BankAccountType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_number_tail="
      io << "[REDACTED]"
      io << ", account_holder_name="
      io << "[REDACTED]"
      io << ", bank_name="
      @bank_name.inspect(io)
      io << ", account_type="
      @account_type.inspect(io)
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The reason that validation failed. The following values are valid:
    #
    # - `CANNOT_PARSE` – The request body couldn't be parsed, or a value
    #   isn't of the expected type.
    # - `FIELD_VALIDATION_FAILED` – One or more members failed validation.
    #   `fieldList` names them.
    # - `INVALID_PAGINATION_TOKEN` – The `nextToken` is malformed or
    #   expired, or doesn't match the original request. Start again from the
    #   first page.
    # - `UNSUPPORTED_ACTION` – The request is well formed, but the action
    #   isn't supported for your account, Region, or resource.
    # - `OTHER` – The request isn't valid for another reason.
    member reason : (AWS::Payments::ValidationExceptionReason | ::String), "reason", converter: AWS::Payments::Converters::ValidationExceptionReason

    # The request members that failed validation. This member is populated
    # when `reason` is `FIELD_VALIDATION_FAILED`.
    member field_list : ::Array(AWS::Payments::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The request isn't valid. Check `reason` and `fieldList` for the cause,
  # correct the request, and try again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # A request member that failed validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the request member that failed validation. For a member
    # nested inside another member, the name is a path from the request
    # root, with the segments separated by periods.
    member name : ::String, "name", required: true

    # **Required.**
    # A description of why this member failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Payments::ValidationExceptionReason, ValidationExceptionReason,
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {InvalidPaginationToken, "INVALID_PAGINATION_TOKEN", ""},
    {UnsupportedAction, "UNSUPPORTED_ACTION", ""},
    {Other, "OTHER", ""},
  )
end
