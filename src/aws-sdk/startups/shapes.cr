require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Startups
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable explanation of the issue
    member message : ::String, "message"

    define_shape_methods
  end

  # The calling identity has insufficient permission to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # Three-character ISO-4217 codes representing which currency a given value
  # is expressed as
  ::AWS::Core.define_aws_enum(::AWS::Startups::CurrencyUnit, CurrencyUnit,
    {Usd, "USD", "United States dollar"},
  )

  class GetSpendSummaryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unit that all currency values are expressed in
    member currency_unit : (AWS::Startups::CurrencyUnit | ::String), "currencyUnit", converter: AWS::Startups::Converters::CurrencyUnit, required: true

    # **Required.**
    # The UTC date all relative periods in this summary are calculated from.
    #
    # Month-relative values refer to the calendar month containing this
    # date, while day-relative values cover the days before this date.
    member as_of_date : ::String, "asOfDate", required: true

    # **Required.**
    # Summary of credits for your account
    member credits : AWS::Startups::SpendSummaryCredits::Type, "credits", converter: AWS::Startups::SpendSummaryCredits, required: true

    # **Required.**
    # Summary of costs incurred for your account
    member cost : AWS::Startups::SpendSummaryCost::Type, "cost", converter: AWS::Startups::SpendSummaryCost, required: true

    # **Required.**
    # Summary of forecasted costs for your account
    member forecast : AWS::Startups::SpendSummaryForecast::Type, "forecast", converter: AWS::Startups::SpendSummaryForecast, required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable explanation of the issue
    member message : ::String, "message"

    # The recommended number of seconds to wait before retrying
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # An internal service error occurred.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  # Either the summary of costs incurred for your account or the error that
  # prevented its generation
  module SpendSummaryCost
    module Readers
      define_variant_readers(
        {as_result, Variants::Result, AWS::Startups::SpendSummaryCostResult},
        {as_error, Variants::Error, AWS::Startups::SpendSummaryError},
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
      class Result
        getter value : AWS::Startups::SpendSummaryCostResult

        def initialize(@value : AWS::Startups::SpendSummaryCostResult)
        end

        include Readers
        override_variant_reader(as_result, AWS::Startups::SpendSummaryCostResult)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("result")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      class Error
        getter value : AWS::Startups::SpendSummaryError

        def initialize(@value : AWS::Startups::SpendSummaryError)
        end

        include Readers
        override_variant_reader(as_error, AWS::Startups::SpendSummaryError)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("error")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Result | Variants::Error | Unknown

    define_variant_factories(
      {result, Result, AWS::Startups::SpendSummaryCostResult},
      {error, Error, AWS::Startups::SpendSummaryError},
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
                 when "result" then Variants::Result.new(::AWS::Core::CBOR.read_value(decoder, AWS::Startups::SpendSummaryCostResult))
                 when "error"  then Variants::Error.new(::AWS::Core::CBOR.read_value(decoder, AWS::Startups::SpendSummaryError))
                 else               (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SpendSummaryCost", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SpendSummaryCost", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # Which services contributed costs over a range of dates
  class SpendSummaryCostBreakdownEntry
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The first day this entry represents, inclusive
    member start : ::String, "start", required: true

    # **Required.**
    # The last day this entry represents, inclusive
    member end_ : ::String, "end", required: true

    # **Required.**
    # The per-service contribution
    member services : ::Hash(::String, ::String), "services", required: true

    define_shape_methods
  end

  # The successfully generated summary of costs incurred for your account
  class SpendSummaryCostResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The total amount spent last month
    member last_month : ::String, "lastMonth", required: true

    # **Required.**
    # Average daily amount for the last 30 days
    member last_thirty_day_average : ::String, "lastThirtyDayAverage", required: true

    # **Required.**
    # Breakdown of the last 30 days of cost by service
    member last_thirty_day_service_breakdown : ::Hash(::String, ::String), "lastThirtyDayServiceBreakdown", required: true

    # **Required.**
    # The total amount spent so far this month
    member month_to_date : ::String, "monthToDate", required: true

    # **Required.**
    # Breakdown of the last 4 weeks of cost
    member weekly_breakdown : ::Array(AWS::Startups::SpendSummaryCostBreakdownEntry), "weeklyBreakdown", required: true

    define_shape_methods
  end

  # Either the summary of credits for your account or the error that prevented
  # its generation
  module SpendSummaryCredits
    module Readers
      define_variant_readers(
        {as_result, Variants::Result, AWS::Startups::SpendSummaryCreditsResult},
        {as_error, Variants::Error, AWS::Startups::SpendSummaryError},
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
      class Result
        getter value : AWS::Startups::SpendSummaryCreditsResult

        def initialize(@value : AWS::Startups::SpendSummaryCreditsResult)
        end

        include Readers
        override_variant_reader(as_result, AWS::Startups::SpendSummaryCreditsResult)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("result")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      class Error
        getter value : AWS::Startups::SpendSummaryError

        def initialize(@value : AWS::Startups::SpendSummaryError)
        end

        include Readers
        override_variant_reader(as_error, AWS::Startups::SpendSummaryError)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("error")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Result | Variants::Error | Unknown

    define_variant_factories(
      {result, Result, AWS::Startups::SpendSummaryCreditsResult},
      {error, Error, AWS::Startups::SpendSummaryError},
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
                 when "result" then Variants::Result.new(::AWS::Core::CBOR.read_value(decoder, AWS::Startups::SpendSummaryCreditsResult))
                 when "error"  then Variants::Error.new(::AWS::Core::CBOR.read_value(decoder, AWS::Startups::SpendSummaryError))
                 else               (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SpendSummaryCredits", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SpendSummaryCredits", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The successfully generated summary of credits for your account
  class SpendSummaryCreditsResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # Total credit balance
    member balance : ::String, "balance", required: true

    # Projected exhaustion date based on current balance and forecasted
    # costs
    member estimated_exhaustion_date : ::String, "estimatedExhaustionDate"

    define_shape_methods
  end

  # The error that occurred when attempting to generate a summary section
  class SpendSummaryError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member code : (AWS::Startups::SpendSummaryErrorCode | ::String), "code", converter: AWS::Startups::Converters::SpendSummaryErrorCode, required: true

    # **Required.**
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # A logical representation of the type of issue that occurred when
  # attempting to access the underlying data
  ::AWS::Core.define_aws_enum(::AWS::Startups::SpendSummaryErrorCode, SpendSummaryErrorCode,
    {AccessDenied, "ACCESS_DENIED", "The caller does not have sufficient permission"},
    {DataUnavailable, "DATA_UNAVAILABLE", "The account's data is not available at this time, opt-in may be required"},
    {InternalError, "INTERNAL_ERROR", "An unexpected issue occurred"},
    {Throttled, "THROTTLED", "The call was throttled by another service"},
  )

  # Either the summary of forecasted costs for your account or the error that
  # prevented its generation
  module SpendSummaryForecast
    module Readers
      define_variant_readers(
        {as_result, Variants::Result, AWS::Startups::SpendSummaryForecastResult},
        {as_error, Variants::Error, AWS::Startups::SpendSummaryError},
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
      class Result
        getter value : AWS::Startups::SpendSummaryForecastResult

        def initialize(@value : AWS::Startups::SpendSummaryForecastResult)
        end

        include Readers
        override_variant_reader(as_result, AWS::Startups::SpendSummaryForecastResult)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("result")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end

      class Error
        getter value : AWS::Startups::SpendSummaryError

        def initialize(@value : AWS::Startups::SpendSummaryError)
        end

        include Readers
        override_variant_reader(as_error, AWS::Startups::SpendSummaryError)

        def to_cbor(encoder : ::AWS::Core::CBOR::Encoder) : ::Nil
          encoder.write_map_start(1)
          encoder.write("error")
          ::AWS::Core::CBOR.write_value(encoder, value)
        end
      end
    end

    alias Type = Variants::Result | Variants::Error | Unknown

    define_variant_factories(
      {result, Result, AWS::Startups::SpendSummaryForecastResult},
      {error, Error, AWS::Startups::SpendSummaryError},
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
                 when "result" then Variants::Result.new(::AWS::Core::CBOR.read_value(decoder, AWS::Startups::SpendSummaryForecastResult))
                 when "error"  then Variants::Error.new(::AWS::Core::CBOR.read_value(decoder, AWS::Startups::SpendSummaryError))
                 else               (decoder.skip; Unknown.new)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SpendSummaryForecast", "multiple non-null members on the wire (second key: #{union_tag.inspect})")
        end
        value = parsed
      end
      value || raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new("SpendSummaryForecast", "no non-null member on the wire (Smithy requires exactly one)")
    end
  end

  # The successfully generated summary of forecasted costs for your account
  class SpendSummaryForecastResult
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The total amount expected to be spent through the end of the current
    # month
    member current_month : ::String, "currentMonth", required: true

    # **Required.**
    # The total amount expected to be spent next month
    member next_month : ::String, "nextMonth", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # A human-readable explanation of the issue
    member message : ::String, "message"

    # The recommended number of seconds to wait before retrying
    member retry_after_seconds : ::Int32, "retryAfterSeconds"

    define_shape_methods
  end

  # The request was throttled and should be retried.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end
end
