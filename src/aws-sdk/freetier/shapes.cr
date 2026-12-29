require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::FreeTier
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

  ::AWS::Core.define_aws_enum(::AWS::FreeTier::AccountPlanStatus, AccountPlanStatus,
    {NotStarted, "NOT_STARTED", ""},
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FreeTier::AccountPlanType, AccountPlanType,
    {Free, "FREE", ""},
    {Paid, "PAID", ""},
  )

  # The summary of the rewards granted as a result of activities completed.
  module ActivityReward
    module Readers
      define_variant_readers(
        {as_credit, Variants::Credit, AWS::FreeTier::MonetaryAmount},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The credits gained by activity rewards.
      class Credit
        getter value : AWS::FreeTier::MonetaryAmount

        def initialize(@value : AWS::FreeTier::MonetaryAmount)
        end

        include Readers
        override_variant_reader(as_credit, AWS::FreeTier::MonetaryAmount)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::FreeTier::MonetaryAmount.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Credit | Unknown

    define_variant_factories(
      {credit, Credit, AWS::FreeTier::MonetaryAmount},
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
                 when "credit" then Variants::Credit.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ActivityReward",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ActivityReward",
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
              in Variants::Credit then "credit"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("FreeTier::ActivityReward::Unknown"))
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
        pull.read_array { arr << ::AWS::FreeTier::ActivityReward.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::FreeTier::ActivityReward.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::FreeTier::ActivityReward.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::FreeTier::ActivityReward.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::FreeTier::ActivityStatus, ActivityStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Expiring, "EXPIRING", ""},
  )

  # The summary of activities.
  class ActivitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier that identifies the activity.
    member activity_id : ::String, "activityId", required: true

    # **Required.**
    # The title of the activity.
    member title : ::String, "title", required: true

    # **Required.**
    # The reward for the activity.
    member reward : AWS::FreeTier::ActivityReward::Type, "reward", converter: AWS::FreeTier::ActivityReward, required: true

    # **Required.**
    # The current status of the activity.
    member status : (AWS::FreeTier::ActivityStatus | ::String), "status", converter: AWS::FreeTier::Converters::ActivityStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FreeTier::CurrencyCode, CurrencyCode,
    {Usd, "USD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::FreeTier::Dimension, Dimension,
    {Service, "SERVICE", ""},
    {Operation, "OPERATION", ""},
    {UsageType, "USAGE_TYPE", ""},
    {Region, "REGION", ""},
    {FreeTierType, "FREE_TIER_TYPE", ""},
    {Description, "DESCRIPTION", ""},
    {UsagePercentage, "USAGE_PERCENTAGE", ""},
  )

  # Contains the specifications for the filters to use for your request.
  class DimensionValues
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the dimension that you want to filter on.
    member key : (AWS::FreeTier::Dimension | ::String), "Key", converter: AWS::FreeTier::Converters::Dimension, required: true

    # **Required.**
    # The metadata values you can specify to filter upon, so that the
    # results all match at least one of the specified values.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The match options that you can use to filter your results. You can
    # specify only one of these values in the array.
    member match_options : ::Array((AWS::FreeTier::MatchOption | ::String)), "MatchOptions", converter: ::JSON::ArrayConverter(AWS::FreeTier::Converters::MatchOption), required: true

    define_shape_methods
  end

  # Use `Expression` to filter in the `GetFreeTierUsage` API operation.
  #
  # You can use the following patterns:
  #
  # - Simple dimension values (`Dimensions` root operator)
  # - Complex expressions with logical operators (`AND`, `NOT`, and `OR`
  #   root operators).
  #
  # For *simple dimension values*, you can set the dimension name, values,
  # and match type for the filters that you plan to use.
  #
  # **Example for simple dimension values**
  #
  # You can filter to match exactly for `REGION==us-east-1 OR
  # REGION==us-west-1`.
  #
  # The corresponding `Expression` appears like the following: `{
  # "Dimensions": { "Key": "REGION", "Values": [ "us-east-1", "us-west-1" ],
  # "MatchOptions": ["EQUALS"] } }`
  #
  # As shown in the previous example, lists of dimension values are combined
  # with `OR` when you apply the filter.
  #
  # For *complex expressions with logical operators*, you can have nested
  # expressions to use the logical operators and specify advanced filtering.
  #
  # **Example for complex expressions with logical operators**
  #
  # You can filter by `((REGION == us-east-1 OR REGION == us-west-1) OR
  # (SERVICE CONTAINS AWSLambda)) AND (USAGE_TYPE !CONTAINS DataTransfer)`.
  #
  # The corresponding `Expression` appears like the following: `{ "And": [
  # {"Or": [ {"Dimensions": { "Key": "REGION", "Values": [ "us-east-1",
  # "us-west-1" ], "MatchOptions": ["EQUALS"] }}, {"Dimensions": { "Key":
  # "SERVICE", "Values": ["AWSLambda"], "MatchOptions": ["CONTAINS"] } } ]},
  # {"Not": {"Dimensions": { "Key": "USAGE_TYPE", "Values":
  # ["DataTransfer"], "MatchOptions": ["CONTAINS"] }}} ] }`
  #
  # In the following **Contents**, you must specify exactly one of the
  # following root operators.
  class Expression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Return results that match any of the `Expressions` that you specified.
    # in the array.
    member or : ::Array(AWS::FreeTier::Expression), "Or"

    # Return results that match all `Expressions` that you specified in the
    # array.
    member and : ::Array(AWS::FreeTier::Expression), "And"

    # Return results that don’t match the `Expression` that you specified.
    member not : AWS::FreeTier::Expression, "Not"

    # The specific dimension, values, and match type to filter objects with.
    member dimensions : AWS::FreeTier::DimensionValues, "Dimensions"

    define_shape_methods
  end

  # Consists of a Amazon Web Services Free Tier offer’s metadata and your
  # data usage for the offer.
  class FreeTierUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Amazon Web Services service providing the Free Tier
    # offer. For example, this can be Amazon Elastic Compute Cloud.
    member service : ::String, "service"

    # Describes `usageType` more granularly with the specific Amazon Web
    # Services service API operation. For example, this can be the
    # `RunInstances` API operation for Amazon Elastic Compute Cloud.
    member operation : ::String, "operation"

    # Describes the usage details of the offer. For example, this might be
    # `Global-BoxUsage:freetrial`.
    member usage_type : ::String, "usageType"

    # Describes the Amazon Web Services Region for which this offer is
    # applicable
    member region : ::String, "region"

    # Describes the actual usage accrued month-to-day (MTD) that you've used
    # so far.
    member actual_usage_amount : ::Float64, "actualUsageAmount", default: 0.0, converter: AWS::JSON::Float64Converter

    # Describes the forecasted usage by the month that you're expected to
    # use.
    member forecasted_usage_amount : ::Float64, "forecastedUsageAmount", default: 0.0, converter: AWS::JSON::Float64Converter

    # Describes the maximum usage allowed in Free Tier.
    member limit : ::Float64, "limit", default: 0.0, converter: AWS::JSON::Float64Converter

    # Describes the unit of the `usageType`, such as `Hrs`.
    member unit : ::String, "unit"

    # The description of the Free Tier offer.
    member description : ::String, "description"

    # Describes the type of the Free Tier offer. For example, the offer can
    # be `"12 Months Free"`, `"Always Free"`, and `"Free Trial"`.
    member free_tier_type : ::String, "freeTierType"

    define_shape_methods
  end

  class GetAccountActivityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier that identifies the activity.
    member activity_id : ::String, "activityId", required: true

    # The language code used to return translated title and description
    # fields.
    member language_code : (AWS::FreeTier::LanguageCode | ::String), "languageCode", converter: AWS::FreeTier::Converters::LanguageCode

    define_shape_methods
  end

  class GetAccountActivityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier that identifies the activity.
    member activity_id : ::String, "activityId", required: true

    # **Required.**
    # A short activity title.
    member title : ::String, "title", required: true

    # **Required.**
    # Provides detailed information about the activity and its expected
    # outcomes.
    member description : ::String, "description", required: true

    # **Required.**
    # The current activity status.
    member status : (AWS::FreeTier::ActivityStatus | ::String), "status", converter: AWS::FreeTier::Converters::ActivityStatus, required: true

    # **Required.**
    # The URL resource that provides guidance on activity requirements and
    # completion.
    member instructions_url : ::String, "instructionsUrl", required: true

    # **Required.**
    # A reward granted upon activity completion.
    member reward : AWS::FreeTier::ActivityReward::Type, "reward", converter: AWS::FreeTier::ActivityReward, required: true

    # The estimated time to complete the activity. This is the duration in
    # minutes.
    member estimated_time_to_complete_in_minutes : ::Int32, "estimatedTimeToCompleteInMinutes"

    # The time by which the activity must be completed to receive a reward.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the activity started. This field appears only for
    # activities in the `IN_PROGRESS` or `COMPLETED` states.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the activity is completed. This field appears only
    # for activities in the `COMPLETED` state.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetAccountPlanStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetAccountPlanStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier that identifies the account.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The plan type for the account.
    member account_plan_type : (AWS::FreeTier::AccountPlanType | ::String), "accountPlanType", converter: AWS::FreeTier::Converters::AccountPlanType, required: true

    # **Required.**
    # The current status for the account plan.
    member account_plan_status : (AWS::FreeTier::AccountPlanStatus | ::String), "accountPlanStatus", converter: AWS::FreeTier::Converters::AccountPlanStatus, required: true

    # The amount of credits remaining for the account.
    member account_plan_remaining_credits : AWS::FreeTier::MonetaryAmount, "accountPlanRemainingCredits"

    # The timestamp for when the current account plan expires.
    member account_plan_expiration_date : ::Time, "accountPlanExpirationDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetFreeTierUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An expression that specifies the conditions that you want each
    # `FreeTierUsage` object to meet.
    member filter : AWS::FreeTier::Expression, "filter"

    # The maximum number of results to return in the response. `MaxResults`
    # means that there can be up to the specified number of values, but
    # there might be fewer results based on your filters.
    member max_results : ::Int32, "maxResults"

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetFreeTierUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Free Tier usage objects that meet your filter expression.
    member free_tier_usages : ::Array(AWS::FreeTier::FreeTierUsage), "freeTierUsages", required: true

    # The pagination token that indicates the next set of results to
    # retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred during the processing of your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::FreeTier::LanguageCode, LanguageCode,
    {EnUs, "en-US", ""},
    {EnGb, "en-GB", ""},
    {IdId, "id-ID", ""},
    {DeDe, "de-DE", ""},
    {EsEs, "es-ES", ""},
    {FrFr, "fr-FR", ""},
    {JaJp, "ja-JP", ""},
    {ItIt, "it-IT", ""},
    {PtPt, "pt-PT", ""},
    {KoKr, "ko-KR", ""},
    {ZhCn, "zh-CN", ""},
    {ZhTw, "zh-TW", ""},
    {TrTr, "tr-TR", ""},
  )

  class ListAccountActivitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The activity status filter. This field can be used to filter the
    # response by activities status.
    member filter_activity_statuses : ::Array((AWS::FreeTier::ActivityStatus | ::String)), "filterActivityStatuses", converter: ::JSON::ArrayConverter(AWS::FreeTier::Converters::ActivityStatus)

    # A token from a previous paginated response. If this is specified, the
    # response includes records beginning from this token (inclusive), up to
    # the number specified by `maxResults`.
    member next_token : ::String, "nextToken"

    # The maximum number of items to return for this request. To get the
    # next page of items, make another request with the token returned in
    # the output.
    member max_results : ::Int32, "maxResults"

    # The language code used to return translated titles.
    member language_code : (AWS::FreeTier::LanguageCode | ::String), "languageCode", converter: AWS::FreeTier::Converters::LanguageCode

    define_shape_methods
  end

  class ListAccountActivitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A brief information about the activities.
    member activities : ::Array(AWS::FreeTier::ActivitySummary), "activities", required: true

    # The token to include in another request to get the next page of items.
    # This value is `null` when there are no more items to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::FreeTier::MatchOption, MatchOption,
    {Equals, "EQUALS", ""},
    {StartsWith, "STARTS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {Contains, "CONTAINS", ""},
    {GreaterThanOrEqual, "GREATER_THAN_OR_EQUAL", ""},
  )

  # The monetary amount of the credit.
  class MonetaryAmount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The aggregated monetary amount of credits earned.
    member amount : ::Float64, "amount", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The unit that the monetary amount is given in.
    member unit : (AWS::FreeTier::CurrencyCode | ::String), "unit", converter: AWS::FreeTier::Converters::CurrencyCode, required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the requested resource cannot be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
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

  class UpgradeAccountPlanRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The target account plan type. This makes it explicit about the change
    # and latest value of the `accountPlanType`.
    member account_plan_type : (AWS::FreeTier::AccountPlanType | ::String), "accountPlanType", converter: AWS::FreeTier::Converters::AccountPlanType, required: true

    define_shape_methods
  end

  class UpgradeAccountPlanResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier that identifies the account.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The type of plan for the account.
    member account_plan_type : (AWS::FreeTier::AccountPlanType | ::String), "accountPlanType", converter: AWS::FreeTier::Converters::AccountPlanType, required: true

    # **Required.**
    # This indicates the latest state of the account plan within its
    # lifecycle.
    member account_plan_status : (AWS::FreeTier::AccountPlanStatus | ::String), "accountPlanStatus", converter: AWS::FreeTier::Converters::AccountPlanStatus, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
