require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LexModelsV2
  # The active context used in the test execution.
  class ActiveContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of active context.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Provides settings that enable advanced recognition settings for slot
  # values.
  class AdvancedRecognitionSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables using the slot values as a custom vocabulary for recognizing
    # user utterances.
    member audio_recognition_strategy : (AWS::LexModelsV2::AudioRecognitionStrategy | ::String), "audioRecognitionStrategy", converter: AWS::LexModelsV2::Converters::AudioRecognitionStrategy

    define_shape_methods
  end

  # The information about the agent turn in a test set execution.
  class AgentTurnResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The expected agent prompt for the agent turn in a test set execution.
    member expected_agent_prompt : ::String, "expectedAgentPrompt", required: true

    # The actual agent prompt for the agent turn in a test set execution.
    member actual_agent_prompt : ::String, "actualAgentPrompt"

    member error_details : AWS::LexModelsV2::ExecutionErrorDetails, "errorDetails"

    # The actual elicited slot for the agent turn in a test set execution.
    member actual_elicited_slot : ::String, "actualElicitedSlot"

    # The actual intent for the agent turn in a test set execution.
    member actual_intent : ::String, "actualIntent"

    define_shape_methods
  end

  # The specification of an agent turn.
  class AgentTurnSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The agent prompt for the agent turn in a test set.
    member agent_prompt : ::String, "agentPrompt", required: true

    define_shape_methods
  end

  # Filters responses returned by the `ListAggregatedUtterances` operation.
  class AggregatedUtterancesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to filter the utterance list.
    member name : (AWS::LexModelsV2::AggregatedUtterancesFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::AggregatedUtterancesFilterName, required: true

    # **Required.**
    # The value to use for filtering the list of bots.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for the filter. Specify `EQ` when the
    # `ListAggregatedUtterances` operation should return only utterances
    # that equal the specified value. Specify `CO` when the
    # `ListAggregatedUtterances` operation should return utterances that
    # contain the specified value.
    member operator : (AWS::LexModelsV2::AggregatedUtterancesFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::AggregatedUtterancesFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AggregatedUtterancesFilterName, AggregatedUtterancesFilterName,
    {Utterance, "Utterance", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AggregatedUtterancesFilterOperator, AggregatedUtterancesFilterOperator,
    {Contains, "CO", ""},
    {Equals, "EQ", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AggregatedUtterancesSortAttribute, AggregatedUtterancesSortAttribute,
    {HitCount, "HitCount", ""},
    {MissedCount, "MissedCount", ""},
  )

  # Specifies attributes for sorting a list of utterances.
  class AggregatedUtterancesSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The utterance attribute to sort by.
    member attribute : (AWS::LexModelsV2::AggregatedUtterancesSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::AggregatedUtterancesSortAttribute, required: true

    # **Required.**
    # Specifies whether to sort the aggregated utterances in ascending or
    # descending order.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  # Provides summary information for aggregated utterances. The
  # `ListAggregatedUtterances` operations combines all instances of the same
  # utterance into a single aggregated summary.
  class AggregatedUtterancesSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text of the utterance. If the utterance was used with the
    # `RecognizeUtterance` operation, the text is the transcription of the
    # audio utterance.
    member utterance : ::String, "utterance"

    # The number of times that the utterance was detected by Amazon Lex
    # during the time period. When an utterance is detected, it activates an
    # intent or a slot.
    member hit_count : ::Int32, "hitCount"

    # The number of times that the utterance was missed by Amazon Lex An
    # utterance is missed when it doesn't activate an intent or slot.
    member missed_count : ::Int32, "missedCount"

    # The date and time that the utterance was first recorded in the time
    # window for aggregation. An utterance may have been sent to Amazon Lex
    # before that time, but only utterances within the time window are
    # counted.
    member utterance_first_recorded_in_aggregation_duration : ::Time, "utteranceFirstRecordedInAggregationDuration", converter: AWS::JSON::EpochSecondsConverter

    # The last date and time that an utterance was recorded in the time
    # window for aggregation. An utterance may be sent to Amazon Lex after
    # that time, but only utterances within the time window are counted.
    member utterance_last_recorded_in_aggregation_duration : ::Time, "utteranceLastRecordedInAggregationDuration", converter: AWS::JSON::EpochSecondsConverter

    # Aggregated utterance data may contain utterances from versions of your
    # bot that have since been deleted. When the aggregated contains this
    # kind of data, this field is set to true.
    member contains_data_from_deleted_resources : ::Bool, "containsDataFromDeletedResources"

    define_shape_methods
  end

  # Specifies the allowed input types.
  class AllowedInputTypes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether audio input is allowed.
    member allow_audio_input : ::Bool, "allowAudioInput", required: true

    # **Required.**
    # Indicates whether DTMF input is allowed.
    member allow_dtmf_input : ::Bool, "allowDTMFInput", required: true

    define_shape_methods
  end

  # The scope of analysis to perform on the bot.
  #
  # Valid values include:
  #
  # - `BotLocale`
  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalysisScope, AnalysisScope,
    {BotLocale, "BotLocale", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsBinByName, AnalyticsBinByName,
    {ConversationStartTime, "ConversationStartTime", ""},
    {UtteranceTimestamp, "UtteranceTimestamp", ""},
  )

  # Contains the time metric, interval, and method by which to bin the
  # analytics data.
  class AnalyticsBinBySpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the time metric by which to bin the analytics data.
    member name : (AWS::LexModelsV2::AnalyticsBinByName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsBinByName, required: true

    # **Required.**
    # Specifies the interval of time by which to bin the analytics data.
    member interval : (AWS::LexModelsV2::AnalyticsInterval | ::String), "interval", converter: AWS::LexModelsV2::Converters::AnalyticsInterval, required: true

    # Specifies whether to bin the analytics data in ascending or descending
    # order. If this field is left blank, the default order is by the key of
    # the bin in descending order.
    member order : (AWS::LexModelsV2::AnalyticsSortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::AnalyticsSortOrder

    define_shape_methods
  end

  # An object containing the criterion by which to bin the results and the
  # value that defines that bin.
  class AnalyticsBinKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The criterion by which to bin the results.
    member name : (AWS::LexModelsV2::AnalyticsBinByName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsBinByName

    # The value of the criterion that defines the bin.
    member value : ::Int64, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsCommonFilterName, AnalyticsCommonFilterName,
    {BotAliasId, "BotAliasId", ""},
    {BotVersion, "BotVersion", ""},
    {LocaleId, "LocaleId", ""},
    {Modality, "Modality", ""},
    {Channel, "Channel", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsFilterOperator, AnalyticsFilterOperator,
    {Equals, "EQ", ""},
    {GreaterThan, "GT", ""},
    {LessThan, "LT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsIntentField, AnalyticsIntentField,
    {IntentName, "IntentName", ""},
    {IntentEndState, "IntentEndState", ""},
    {IntentLevel, "IntentLevel", ""},
  )

  # Contains fields describing a condition by which to filter the intents.
  # The expression may be understood as `name` `operator` `values`. For
  # example:
  #
  # - `IntentName CO Book` – The intent name contains the string "Book."
  # - `BotVersion EQ 2` – The bot version is equal to two.
  #
  # The operators that each filter supports are listed below:
  #
  # - `BotAlias` – `EQ`.
  # - `BotVersion` – `EQ`.
  # - `LocaleId` – `EQ`.
  # - `Modality` – `EQ`.
  # - `Channel` – `EQ`.
  # - `SessionId` – `EQ`.
  # - `OriginatingRequestId` – `EQ`.
  # - `IntentName` – `EQ`, `CO`.
  # - `IntentEndState` – `EQ`, `CO`.
  class AnalyticsIntentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The category by which to filter the intents. The descriptions for each
    # option are as follows:
    #
    # - `BotAlias` – The name of the bot alias.
    # - `BotVersion` – The version of the bot.
    # - `LocaleId` – The locale of the bot.
    # - `Modality` – The modality of the session with the bot (audio,
    #   DTMF, or text).
    # - `Channel` – The channel that the bot is integrated with.
    # - `SessionId` – The identifier of the session with the bot.
    # - `OriginatingRequestId` – The identifier of the first request in a
    #   session.
    # - `IntentName` – The name of the intent.
    # - `IntentEndState` – The final state of the intent.
    member name : (AWS::LexModelsV2::AnalyticsIntentFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsIntentFilterName, required: true

    # **Required.**
    # The operation by which to filter the category. The following
    # operations are possible:
    #
    # - `CO` – Contains
    # - `EQ` – Equals
    # - `GT` – Greater than
    # - `LT` – Less than
    #
    # The operators that each filter supports are listed below:
    #
    # - `BotAlias` – `EQ`.
    # - `BotVersion` – `EQ`.
    # - `LocaleId` – `EQ`.
    # - `Modality` – `EQ`.
    # - `Channel` – `EQ`.
    # - `SessionId` – `EQ`.
    # - `OriginatingRequestId` – `EQ`.
    # - `IntentName` – `EQ`, `CO`.
    # - `IntentEndState` – `EQ`, `CO`.
    member operator : (AWS::LexModelsV2::AnalyticsFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::AnalyticsFilterOperator, required: true

    # **Required.**
    # An array containing the values of the category by which to apply the
    # operator to filter the results. You can provide multiple values if the
    # operator is `EQ` or `CO`. If you provide multiple values, you filter
    # for results that equal/contain any of the values. For example, if the
    # `name`, `operator`, and `values` fields are `Modality`, `EQ`, and
    # `[Speech, Text]`, the operation filters for results where the modality
    # was either `Speech` or `Text`.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsIntentFilterName, AnalyticsIntentFilterName,
    {BotAliasId, "BotAliasId", ""},
    {BotVersion, "BotVersion", ""},
    {LocaleId, "LocaleId", ""},
    {Modality, "Modality", ""},
    {Channel, "Channel", ""},
    {SessionId, "SessionId", ""},
    {OriginatingRequestId, "OriginatingRequestId", ""},
    {IntentName, "IntentName", ""},
    {IntentEndState, "IntentEndState", ""},
  )

  # Contains the category by which the intent analytics were grouped and a
  # member of that category.
  class AnalyticsIntentGroupByKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A category by which the intent analytics were grouped.
    member name : (AWS::LexModelsV2::AnalyticsIntentField | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsIntentField

    # A member of the category by which the intent analytics were grouped.
    member value : ::String, "value"

    define_shape_methods
  end

  # Contains the category by which to group the intents.
  class AnalyticsIntentGroupBySpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to group the intent stages by their name or their
    # end state.
    member name : (AWS::LexModelsV2::AnalyticsIntentField | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsIntentField, required: true

    define_shape_methods
  end

  # Contains the metric and the summary statistic you want to calculate, and
  # the order in which to sort the results, for the intents in the bot.
  class AnalyticsIntentMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metric for which you want to get intent summary statistics.
    #
    # - `Count` – The number of times the intent was invoked.
    # - `Success` – The number of times the intent succeeded.
    # - `Failure` – The number of times the intent failed.
    # - `Switched` – The number of times there was a switch to a different
    #   intent.
    # - `Dropped` – The number of times the user dropped the intent.
    member name : (AWS::LexModelsV2::AnalyticsIntentMetricName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsIntentMetricName, required: true

    # **Required.**
    # The summary statistic to calculate.
    #
    # - `Sum` – The total count for the category you provide in `name`.
    # - `Average` – The total count divided by the number of intents in
    #   the category you provide in `name`.
    # - `Max` – The highest count in the category you provide in `name`.
    member statistic : (AWS::LexModelsV2::AnalyticsMetricStatistic | ::String), "statistic", converter: AWS::LexModelsV2::Converters::AnalyticsMetricStatistic, required: true

    # Specifies whether to sort the results in ascending or descending
    # order.
    member order : (AWS::LexModelsV2::AnalyticsSortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::AnalyticsSortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsIntentMetricName, AnalyticsIntentMetricName,
    {Count, "Count", ""},
    {Success, "Success", ""},
    {Failure, "Failure", ""},
    {Switched, "Switched", ""},
    {Dropped, "Dropped", ""},
  )

  # An object containing the results for the intent metric you requested.
  class AnalyticsIntentMetricResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metric that you requested. See [Key
    # definitions](https://docs.aws.amazon.com/lexv2/latest/dg/analytics-key-definitions.html)
    # for more details about these metrics.
    #
    # - `Count` – The number of times the intent was invoked.
    # - `Success` – The number of times the intent succeeded.
    # - `Failure` – The number of times the intent failed.
    # - `Switched` – The number of times there was a switch to a different
    #   intent.
    # - `Dropped` – The number of times the user dropped the intent.
    member name : (AWS::LexModelsV2::AnalyticsIntentMetricName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsIntentMetricName

    # The statistic that you requested to calculate.
    #
    # - `Sum` – The total count for the category you provide in `name`.
    # - `Average` – The total count divided by the number of intents in
    #   the category you provide in `name`.
    # - `Max` – The highest count in the category you provide in `name`.
    member statistic : (AWS::LexModelsV2::AnalyticsMetricStatistic | ::String), "statistic", converter: AWS::LexModelsV2::Converters::AnalyticsMetricStatistic

    # The value of the summary statistic for the metric that you requested.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # An object containing information about the requested path.
  class AnalyticsIntentNodeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the intent at the end of the requested path.
    member intent_name : ::String, "intentName"

    # The path.
    member intent_path : ::String, "intentPath"

    # The total number of sessions that follow the given path to the given
    # intent.
    member intent_count : ::Int32, "intentCount"

    # The number of intents up to and including the requested path.
    member intent_level : ::Int32, "intentLevel"

    # Specifies whether the node is the end of a path (`Exit`) or not
    # (`Inner`).
    member node_type : (AWS::LexModelsV2::AnalyticsNodeType | ::String), "nodeType", converter: AWS::LexModelsV2::Converters::AnalyticsNodeType

    define_shape_methods
  end

  # An object containing the results for the intent metrics you requested
  # and the bin and/or group(s) they refer to, if applicable.
  class AnalyticsIntentResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects containing the criteria you requested for binning
    # results and the values of the bins.
    member bin_keys : ::Array(AWS::LexModelsV2::AnalyticsBinKey), "binKeys"

    # A list of objects containing the criteria you requested for grouping
    # results and the values of the groups.
    member group_by_keys : ::Array(AWS::LexModelsV2::AnalyticsIntentGroupByKey), "groupByKeys"

    # A list of objects, each of which contains a metric you want to list,
    # the statistic for the metric you want to return, and the method by
    # which to organize the results.
    member metrics_results : ::Array(AWS::LexModelsV2::AnalyticsIntentMetricResult), "metricsResults"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsIntentStageField, AnalyticsIntentStageField,
    {IntentStageName, "IntentStageName", ""},
    {SwitchedToIntent, "SwitchedToIntent", ""},
  )

  # Contains fields describing a condition by which to filter the intent
  # stages. The expression may be understood as `name` `operator` `values`.
  # For example:
  #
  # - `IntentName CO Book` – The intent name contains the string "Book."
  # - `BotVersion EQ 2` – The bot version is equal to two.
  #
  # The operators that each filter supports are listed below:
  #
  # - `BotAlias` – `EQ`.
  # - `BotVersion` – `EQ`.
  # - `LocaleId` – `EQ`.
  # - `Modality` – `EQ`.
  # - `Channel` – `EQ`.
  # - `SessionId` – `EQ`.
  # - `OriginatingRequestId` – `EQ`.
  # - `IntentName` – `EQ`, `CO`.
  # - `IntentStageName` – `EQ`, `CO`.
  class AnalyticsIntentStageFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The category by which to filter the intent stages. The descriptions
    # for each option are as follows:
    #
    # - `BotAlias` – The name of the bot alias.
    # - `BotVersion` – The version of the bot.
    # - `LocaleId` – The locale of the bot.
    # - `Modality` – The modality of the session with the bot (audio,
    #   DTMF, or text).
    # - `Channel` – The channel that the bot is integrated with.
    # - `SessionId` – The identifier of the session with the bot.
    # - `OriginatingRequestId` – The identifier of the first request in a
    #   session.
    # - `IntentName` – The name of the intent.
    # - `IntentStageName` – The stage in the intent.
    member name : (AWS::LexModelsV2::AnalyticsIntentStageFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsIntentStageFilterName, required: true

    # **Required.**
    # The operation by which to filter the category. The following
    # operations are possible:
    #
    # - `CO` – Contains
    # - `EQ` – Equals
    # - `GT` – Greater than
    # - `LT` – Less than
    #
    # The operators that each filter supports are listed below:
    #
    # - `BotAlias` – `EQ`.
    # - `BotVersion` – `EQ`.
    # - `LocaleId` – `EQ`.
    # - `Modality` – `EQ`.
    # - `Channel` – `EQ`.
    # - `SessionId` – `EQ`.
    # - `OriginatingRequestId` – `EQ`.
    # - `IntentName` – `EQ`, `CO`.
    # - `IntentStageName` – `EQ`, `CO`.
    member operator : (AWS::LexModelsV2::AnalyticsFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::AnalyticsFilterOperator, required: true

    # **Required.**
    # An array containing the values of the category by which to apply the
    # operator to filter the results. You can provide multiple values if the
    # operator is `EQ` or `CO`. If you provide multiple values, you filter
    # for results that equal/contain any of the values. For example, if the
    # `name`, `operator`, and `values` fields are `Modality`, `EQ`, and
    # `[Speech, Text]`, the operation filters for results where the modality
    # was either `Speech` or `Text`.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsIntentStageFilterName, AnalyticsIntentStageFilterName,
    {BotAliasId, "BotAliasId", ""},
    {BotVersion, "BotVersion", ""},
    {LocaleId, "LocaleId", ""},
    {Modality, "Modality", ""},
    {Channel, "Channel", ""},
    {SessionId, "SessionId", ""},
    {OriginatingRequestId, "OriginatingRequestId", ""},
    {IntentName, "IntentName", ""},
    {IntentStageName, "IntentStageName", ""},
  )

  # Contains the category by which the intent stage analytics and the values
  # for that category were grouped.
  class AnalyticsIntentStageGroupByKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A category by which the intent stage analytics were grouped.
    member name : (AWS::LexModelsV2::AnalyticsIntentStageField | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsIntentStageField

    # A member of the category by which the intent stage analytics were
    # grouped.
    member value : ::String, "value"

    define_shape_methods
  end

  # Contains the category by which to group the intent stages.
  class AnalyticsIntentStageGroupBySpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to group the intent stages by their name or the
    # intent to which the session was switched.
    member name : (AWS::LexModelsV2::AnalyticsIntentStageField | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsIntentStageField, required: true

    define_shape_methods
  end

  # Contains the metric and the summary statistic you want to calculate, and
  # the order in which to sort the results, for the intent stages across the
  # user sessions with the bot.
  class AnalyticsIntentStageMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metric for which you want to get intent stage summary statistics.
    # See [Key
    # definitions](https://docs.aws.amazon.com/lexv2/latest/dg/analytics-key-definitions.html)
    # for more details about these metrics.
    #
    # - `Count` – The number of times the intent stage occurred.
    # - `Success` – The number of times the intent stage succeeded.
    # - `Failure` – The number of times the intent stage failed.
    # - `Dropped` – The number of times the user dropped the intent stage.
    # - `Retry` – The number of times the bot tried to elicit a response
    #   from the user at this stage.
    member name : (AWS::LexModelsV2::AnalyticsIntentStageMetricName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsIntentStageMetricName, required: true

    # **Required.**
    # The summary statistic to calculate.
    #
    # - `Sum` – The total count for the category you provide in `name`.
    # - `Average` – The total count divided by the number of intent stages
    #   in the category you provide in `name`.
    # - `Max` – The highest count in the category you provide in `name`.
    member statistic : (AWS::LexModelsV2::AnalyticsMetricStatistic | ::String), "statistic", converter: AWS::LexModelsV2::Converters::AnalyticsMetricStatistic, required: true

    # Specifies whether to sort the results in ascending or descending order
    # of the summary statistic (`value` in the response).
    member order : (AWS::LexModelsV2::AnalyticsSortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::AnalyticsSortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsIntentStageMetricName, AnalyticsIntentStageMetricName,
    {Count, "Count", ""},
    {Success, "Success", ""},
    {Failed, "Failed", ""},
    {Dropped, "Dropped", ""},
    {Retry, "Retry", ""},
  )

  # An object containing the results for an intent stage metric you
  # requested.
  class AnalyticsIntentStageMetricResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metric that you requested.
    #
    # - `Count` – The number of times the intent stage occurred.
    # - `Success` – The number of times the intent stage succeeded.
    # - `Failure` – The number of times the intent stage failed.
    # - `Dropped` – The number of times the user dropped the intent stage.
    # - `Retry` – The number of times the bot tried to elicit a response
    #   from the user at this stage.
    member name : (AWS::LexModelsV2::AnalyticsIntentStageMetricName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsIntentStageMetricName

    # The summary statistic that you requested to calculate.
    #
    # - `Sum` – The total count for the category you provide in `name`.
    # - `Average` – The total count divided by the number of intent stages
    #   in the category you provide in `name`.
    # - `Max` – The highest count in the category you provide in `name`.
    member statistic : (AWS::LexModelsV2::AnalyticsMetricStatistic | ::String), "statistic", converter: AWS::LexModelsV2::Converters::AnalyticsMetricStatistic

    # The value of the summary statistic for the metric that you requested.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # An object containing the results for the intent stage metrics you
  # requested and the bin and/or group they refer to, if applicable.
  class AnalyticsIntentStageResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects containing the criteria you requested for binning
    # results and the values of the bins.
    member bin_keys : ::Array(AWS::LexModelsV2::AnalyticsBinKey), "binKeys"

    # A list of objects containing the criteria you requested for grouping
    # results and the values of the bins.
    member group_by_keys : ::Array(AWS::LexModelsV2::AnalyticsIntentStageGroupByKey), "groupByKeys"

    # A list of objects, each of which contains a metric you want to list,
    # the statistic for the metric you want to return, and the method by
    # which to organize the results.
    member metrics_results : ::Array(AWS::LexModelsV2::AnalyticsIntentStageMetricResult), "metricsResults"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsInterval, AnalyticsInterval,
    {OneHour, "OneHour", ""},
    {OneDay, "OneDay", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsMetricStatistic, AnalyticsMetricStatistic,
    {Sum, "Sum", ""},
    {Avg, "Avg", ""},
    {Max, "Max", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsModality, AnalyticsModality,
    {Speech, "Speech", ""},
    {Text, "Text", ""},
    {Dtmf, "DTMF", ""},
    {MultiMode, "MultiMode", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsNodeType, AnalyticsNodeType,
    {Inner, "Inner", ""},
    {Exit, "Exit", ""},
  )

  # Contains fields describing a condition by which to filter the paths. The
  # expression may be understood as `name` `operator` `values`. For example:
  #
  # - `LocaleId EQ en` – The locale is "en".
  # - `BotVersion EQ 2` – The bot version is equal to two.
  #
  # The operators that each filter supports are listed below:
  #
  # - `BotAlias` – `EQ`.
  # - `BotVersion` – `EQ`.
  # - `LocaleId` – `EQ`.
  # - `Modality` – `EQ`.
  # - `Channel` – `EQ`.
  class AnalyticsPathFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The category by which to filter the intent paths. The descriptions for
    # each option are as follows:
    #
    # - `BotAlias` – The name of the bot alias.
    # - `BotVersion` – The version of the bot.
    # - `LocaleId` – The locale of the bot.
    # - `Modality` – The modality of the session with the bot (audio,
    #   DTMF, or text).
    # - `Channel` – The channel that the bot is integrated with.
    member name : (AWS::LexModelsV2::AnalyticsCommonFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsCommonFilterName, required: true

    # **Required.**
    # The operation by which to filter the category. The following
    # operations are possible:
    #
    # - `CO` – Contains
    # - `EQ` – Equals
    # - `GT` – Greater than
    # - `LT` – Less than
    #
    # The operators that each filter supports are listed below:
    #
    # - `BotAlias` – `EQ`.
    # - `BotVersion` – `EQ`.
    # - `LocaleId` – `EQ`.
    # - `Modality` – `EQ`.
    # - `Channel` – `EQ`.
    member operator : (AWS::LexModelsV2::AnalyticsFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::AnalyticsFilterOperator, required: true

    # **Required.**
    # An array containing the values of the category by which to apply the
    # operator to filter the results. You can provide multiple values if the
    # operator is `EQ` or `CO`. If you provide multiple values, you filter
    # for results that equal/contain any of the values. For example, if the
    # `name`, `operator`, and `values` fields are `Modality`, `EQ`, and
    # `[Speech, Text]`, the operation filters for results where the modality
    # was either `Speech` or `Text`.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsSessionField, AnalyticsSessionField,
    {ConversationEndState, "ConversationEndState", ""},
    {LocaleId, "LocaleId", ""},
  )

  # Contains fields describing a condition by which to filter the sessions.
  # The expression may be understood as `name` `operator` `values`. For
  # example:
  #
  # - `LocaleId EQ en` – The locale is "en".
  # - `Duration GT 200` – The duration is greater than 200 seconds.
  #
  # The operators that each filter supports are listed below:
  #
  # - `BotAlias` – `EQ`.
  # - `BotVersion` – `EQ`.
  # - `LocaleId` – `EQ`.
  # - `Modality` – `EQ`.
  # - `Channel` – `EQ`.
  # - `Duration` – `EQ`, `GT`, `LT`.
  # - `conversationEndState` – `EQ`, `CO`.
  # - `SessionId` – `EQ`.
  # - `OriginatingRequestId` – `EQ`.
  # - `IntentPath` – `EQ`.
  class AnalyticsSessionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The category by which to filter the sessions. The descriptions for
    # each option are as follows:
    #
    # - `BotAlias` – The name of the bot alias.
    # - `BotVersion` – The version of the bot.
    # - `LocaleId` – The locale of the bot.
    # - `Modality` – The modality of the session with the bot (audio,
    #   DTMF, or text).
    # - `Channel` – The channel that the bot is integrated with.
    # - `Duration` – The duration of the session.
    # - `conversationEndState` – The final state of the session.
    # - `SessionId` – The identifier of the session with the bot.
    # - `OriginatingRequestId` – The identifier of the first request in a
    #   session.
    # - `IntentPath` – The order of intents taken in a session.
    member name : (AWS::LexModelsV2::AnalyticsSessionFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsSessionFilterName, required: true

    # **Required.**
    # The operation by which to filter the category. The following
    # operations are possible:
    #
    # - `CO` – Contains
    # - `EQ` – Equals
    # - `GT` – Greater than
    # - `LT` – Less than
    #
    # The operators that each filter supports are listed below:
    #
    # - `BotAlias` – `EQ`.
    # - `BotVersion` – `EQ`.
    # - `LocaleId` – `EQ`.
    # - `Modality` – `EQ`.
    # - `Channel` – `EQ`.
    # - `Duration` – `EQ`, `GT`, `LT`.
    # - `conversationEndState` – `EQ`, `CO`.
    # - `SessionId` – `EQ`.
    # - `OriginatingRequestId` – `EQ`.
    # - `IntentPath` – `EQ`.
    member operator : (AWS::LexModelsV2::AnalyticsFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::AnalyticsFilterOperator, required: true

    # **Required.**
    # An array containing the values of the category by which to apply the
    # operator to filter the results. You can provide multiple values if the
    # operator is `EQ` or `CO`. If you provide multiple values, you filter
    # for results that equal/contain any of the values. For example, if the
    # `name`, `operator`, and `values` fields are `Modality`, `EQ`, and
    # `[Speech, Text]`, the operation filters for results where the modality
    # was either `Speech` or `Text`.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsSessionFilterName, AnalyticsSessionFilterName,
    {BotAliasId, "BotAliasId", ""},
    {BotVersion, "BotVersion", ""},
    {LocaleId, "LocaleId", ""},
    {Modality, "Modality", ""},
    {Channel, "Channel", ""},
    {Duration, "Duration", ""},
    {ConversationEndState, "ConversationEndState", ""},
    {SessionId, "SessionId", ""},
    {OriginatingRequestId, "OriginatingRequestId", ""},
    {IntentPath, "IntentPath", ""},
  )

  # Contains the category by which the session analytics were grouped and a
  # member of that category.
  class AnalyticsSessionGroupByKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category by which the session analytics were grouped.
    member name : (AWS::LexModelsV2::AnalyticsSessionField | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsSessionField

    # A member of the category by which the session analytics were grouped.
    member value : ::String, "value"

    define_shape_methods
  end

  # Contains the category by which to group the sessions.
  class AnalyticsSessionGroupBySpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to group the session by their end state or their
    # locale.
    member name : (AWS::LexModelsV2::AnalyticsSessionField | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsSessionField, required: true

    define_shape_methods
  end

  # Contains the metric and the summary statistic you want to calculate, and
  # the order in which to sort the results, for the user sessions with the
  # bot.
  class AnalyticsSessionMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metric for which you want to get session summary statistics.
    #
    # - `Count` – The number of sessions.
    # - `Success` – The number of sessions that succeeded.
    # - `Failure` – The number of sessions that failed.
    # - `Dropped` – The number of sessions that the user dropped.
    # - `Duration` – The duration of sessions.
    # - `TurnsPerSession` – The number of turns in the sessions.
    # - `Concurrency` – The number of sessions occurring in the same
    #   period of time.
    member name : (AWS::LexModelsV2::AnalyticsSessionMetricName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsSessionMetricName, required: true

    # **Required.**
    # The summary statistic to calculate.
    #
    # - `Sum` – The total count for the category you provide in `name`.
    # - `Average` – The total count divided by the number of sessions in
    #   the category you provide in `name`.
    # - `Max` – The highest count in the category you provide in `name`.
    member statistic : (AWS::LexModelsV2::AnalyticsMetricStatistic | ::String), "statistic", converter: AWS::LexModelsV2::Converters::AnalyticsMetricStatistic, required: true

    # Specifies whether to sort the results in ascending or descending
    # order.
    member order : (AWS::LexModelsV2::AnalyticsSortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::AnalyticsSortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsSessionMetricName, AnalyticsSessionMetricName,
    {Count, "Count", ""},
    {Success, "Success", ""},
    {Failure, "Failure", ""},
    {Dropped, "Dropped", ""},
    {Duration, "Duration", ""},
    {TurnsPerConversation, "TurnsPerConversation", ""},
    {Concurrency, "Concurrency", ""},
  )

  # An object containing the results for a session metric you requested.
  class AnalyticsSessionMetricResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metric that you requested.
    #
    # - `Count` – The number of sessions.
    # - `Success` – The number of sessions that succeeded.
    # - `Failure` – The number of sessions that failed.
    # - `Dropped` – The number of sessions that the user dropped.
    # - `Duration` – The duration of sessions.
    # - `TurnPersession` – The number of turns in the sessions.
    # - `Concurrency` – The number of sessions occurring in the same
    #   period of time.
    member name : (AWS::LexModelsV2::AnalyticsSessionMetricName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsSessionMetricName

    # The summary statistic that you requested to calculate.
    #
    # - `Sum` – The total count for the category you provide in `name`.
    # - `Average` – The total count divided by the number of sessions in
    #   the category you provide in `name`.
    # - `Max` – The highest count in the category you provide in `name`.
    member statistic : (AWS::LexModelsV2::AnalyticsMetricStatistic | ::String), "statistic", converter: AWS::LexModelsV2::Converters::AnalyticsMetricStatistic

    # The value of the summary statistic for the metric that you requested.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # An object containing the results for the session metrics you requested
  # and the bin and/or group(s) they refer to, if applicable.
  class AnalyticsSessionResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects containing the criteria you requested for binning
    # results and the values of the bins.
    member bin_keys : ::Array(AWS::LexModelsV2::AnalyticsBinKey), "binKeys"

    # A list of objects containing the criteria you requested for grouping
    # results and the values of the bins.
    member group_by_keys : ::Array(AWS::LexModelsV2::AnalyticsSessionGroupByKey), "groupByKeys"

    # A list of objects, each of which contains a metric you want to list,
    # the statistic for the metric you want to return, and the method by
    # which to organize the results.
    member metrics_results : ::Array(AWS::LexModelsV2::AnalyticsSessionMetricResult), "metricsResults"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsSessionSortByName, AnalyticsSessionSortByName,
    {ConversationStartTime, "ConversationStartTime", ""},
    {NumberOfTurns, "NumberOfTurns", ""},
    {Duration, "Duration", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsSortOrder, AnalyticsSortOrder,
    {Ascending, "Ascending", ""},
    {Descending, "Descending", ""},
  )

  # An object that specifies the last used intent at the time of the
  # utterance as an attribute to return.
  class AnalyticsUtteranceAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An attribute to return. The only available attribute is the intent
    # that the bot mapped the utterance to.
    member name : (AWS::LexModelsV2::AnalyticsUtteranceAttributeName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsUtteranceAttributeName, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsUtteranceAttributeName, AnalyticsUtteranceAttributeName,
    {LastUsedIntent, "LastUsedIntent", ""},
  )

  # An object containing the intent that the bot mapped the utterance to.
  class AnalyticsUtteranceAttributeResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The intent that the bot mapped the utterance to.
    member last_used_intent : ::String, "lastUsedIntent"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsUtteranceField, AnalyticsUtteranceField,
    {UtteranceText, "UtteranceText", ""},
    {UtteranceState, "UtteranceState", ""},
  )

  # Contains fields describing a condition by which to filter the
  # utterances. The expression may be understood as `name` `operator`
  # `values`. For example:
  #
  # - `LocaleId EQ Book` – The locale is the string "en".
  # - `UtteranceText CO help` – The text of the utterance contains the
  #   string "help".
  #
  # The operators that each filter supports are listed below:
  #
  # - `BotAlias` – `EQ`.
  # - `BotVersion` – `EQ`.
  # - `LocaleId` – `EQ`.
  # - `Modality` – `EQ`.
  # - `Channel` – `EQ`.
  # - `SessionId` – `EQ`.
  # - `OriginatingRequestId` – `EQ`.
  # - `UtteranceState` – `EQ`.
  # - `UtteranceText` – `EQ`, `CO`.
  class AnalyticsUtteranceFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The category by which to filter the utterances. The descriptions for
    # each option are as follows:
    #
    # - `BotAlias` – The name of the bot alias.
    # - `BotVersion` – The version of the bot.
    # - `LocaleId` – The locale of the bot.
    # - `Modality` – The modality of the session with the bot (audio,
    #   DTMF, or text).
    # - `Channel` – The channel that the bot is integrated with.
    # - `SessionId` – The identifier of the session with the bot.
    # - `OriginatingRequestId` – The identifier of the first request in a
    #   session.
    # - `UtteranceState` – The state of the utterance.
    # - `UtteranceText` – The text in the utterance.
    member name : (AWS::LexModelsV2::AnalyticsUtteranceFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsUtteranceFilterName, required: true

    # **Required.**
    # The operation by which to filter the category. The following
    # operations are possible:
    #
    # - `CO` – Contains
    # - `EQ` – Equals
    # - `GT` – Greater than
    # - `LT` – Less than
    #
    # The operators that each filter supports are listed below:
    #
    # - `BotAlias` – `EQ`.
    # - `BotVersion` – `EQ`.
    # - `LocaleId` – `EQ`.
    # - `Modality` – `EQ`.
    # - `Channel` – `EQ`.
    # - `SessionId` – `EQ`.
    # - `OriginatingRequestId` – `EQ`.
    # - `UtteranceState` – `EQ`.
    # - `UtteranceText` – `EQ`, `CO`.
    member operator : (AWS::LexModelsV2::AnalyticsFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::AnalyticsFilterOperator, required: true

    # **Required.**
    # An array containing the values of the category by which to apply the
    # operator to filter the results. You can provide multiple values if the
    # operator is `EQ` or `CO`. If you provide multiple values, you filter
    # for results that equal/contain any of the values. For example, if the
    # `name`, `operator`, and `values` fields are `Modality`, `EQ`, and
    # `[Speech, Text]`, the operation filters for results where the modality
    # was either `Speech` or `Text`.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsUtteranceFilterName, AnalyticsUtteranceFilterName,
    {BotAliasId, "BotAliasId", ""},
    {BotVersion, "BotVersion", ""},
    {LocaleId, "LocaleId", ""},
    {Modality, "Modality", ""},
    {Channel, "Channel", ""},
    {SessionId, "SessionId", ""},
    {OriginatingRequestId, "OriginatingRequestId", ""},
    {UtteranceState, "UtteranceState", ""},
    {UtteranceText, "UtteranceText", ""},
  )

  # Contains the category by which the utterance analytics were grouped and
  # the values for that category.
  class AnalyticsUtteranceGroupByKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The category by which the utterance analytics were grouped.
    member name : (AWS::LexModelsV2::AnalyticsUtteranceField | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsUtteranceField

    # A member of the category by which the utterance analytics were
    # grouped.
    member value : ::String, "value"

    define_shape_methods
  end

  # Contains the category by which to group the utterances.
  class AnalyticsUtteranceGroupBySpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to group the utterances by their text or their
    # state.
    member name : (AWS::LexModelsV2::AnalyticsUtteranceField | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsUtteranceField, required: true

    define_shape_methods
  end

  # Contains the metric and the summary statistic you want to calculate, and
  # the order in which to sort the results, for the utterances across the
  # user sessions with the bot.
  class AnalyticsUtteranceMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metric for which you want to get utterance summary statistics.
    #
    # - `Count` – The number of utterances.
    # - `Missed` – The number of utterances that Amazon Lex failed to
    #   recognize.
    # - `Detected` – The number of utterances that Amazon Lex managed to
    #   detect.
    # - `UtteranceTimestamp` – The date and time of the utterance.
    member name : (AWS::LexModelsV2::AnalyticsUtteranceMetricName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsUtteranceMetricName, required: true

    # **Required.**
    # The summary statistic to calculate.
    #
    # - `Sum` – The total count for the category you provide in `name`.
    # - `Average` – The total count divided by the number of utterances in
    #   the category you provide in `name`.
    # - `Max` – The highest count in the category you provide in `name`.
    member statistic : (AWS::LexModelsV2::AnalyticsMetricStatistic | ::String), "statistic", converter: AWS::LexModelsV2::Converters::AnalyticsMetricStatistic, required: true

    # Specifies whether to sort the results in ascending or descending
    # order.
    member order : (AWS::LexModelsV2::AnalyticsSortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::AnalyticsSortOrder

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsUtteranceMetricName, AnalyticsUtteranceMetricName,
    {Count, "Count", ""},
    {Missed, "Missed", ""},
    {Detected, "Detected", ""},
    {UtteranceTimestamp, "UtteranceTimestamp", ""},
  )

  # An object containing the results for the utterance metric you requested.
  class AnalyticsUtteranceMetricResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metric that you requested.
    #
    # - `Count` – The number of utterances.
    # - `Missed` – The number of utterances that Amazon Lex failed to
    #   recognize.
    # - `Detected` – The number of utterances that Amazon Lex managed to
    #   detect.
    # - `UtteranceTimestamp` – The date and time of the utterance.
    member name : (AWS::LexModelsV2::AnalyticsUtteranceMetricName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsUtteranceMetricName

    # The summary statistic that you requested to calculate.
    #
    # - `Sum` – The total count for the category you provide in `name`.
    # - `Average` – The total count divided by the number of utterances in
    #   the category you provide in `name`.
    # - `Max` – The highest count in the category you provide in `name`.
    member statistic : (AWS::LexModelsV2::AnalyticsMetricStatistic | ::String), "statistic", converter: AWS::LexModelsV2::Converters::AnalyticsMetricStatistic

    # The value of the summary statistic for the metric that you requested.
    member value : ::Float64, "value", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # An object containing the results for the utterance metrics you requested
  # and the bin and/or group(s) they refer to, if applicable.
  class AnalyticsUtteranceResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects containing the criteria you requested for binning
    # results and the values of the bins.
    member bin_keys : ::Array(AWS::LexModelsV2::AnalyticsBinKey), "binKeys"

    # A list of objects containing the criteria you requested for grouping
    # results and the values of the bins.
    member group_by_keys : ::Array(AWS::LexModelsV2::AnalyticsUtteranceGroupByKey), "groupByKeys"

    # A list of objects, each of which contains a metric you want to list,
    # the statistic for the metric you want to return, and the method by
    # which to organize the results.
    member metrics_results : ::Array(AWS::LexModelsV2::AnalyticsUtteranceMetricResult), "metricsResults"

    # A list of objects containing information about the last used intent at
    # the time of an utterance.
    member attribute_results : ::Array(AWS::LexModelsV2::AnalyticsUtteranceAttributeResult), "attributeResults"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AnalyticsUtteranceSortByName, AnalyticsUtteranceSortByName,
    {UtteranceTimestamp, "UtteranceTimestamp", ""},
  )

  # Defines the operational mode for Assisted Natural Language
  # Understanding. This enum determines how the enhanced NLU capabilities
  # integrate with standard intent recognition.
  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AssistedNluMode, AssistedNluMode,
    {Primary, "Primary", ""},
    {Fallback, "Fallback", ""},
    {DialogManager, "DialogManager", ""},
  )

  # The object containing information that associates the recommended
  # intent/slot type with a conversation.
  class AssociatedTranscript
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The content of the transcript that meets the search filter criteria.
    # For the JSON format of the transcript, see [Output transcript
    # format](https://docs.aws.amazon.com/lexv2/latest/dg/designing-output-format.html).
    member transcript : ::String, "transcript"

    define_shape_methods
  end

  # Filters to search for the associated transcript.
  class AssociatedTranscriptFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to use for filtering. The allowed names are
    # IntentId and SlotTypeId.
    member name : (AWS::LexModelsV2::AssociatedTranscriptFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::AssociatedTranscriptFilterName, required: true

    # **Required.**
    # The values to use to filter the transcript.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AssociatedTranscriptFilterName, AssociatedTranscriptFilterName,
    {IntentId, "IntentId", ""},
    {SlotTypeId, "SlotTypeId", ""},
  )

  # Specifies the audio and DTMF input specification.
  class AudioAndDTMFInputSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Time for which a bot waits before assuming that the customer isn't
    # going to speak or press a key. This timeout is shared between Audio
    # and DTMF inputs.
    member start_timeout_ms : ::Int32, "startTimeoutMs", required: true

    # Specifies the settings on audio input.
    member audio_specification : AWS::LexModelsV2::AudioSpecification, "audioSpecification"

    # Specifies the settings on DTMF input.
    member dtmf_specification : AWS::LexModelsV2::DTMFSpecification, "dtmfSpecification"

    define_shape_methods
  end

  # Configuration that plays background filler audio during speech-to-speech
  # interactions to mask processing delays and improve the perceived
  # responsiveness of the bot.
  #
  # Audio filler requires `unifiedSpeechSettings` (speech-to-speech) to be
  # enabled on the bot locale when `enabled` is `true`.
  class AudioFillerSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether audio filler playback is enabled for the bot locale.
    # Set to `true` to play filler audio while Amazon Lex processes a user
    # utterance. Set to `false` to disable filler audio.
    member enabled : ::Bool, "enabled", default: false

    # The identifier of the audio filler to play while Amazon Lex processes
    # the user's input. This field is required when `enabled` is `true`.
    member audio_type : (AWS::LexModelsV2::AudioFillerType | ::String), "audioType", converter: AWS::LexModelsV2::Converters::AudioFillerType

    # The time, in milliseconds, to wait after the end of the user's
    # utterance before starting audio filler playback. Valid range is `500`
    # to `5000` milliseconds. If not specified, Amazon Lex uses a default of
    # `2500` milliseconds.
    member start_delay_in_milliseconds : ::Int32, "startDelayInMilliseconds"

    # The minimum time, in milliseconds, that audio filler plays once it has
    # started, even if the bot response becomes ready sooner. Valid range is
    # `1000` to `5000` milliseconds. If not specified, Amazon Lex uses a
    # default of `3000` milliseconds.
    member minimum_play_duration_in_milliseconds : ::Int32, "minimumPlayDurationInMilliseconds"

    # The silent delay, in milliseconds, inserted between the end of audio
    # filler playback and the start of the bot's response. Valid range is
    # `200` to `1000` milliseconds. If not specified, Amazon Lex uses a
    # default of `500` milliseconds.
    member response_delivery_delay_in_milliseconds : ::Int32, "responseDeliveryDelayInMilliseconds"

    define_shape_methods
  end

  # The audio filler identifier played during speech-to-speech interactions.
  # Supported values include melody and typing variants such as
  # `MELODY_CHIPPER_CHIME`, `MELODY_CURIOUS_CRAWL`, `MELODY_RISING_RIPPLE`,
  # `MELODY_PATIENT_PING`, `MELODY_PONDERING_PONG`, `TYPING_KINETIC_KEYS`,
  # and `TYPING_QUIET_QWERTY`.
  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AudioFillerType, AudioFillerType,
    {MelodyChipperChime, "MELODY_CHIPPER_CHIME", ""},
    {MelodyCuriousCrawl, "MELODY_CURIOUS_CRAWL", ""},
    {MelodyRisingRipple, "MELODY_RISING_RIPPLE", ""},
    {MelodyPatientPing, "MELODY_PATIENT_PING", ""},
    {MelodyPonderingPong, "MELODY_PONDERING_PONG", ""},
    {TypingKineticKeys, "TYPING_KINETIC_KEYS", ""},
    {TypingQuietQwerty, "TYPING_QUIET_QWERTY", ""},
  )

  # The location of audio log files collected when conversation logging is
  # enabled for a bot.
  class AudioLogDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket where the audio log files are stored. The IAM
    # role specified in the `roleArn` parameter of the
    # [CreateBot](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_CreateBot.html)
    # operation must have permission to write to this bucket.
    member s3_bucket : AWS::LexModelsV2::S3BucketLogDestination, "s3Bucket", required: true

    define_shape_methods
  end

  # Settings for logging audio of conversations between Amazon Lex and a
  # user. You specify whether to log audio and the Amazon S3 bucket where
  # the audio file is stored.
  class AudioLogSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines whether audio logging in enabled for the bot.
    member enabled : ::Bool, "enabled", default: false, required: true

    # **Required.**
    member destination : AWS::LexModelsV2::AudioLogDestination, "destination", required: true

    # The option to enable selective conversation log capture for audio.
    member selective_logging_enabled : ::Bool, "selectiveLoggingEnabled"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::AudioRecognitionStrategy, AudioRecognitionStrategy,
    {UseSlotValuesAsCustomVocabulary, "UseSlotValuesAsCustomVocabulary", ""},
  )

  # Specifies the audio input specifications.
  class AudioSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Time for how long Amazon Lex waits before speech input is truncated
    # and the speech is returned to application.
    member max_length_ms : ::Int32, "maxLengthMs", required: true

    # **Required.**
    # Time for which a bot waits after the customer stops speaking to assume
    # the utterance is finished.
    member end_timeout_ms : ::Int32, "endTimeoutMs", required: true

    define_shape_methods
  end

  class BatchCreateCustomVocabularyItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot associated with this custom vocabulary.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The identifier of the version of the bot associated with this custom
    # vocabulary.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale where this custom vocabulary
    # is used. The string must match one of the supported locales. For more
    # information, see [Supported
    # Languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # A list of new custom vocabulary items. Each entry must contain a
    # phrase and can optionally contain a displayAs and/or a weight.
    member custom_vocabulary_item_list : ::Array(AWS::LexModelsV2::NewCustomVocabularyItem), "customVocabularyItemList", required: true

    define_shape_methods
  end

  class BatchCreateCustomVocabularyItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot associated with this custom vocabulary.
    member bot_id : ::String, "botId"

    # The identifier of the version of the bot associated with this custom
    # vocabulary.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale where this custom vocabulary
    # is used. The string must match one of the supported locales. For more
    # information, see [Supported
    # Languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId"

    # A list of custom vocabulary items that failed to create during the
    # operation. The reason for the error is contained within each error
    # object.
    member errors : ::Array(AWS::LexModelsV2::FailedCustomVocabularyItem), "errors"

    # A list of custom vocabulary items that were successfully created
    # during the operation.
    member resources : ::Array(AWS::LexModelsV2::CustomVocabularyItem), "resources"

    define_shape_methods
  end

  class BatchDeleteCustomVocabularyItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot associated with this custom vocabulary.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The identifier of the version of the bot associated with this custom
    # vocabulary.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale where this custom vocabulary
    # is used. The string must match one of the supported locales. For more
    # information, see [Supported
    # Languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # A list of custom vocabulary items requested to be deleted. Each entry
    # must contain the unique custom vocabulary entry identifier.
    member custom_vocabulary_item_list : ::Array(AWS::LexModelsV2::CustomVocabularyEntryId), "customVocabularyItemList", required: true

    define_shape_methods
  end

  class BatchDeleteCustomVocabularyItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot associated with this custom vocabulary.
    member bot_id : ::String, "botId"

    # The identifier of the version of the bot associated with this custom
    # vocabulary.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale where this custom vocabulary
    # is used. The string must match one of the supported locales. For more
    # information, see Supported languages
    # (https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId"

    # A list of custom vocabulary items that failed to delete during the
    # operation. The reason for the error is contained within each error
    # object.
    member errors : ::Array(AWS::LexModelsV2::FailedCustomVocabularyItem), "errors"

    # A list of custom vocabulary items that were successfully deleted
    # during the operation.
    member resources : ::Array(AWS::LexModelsV2::CustomVocabularyItem), "resources"

    define_shape_methods
  end

  class BatchUpdateCustomVocabularyItemRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot associated with this custom vocabulary
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The identifier of the version of the bot associated with this custom
    # vocabulary.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale where this custom vocabulary
    # is used. The string must match one of the supported locales. For more
    # information, see [Supported
    # Languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # A list of custom vocabulary items with updated fields. Each entry must
    # contain a phrase and can optionally contain a displayAs and/or a
    # weight.
    member custom_vocabulary_item_list : ::Array(AWS::LexModelsV2::CustomVocabularyItem), "customVocabularyItemList", required: true

    define_shape_methods
  end

  class BatchUpdateCustomVocabularyItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot associated with this custom vocabulary.
    member bot_id : ::String, "botId"

    # The identifier of the version of the bot associated with this custom
    # vocabulary.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale where this custom vocabulary
    # is used. The string must match one of the supported locales. For more
    # information, see [Supported
    # Languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId"

    # A list of custom vocabulary items that failed to update during the
    # operation. The reason for the error is contained within each error
    # object.
    member errors : ::Array(AWS::LexModelsV2::FailedCustomVocabularyItem), "errors"

    # A list of custom vocabulary items that were successfully updated
    # during the operation.
    member resources : ::Array(AWS::LexModelsV2::CustomVocabularyItem), "resources"

    define_shape_methods
  end

  # The details on the Bedrock guardrail configuration.
  class BedrockGuardrailConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique guardrail id for the Bedrock guardrail configuration.
    member identifier : ::String, "identifier", required: true

    # **Required.**
    # The guardrail version for the Bedrock guardrail configuration.
    member version : ::String, "version", required: true

    define_shape_methods
  end

  # Contains details about the configuration of a Amazon Bedrock knowledge
  # base.
  class BedrockKnowledgeStoreConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The base ARN of the knowledge base used.
    member bedrock_knowledge_base_arn : ::String, "bedrockKnowledgeBaseArn", required: true

    # Specifies whether to return an exact response, or to return an answer
    # generated by the model, using the fields you specify from the
    # database.
    member exact_response : ::Bool, "exactResponse", default: false

    # Contains the names of the fields used for an exact response to the
    # user.
    member exact_response_fields : AWS::LexModelsV2::BedrockKnowledgeStoreExactResponseFields, "exactResponseFields"

    define_shape_methods
  end

  # The exact response fields given by the Bedrock knowledge store.
  class BedrockKnowledgeStoreExactResponseFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The answer field used for an exact response from Bedrock Knowledge
    # Store.
    member answer_field : ::String, "answerField"

    define_shape_methods
  end

  # Contains information about the Amazon Bedrock model used to interpret
  # the prompt used in descriptive bot building.
  class BedrockModelSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the foundation model used in descriptive bot building.
    member model_arn : ::String, "modelArn", required: true

    # The guardrail configuration in the Bedrock model specification
    # details.
    member guardrail : AWS::LexModelsV2::BedrockGuardrailConfiguration, "guardrail"

    # The Bedrock trace status in the Bedrock model specification details.
    member trace_status : (AWS::LexModelsV2::BedrockTraceStatus | ::String), "traceStatus", converter: AWS::LexModelsV2::Converters::BedrockTraceStatus

    # The custom prompt used in the Bedrock model specification details.
    member custom_prompt : ::String, "customPrompt"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BedrockTraceStatus, BedrockTraceStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Provides a record of an event that affects a bot alias. For example,
  # when the version of a bot that the alias points to changes.
  class BotAliasHistoryEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the bot that was used in the event.
    member bot_version : ::String, "botVersion"

    # The date and time that the event started.
    member start_date : ::Time, "startDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the event ended.
    member end_date : ::Time, "endDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Specifies settings that are unique to a locale. For example, you can use
  # different Lambda function depending on the bot's locale.
  class BotAliasLocaleSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines whether the locale is enabled for the bot. If the value is
    # `false`, the locale isn't available for use.
    member enabled : ::Bool, "enabled", default: false, required: true

    # Specifies the Lambda function that should be used in the locale.
    member code_hook_specification : AWS::LexModelsV2::CodeHookSpecification, "codeHookSpecification"

    define_shape_methods
  end

  # Contains information about all the aliases replication statuses
  # applicable for global resiliency.
  class BotAliasReplicaSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bot alias ID for all the alias bot replications.
    member bot_alias_id : ::String, "botAliasId"

    # The replication statuses for all the alias bot replications.
    member bot_alias_replication_status : (AWS::LexModelsV2::BotAliasReplicationStatus | ::String), "botAliasReplicationStatus", converter: AWS::LexModelsV2::Converters::BotAliasReplicationStatus

    # The bot version for all the alias bot replications.
    member bot_version : ::String, "botVersion"

    # The creation time and date for all the alias bot replications.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time and date updated for all the alias bot replications.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The reasons for failure for the aliases bot replications.
    member failure_reasons : ::Array(::String), "failureReasons"

    define_shape_methods
  end

  # The status of the operation to replicate the bot alias. Values:
  # Creating, Updating, Available, Deleting, Failed.
  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotAliasReplicationStatus, BotAliasReplicationStatus,
    {Creating, "Creating", ""},
    {Updating, "Updating", ""},
    {Available, "Available", ""},
    {Deleting, "Deleting", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotAliasStatus, BotAliasStatus,
    {Creating, "Creating", ""},
    {Available, "Available", ""},
    {Deleting, "Deleting", ""},
    {Failed, "Failed", ""},
  )

  # Summary information about bot aliases returned from the
  # [ListBotAliases](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListBotAliases.html)
  # operation.
  class BotAliasSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the bot alias. You can use this ID
    # to get detailed information about the alias using the
    # [DescribeBotAlias](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_DescribeBotAlias.html)
    # operation.
    member bot_alias_id : ::String, "botAliasId"

    # The name of the bot alias.
    member bot_alias_name : ::String, "botAliasName"

    # The description of the bot alias.
    member description : ::String, "description"

    # The version of the bot that the bot alias references.
    member bot_version : ::String, "botVersion"

    # The current state of the bot alias. If the status is `Available`, the
    # alias is ready for use.
    member bot_alias_status : (AWS::LexModelsV2::BotAliasStatus | ::String), "botAliasStatus", converter: AWS::LexModelsV2::Converters::BotAliasStatus

    # A timestamp of the date and time that the bot alias was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the bot alias was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The target Amazon S3 location for the test set execution using a bot
  # alias.
  class BotAliasTestExecutionTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The bot Id of the bot alias used in the test set execution.
    member bot_id : ::String, "botId", required: true

    # **Required.**
    # The bot alias Id of the bot alias used in the test set execution.
    member bot_alias_id : ::String, "botAliasId", required: true

    # **Required.**
    # The locale Id of the bot alias used in the test set execution.
    member locale_id : ::String, "localeId", required: true

    define_shape_methods
  end

  # Contains summary information about a historical bot analysis execution.
  class BotAnalyzerHistorySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the historical analysis execution.
    #
    # Valid Values: `Processing | Available | Failed | Stopping | Stopped`
    member bot_analyzer_status : (AWS::LexModelsV2::BotAnalyzerStatus | ::String), "botAnalyzerStatus", converter: AWS::LexModelsV2::Converters::BotAnalyzerStatus, required: true

    # **Required.**
    # The unique identifier for the analysis request.
    member bot_analyzer_request_id : ::String, "botAnalyzerRequestId", required: true

    # The date and time when the analysis was initiated.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains a recommendation for bot optimization identified by the Bot
  # Analyzer.
  class BotAnalyzerRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The location information for the identified issue within the bot
    # configuration.
    member issue_location : AWS::LexModelsV2::IssueLocation, "issueLocation", required: true

    # **Required.**
    # The priority level of the recommendation.
    #
    # Valid Values: `High | Medium | Low`
    member priority : (AWS::LexModelsV2::Priority | ::String), "priority", converter: AWS::LexModelsV2::Converters::Priority, required: true

    # **Required.**
    # A detailed description of the identified configuration issue.
    member issue_description : ::String, "issueDescription", required: true

    # **Required.**
    # The recommended solution to address the identified issue.
    member proposed_fix : ::String, "proposedFix", required: true

    define_shape_methods
  end

  # The status of the bot analysis execution.
  #
  # Valid values include:
  #
  # - `Processing`
  # - `Available`
  # - `Failed`
  # - `Stopping`
  # - `Stopped`
  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotAnalyzerStatus, BotAnalyzerStatus,
    {Processing, "Processing", ""},
    {Available, "Available", ""},
    {Failed, "Failed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
  )

  # Provides the identity of a the bot that was exported.
  class BotExportSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot assigned by Amazon Lex.
    member bot_id : ::String, "botId", required: true

    # **Required.**
    # The version of the bot that was exported. This will be either `DRAFT`
    # or the version number.
    member bot_version : ::String, "botVersion", required: true

    define_shape_methods
  end

  # Filters the responses returned by the `ListBots` operation.
  class BotFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to filter the list of bots.
    member name : (AWS::LexModelsV2::BotFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::BotFilterName, required: true

    # **Required.**
    # The value to use for filtering the list of bots.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for the filter. Specify `EQ` when the `ListBots`
    # operation should return only aliases that equal the specified value.
    # Specify `CO` when the `ListBots` operation should return aliases that
    # contain the specified value.
    member operator : (AWS::LexModelsV2::BotFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::BotFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotFilterName, BotFilterName,
    {BotName, "BotName", ""},
    {BotType, "BotType", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotFilterOperator, BotFilterOperator,
    {Contains, "CO", ""},
    {Equals, "EQ", ""},
    {NotEquals, "NE", ""},
  )

  # Provides the bot parameters required for importing a bot.
  class BotImportSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name that Amazon Lex should use for the bot.
    member bot_name : ::String, "botName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role used to build and run
    # the bot.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    member data_privacy : AWS::LexModelsV2::DataPrivacy, "dataPrivacy", required: true

    # Allows you to configure destinations where error logs will be
    # published during the bot import process.
    member error_log_settings : AWS::LexModelsV2::ErrorLogSettings, "errorLogSettings"

    # The time, in seconds, that Amazon Lex should keep information about a
    # user's conversation with the bot.
    #
    # A user interaction remains active for the amount of time specified. If
    # no conversation occurs during this time, the session expires and
    # Amazon Lex deletes any data provided before the timeout.
    #
    # You can specify between 60 (1 minute) and 86,400 (24 hours) seconds.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # A list of tags to add to the bot. You can only add tags when you
    # import a bot. You can't use the `UpdateBot` operation to update tags.
    # To update tags, use the `TagResource` operation.
    member bot_tags : ::Hash(::String, ::String), "botTags"

    # A list of tags to add to the test alias for a bot. You can only add
    # tags when you import a bot. You can't use the `UpdateAlias` operation
    # to update tags. To update tags on the test alias, use the
    # `TagResource` operation.
    member test_bot_alias_tags : ::Hash(::String, ::String), "testBotAliasTags"

    define_shape_methods
  end

  # Provides the bot locale parameters required for exporting a bot locale.
  class BotLocaleExportSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot to create the locale for.
    member bot_id : ::String, "botId", required: true

    # **Required.**
    # The version of the bot to export.
    member bot_version : ::String, "botVersion", required: true

    # **Required.**
    # The identifier of the language and locale to export. The string must
    # match one of the locales in the bot.
    member locale_id : ::String, "localeId", required: true

    define_shape_methods
  end

  # Filters responses returned by the `ListBotLocales` operation.
  class BotLocaleFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to filter the list of bots.
    member name : (AWS::LexModelsV2::BotLocaleFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::BotLocaleFilterName, required: true

    # **Required.**
    # The value to use for filtering the list of bots.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for the filter. Specify `EQ` when the
    # `ListBotLocales` operation should return only aliases that equal the
    # specified value. Specify `CO` when the `ListBotLocales` operation
    # should return aliases that contain the specified value.
    member operator : (AWS::LexModelsV2::BotLocaleFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::BotLocaleFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotLocaleFilterName, BotLocaleFilterName,
    {BotLocaleName, "BotLocaleName", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotLocaleFilterOperator, BotLocaleFilterOperator,
    {Contains, "CO", ""},
    {Equals, "EQ", ""},
  )

  # Provides information about an event that occurred affecting the bot
  # locale.
  class BotLocaleHistoryEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A description of the event that occurred.
    member event : ::String, "event", required: true

    # **Required.**
    # A timestamp of the date and time that the event occurred.
    member event_date : ::Time, "eventDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Provides the bot locale parameters required for importing a bot locale.
  class BotLocaleImportSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot to import the locale to.
    member bot_id : ::String, "botId", required: true

    # **Required.**
    # The version of the bot to import the locale to. This can only be the
    # `DRAFT` version of the bot.
    member bot_version : ::String, "botVersion", required: true

    # **Required.**
    # The identifier of the language and locale that the bot will be used
    # in. The string must match one of the supported locales. All of the
    # intents, slot types, and slots used in the bot must have the same
    # locale. For more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", required: true

    # Determines the threshold where Amazon Lex will insert the
    # `AMAZON.FallbackIntent`, `AMAZON.KendraSearchIntent`, or both when
    # returning alternative intents. `AMAZON.FallbackIntent` and
    # `AMAZON.KendraSearchIntent` are only inserted if they are configured
    # for the bot.
    #
    # For example, suppose a bot is configured with the confidence threshold
    # of 0.80 and the `AMAZON.FallbackIntent`. Amazon Lex returns three
    # alternative intents with the following confidence scores: IntentA
    # (0.70), IntentB (0.60), IntentC (0.50). The response from the
    # `PostText` operation would be:
    #
    # - `AMAZON.FallbackIntent`
    # - `IntentA`
    # - `IntentB`
    # - `IntentC`
    member nlu_intent_confidence_threshold : ::Float64, "nluIntentConfidenceThreshold", converter: AWS::JSON::Float64Converter

    member voice_settings : AWS::LexModelsV2::VoiceSettings, "voiceSettings"

    # Speech-to-text settings to apply when importing the bot locale
    # configuration.
    member speech_recognition_settings : AWS::LexModelsV2::SpeechRecognitionSettings, "speechRecognitionSettings"

    # The sensitivity level for voice activity detection (VAD) in the bot
    # locale. This setting helps optimize speech recognition accuracy by
    # adjusting how the system responds to background noise during voice
    # interactions.
    member speech_detection_sensitivity : (AWS::LexModelsV2::SpeechDetectionSensitivity | ::String), "speechDetectionSensitivity", converter: AWS::LexModelsV2::Converters::SpeechDetectionSensitivity

    # Unified speech settings to apply when importing the bot locale
    # configuration.
    member unified_speech_settings : AWS::LexModelsV2::UnifiedSpeechSettings, "unifiedSpeechSettings"

    # Audio filler settings to apply when importing the bot locale
    # configuration. Audio filler requires `unifiedSpeechSettings`
    # (speech-to-speech) to be enabled when `enabled` is `true`.
    member audio_filler_settings : AWS::LexModelsV2::AudioFillerSettings, "audioFillerSettings"

    # The speaker diarization settings to apply when importing the bot
    # locale configuration.
    member speaker_diarization_settings : AWS::LexModelsV2::SpeakerDiarizationSettings, "speakerDiarizationSettings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotLocaleSortAttribute, BotLocaleSortAttribute,
    {BotLocaleName, "BotLocaleName", ""},
  )

  # Specifies attributes for sorting a list of bot locales.
  class BotLocaleSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The bot locale attribute to sort by.
    member attribute : (AWS::LexModelsV2::BotLocaleSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::BotLocaleSortAttribute, required: true

    # **Required.**
    # Specifies whether to sort the bot locales in ascending or descending
    # order.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotLocaleStatus, BotLocaleStatus,
    {Creating, "Creating", ""},
    {Building, "Building", ""},
    {Built, "Built", ""},
    {ReadyExpressTesting, "ReadyExpressTesting", ""},
    {Failed, "Failed", ""},
    {Deleting, "Deleting", ""},
    {NotBuilt, "NotBuilt", ""},
    {Importing, "Importing", ""},
    {Processing, "Processing", ""},
  )

  # Summary information about bot locales returned by the
  # [ListBotLocales](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListBotLocales.html)
  # operation.
  class BotLocaleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The language and locale of the bot locale.
    member locale_id : ::String, "localeId"

    # The name of the bot locale.
    member locale_name : ::String, "localeName"

    # The description of the bot locale.
    member description : ::String, "description"

    # The current status of the bot locale. When the status is `Built` the
    # locale is ready for use.
    member bot_locale_status : (AWS::LexModelsV2::BotLocaleStatus | ::String), "botLocaleStatus", converter: AWS::LexModelsV2::Converters::BotLocaleStatus

    # A timestamp of the date and time that the bot locale was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the bot locale was last built.
    member last_build_submitted_date_time : ::Time, "lastBuildSubmittedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A bot that is a member of a network of bots.
  class BotMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of a bot that is a member of this network of bots.
    member bot_member_id : ::String, "botMemberId", required: true

    # **Required.**
    # The unique name of a bot that is a member of this network of bots.
    member bot_member_name : ::String, "botMemberName", required: true

    # **Required.**
    # The alias ID of a bot that is a member of this network of bots.
    member bot_member_alias_id : ::String, "botMemberAliasId", required: true

    # **Required.**
    # The alias name of a bot that is a member of this network of bots.
    member bot_member_alias_name : ::String, "botMemberAliasName", required: true

    # **Required.**
    # The version of a bot that is a member of this network of bots.
    member bot_member_version : ::String, "botMemberVersion", required: true

    define_shape_methods
  end

  # A statistical summary of the bot recommendation results.
  class BotRecommendationResultStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Statistical information about about the intents associated with the
    # bot recommendation results.
    member intents : AWS::LexModelsV2::IntentStatistics, "intents"

    # Statistical information about the slot types associated with the bot
    # recommendation results.
    member slot_types : AWS::LexModelsV2::SlotTypeStatistics, "slotTypes"

    define_shape_methods
  end

  # The object representing the URL of the bot definition, the URL of the
  # associated transcript, and a statistical summary of the bot
  # recommendation results.
  class BotRecommendationResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The presigned URL link of the recommended bot definition.
    member bot_locale_export_url : ::String, "botLocaleExportUrl"

    # The presigned url link of the associated transcript.
    member associated_transcripts_url : ::String, "associatedTranscriptsUrl"

    # The statistical summary of the bot recommendation results.
    member statistics : AWS::LexModelsV2::BotRecommendationResultStatistics, "statistics"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotRecommendationStatus, BotRecommendationStatus,
    {Processing, "Processing", ""},
    {Deleting, "Deleting", ""},
    {Deleted, "Deleted", ""},
    {Downloading, "Downloading", ""},
    {Updating, "Updating", ""},
    {Available, "Available", ""},
    {Failed, "Failed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
  )

  # A summary of the bot recommendation.
  class BotRecommendationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the bot recommendation.
    #
    # If the status is Failed, then the reasons for the failure are listed
    # in the failureReasons field.
    member bot_recommendation_status : (AWS::LexModelsV2::BotRecommendationStatus | ::String), "botRecommendationStatus", converter: AWS::LexModelsV2::Converters::BotRecommendationStatus, required: true

    # **Required.**
    # The unique identifier of the bot recommendation to be updated.
    member bot_recommendation_id : ::String, "botRecommendationId", required: true

    # A timestamp of the date and time that the bot recommendation was
    # created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the bot recommendation was last
    # updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The status of the operation to replicate the bot. Values: Enabling,
  # Enabled, Deleting, Failed.
  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotReplicaStatus, BotReplicaStatus,
    {Enabling, "Enabling", ""},
    {Enabled, "Enabled", ""},
    {Deleting, "Deleting", ""},
    {Failed, "Failed", ""},
  )

  # Contains summary information about all the replication statuses
  # applicable for global resiliency.
  class BotReplicaSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The replica region used in the replication statuses summary.
    member replica_region : ::String, "replicaRegion"

    # The creation time and date for the replicated bots.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The operation status for the replicated bot applicable.
    member bot_replica_status : (AWS::LexModelsV2::BotReplicaStatus | ::String), "botReplicaStatus", converter: AWS::LexModelsV2::Converters::BotReplicaStatus

    # The reasons for the failure for the replicated bot.
    member failure_reasons : ::Array(::String), "failureReasons"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotSortAttribute, BotSortAttribute,
    {BotName, "BotName", ""},
  )

  # Specifies attributes for sorting a list of bots.
  class BotSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to use to sort the list of bots.
    member attribute : (AWS::LexModelsV2::BotSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::BotSortAttribute, required: true

    # **Required.**
    # The order to sort the list. You can choose ascending or descending.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotStatus, BotStatus,
    {Creating, "Creating", ""},
    {Available, "Available", ""},
    {Inactive, "Inactive", ""},
    {Deleting, "Deleting", ""},
    {Failed, "Failed", ""},
    {Versioning, "Versioning", ""},
    {Importing, "Importing", ""},
    {Updating, "Updating", ""},
  )

  # Summary information about a bot returned by the
  # [ListBots](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListBots.html)
  # operation.
  class BotSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the bot. Use this ID to get detailed
    # information about the bot with the
    # [DescribeBot](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_DescribeBot.html)
    # operation.
    member bot_id : ::String, "botId"

    # The name of the bot.
    member bot_name : ::String, "botName"

    # The description of the bot.
    member description : ::String, "description"

    # The current status of the bot. When the status is `Available` the bot
    # is ready for use.
    member bot_status : (AWS::LexModelsV2::BotStatus | ::String), "botStatus", converter: AWS::LexModelsV2::Converters::BotStatus

    # The latest numerical version in use for the bot.
    member latest_bot_version : ::String, "latestBotVersion"

    # The date and time that the bot was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of the bot.
    member bot_type : (AWS::LexModelsV2::BotType | ::String), "botType", converter: AWS::LexModelsV2::Converters::BotType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotType, BotType,
    {Bot, "Bot", ""},
    {BotNetwork, "BotNetwork", ""},
  )

  # The version of a bot used for a bot locale.
  class BotVersionLocaleDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The version of a bot used for a bot locale.
    member source_bot_version : ::String, "sourceBotVersion", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotVersionReplicaSortAttribute, BotVersionReplicaSortAttribute,
    {BotVersion, "BotVersion", ""},
  )

  # The sort category for the version replicated bots.
  class BotVersionReplicaSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute of the sort category for the version replicated bots.
    member attribute : (AWS::LexModelsV2::BotVersionReplicaSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::BotVersionReplicaSortAttribute, required: true

    # **Required.**
    # The order of the sort category for the version replicated bots.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  # Contains summary information for all the version replication statuses
  # applicable for Global resiliency.
  class BotVersionReplicaSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bot version for the summary information for all the version
    # replication statuses.
    member bot_version : ::String, "botVersion"

    # The version replication status for all the replicated bots.
    member bot_version_replication_status : (AWS::LexModelsV2::BotVersionReplicationStatus | ::String), "botVersionReplicationStatus", converter: AWS::LexModelsV2::Converters::BotVersionReplicationStatus

    # The creation date and time of the replication status for all the
    # replicated bots.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The reasons for replication failure for all the replicated bots.
    member failure_reasons : ::Array(::String), "failureReasons"

    define_shape_methods
  end

  # The status of the operation to replicate the bot version. Values:
  # Creating, Available, Deleting, Failed.
  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotVersionReplicationStatus, BotVersionReplicationStatus,
    {Creating, "Creating", ""},
    {Available, "Available", ""},
    {Deleting, "Deleting", ""},
    {Failed, "Failed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BotVersionSortAttribute, BotVersionSortAttribute,
    {BotVersion, "BotVersion", ""},
  )

  # Specifies attributes for sorting a list of bot versions.
  class BotVersionSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to use to sort the list of versions.
    member attribute : (AWS::LexModelsV2::BotVersionSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::BotVersionSortAttribute, required: true

    # **Required.**
    # The order to sort the list. You can specify ascending or descending
    # order.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  # Summary information about a bot version returned by the
  # [ListBotVersions](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListBotVersions.html)
  # operation.
  class BotVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the bot associated with the version.
    member bot_name : ::String, "botName"

    # The numeric version of the bot, or `DRAFT` to indicate that this is
    # the version of the bot that can be updated..
    member bot_version : ::String, "botVersion"

    # The description of the version.
    member description : ::String, "description"

    # The status of the bot. When the status is available, the version of
    # the bot is ready for use.
    member bot_status : (AWS::LexModelsV2::BotStatus | ::String), "botStatus", converter: AWS::LexModelsV2::Converters::BotStatus

    # A timestamp of the date and time that the version was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class BuildBotLocaleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot to build. The identifier is returned in the
    # response from the
    # [CreateBot](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_CreateBot.html)
    # operation.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot to build. This can only be the draft version of
    # the bot.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale that the bot will be used
    # in. The string must match one of the supported locales. All of the
    # intents, slot types, and slots used in the bot must have the same
    # locale. For more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    define_shape_methods
  end

  class BuildBotLocaleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the specified bot.
    member bot_id : ::String, "botId"

    # The version of the bot that was built. This is only the draft version
    # of the bot.
    member bot_version : ::String, "botVersion"

    # The language and locale specified of where the bot can be used.
    member locale_id : ::String, "localeId"

    # The bot's build status. When the status is `ReadyExpressTesting` you
    # can test the bot using the utterances defined for the intents and slot
    # types. When the status is `Built`, the bot is ready for use and can be
    # tested using any utterance.
    member bot_locale_status : (AWS::LexModelsV2::BotLocaleStatus | ::String), "botLocaleStatus", converter: AWS::LexModelsV2::Converters::BotLocaleStatus

    # A timestamp indicating the date and time that the bot was last built
    # for this locale.
    member last_build_submitted_date_time : ::Time, "lastBuildSubmittedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains specifications about the Amazon Lex build time generative AI
  # capabilities from Amazon Bedrock that you can turn on for your bot.
  class BuildtimeSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object containing specifications for the descriptive bot building
    # feature.
    member descriptive_bot_builder : AWS::LexModelsV2::DescriptiveBotBuilderSpecification, "descriptiveBotBuilder"

    # Contains specifications for the sample utterance generation feature.
    member sample_utterance_generation : AWS::LexModelsV2::SampleUtteranceGenerationSpecification, "sampleUtteranceGeneration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BuiltInIntentSortAttribute, BuiltInIntentSortAttribute,
    {IntentSignature, "IntentSignature", ""},
  )

  # Specifies attributes for sorting a list of built-in intents.
  class BuiltInIntentSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to use to sort the list of built-in intents.
    member attribute : (AWS::LexModelsV2::BuiltInIntentSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::BuiltInIntentSortAttribute, required: true

    # **Required.**
    # The order to sort the list. You can specify ascending or descending
    # order.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  # Provides summary information about a built-in intent for the
  # [ListBuiltInIntents](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListBuiltInIntents.html)
  # operation.
  class BuiltInIntentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The signature of the built-in intent. Use this to specify the parent
    # intent of a derived intent.
    member intent_signature : ::String, "intentSignature"

    # The description of the intent.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::BuiltInSlotTypeSortAttribute, BuiltInSlotTypeSortAttribute,
    {SlotTypeSignature, "SlotTypeSignature", ""},
  )

  # Specifies attributes for sorting a list of built-in slot types.
  class BuiltInSlotTypeSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to use to sort the list of built-in intents.
    member attribute : (AWS::LexModelsV2::BuiltInSlotTypeSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::BuiltInSlotTypeSortAttribute, required: true

    # **Required.**
    # The order to sort the list. You can choose ascending or descending.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  # Provides summary information about a built-in slot type for the
  # [ListBuiltInSlotTypes](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListBuiltInSlotTypes.html)
  # operation.
  class BuiltInSlotTypeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The signature of the built-in slot type. Use this to specify the
    # parent slot type of a derived slot type.
    member slot_type_signature : ::String, "slotTypeSignature"

    # The description of the built-in slot type.
    member description : ::String, "description"

    define_shape_methods
  end

  # Describes a button to use on a response card used to gather slot values
  # from a user.
  class Button
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text that appears on the button. Use this to tell the user what
    # value is returned when they choose this button.
    member text : ::String, "text", required: true

    # **Required.**
    # The value returned to Amazon Lex when the user chooses this button.
    # This must be one of the slot values configured for the slot.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # The Amazon CloudWatch Logs log group where the text and metadata logs
  # are delivered. The log group must exist before you enable logging.
  class CloudWatchLogGroupLogDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the log group where text and
    # metadata logs are delivered.
    member cloud_watch_log_group_arn : ::String, "cloudWatchLogGroupArn", required: true

    # **Required.**
    # The prefix of the log stream name within the log group that you
    # specified
    member log_prefix : ::String, "logPrefix", required: true

    define_shape_methods
  end

  # Contains information about code hooks that Amazon Lex calls during a
  # conversation.
  class CodeHookSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member lambda_code_hook : AWS::LexModelsV2::LambdaCodeHook, "lambdaCodeHook", required: true

    define_shape_methods
  end

  # A composite slot is a combination of two or more slots that capture
  # multiple pieces of information in a single user input.
  class CompositeSlotTypeSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Subslots in the composite slot.
    member sub_slots : ::Array(AWS::LexModelsV2::SubSlotTypeComposition), "subSlots"

    define_shape_methods
  end

  # Provides an expression that evaluates to true or false.
  class Condition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The expression string that is evaluated.
    member expression_string : ::String, "expressionString", required: true

    define_shape_methods
  end

  # A set of actions that Amazon Lex should run if the condition is matched.
  class ConditionalBranch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the branch.
    member name : ::String, "name", required: true

    # **Required.**
    # Contains the expression to evaluate. If the condition is true, the
    # branch's actions are taken.
    member condition : AWS::LexModelsV2::Condition, "condition", required: true

    # **Required.**
    # The next step in the conversation.
    member next_step : AWS::LexModelsV2::DialogState, "nextStep", required: true

    member response : AWS::LexModelsV2::ResponseSpecification, "response"

    define_shape_methods
  end

  # Provides a list of conditional branches. Branches are evaluated in the
  # order that they are entered in the list. The first branch with a
  # condition that evaluates to true is executed. The last branch in the
  # list is the default branch. The default branch should not have any
  # condition expression. The default branch is executed if no other branch
  # has a matching condition.
  class ConditionalSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines whether a conditional branch is active. When `active` is
    # false, the conditions are not evaluated.
    member active : ::Bool, "active", required: true

    # **Required.**
    # A list of conditional branches. A conditional branch is made up of a
    # condition, a response and a next step. The response and next step are
    # executed when the condition is true.
    member conditional_branches : ::Array(AWS::LexModelsV2::ConditionalBranch), "conditionalBranches", required: true

    # **Required.**
    # The conditional branch that should be followed when the conditions for
    # other branches are not satisfied. A conditional branch is made up of a
    # condition, a response and a next step.
    member default_branch : AWS::LexModelsV2::DefaultConditionalBranch, "defaultBranch", required: true

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The action that you tried to perform couldn't be completed because the
  # resource is in a conflicting state. For example, deleting a bot that is
  # in the CREATING state. Try your request again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ConversationEndState, ConversationEndState,
    {Success, "Success", ""},
    {Failure, "Failure", ""},
    {Dropped, "Dropped", ""},
  )

  # The item listing the evaluation of intent level success or failure.
  class ConversationLevelIntentClassificationResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The intent name used in the evaluation of intent level success or
    # failure.
    member intent_name : ::String, "intentName", required: true

    # **Required.**
    # The number of times the specific intent is used in the evaluation of
    # intent level success or failure.
    member match_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "matchResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus, required: true

    define_shape_methods
  end

  # The conversation level details of the conversation used in the test set.
  class ConversationLevelResultDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The success or failure of the streaming of the conversation.
    member end_to_end_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "endToEndResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus, required: true

    # The speech transcription success or failure details of the
    # conversation.
    member speech_transcription_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "speechTranscriptionResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus

    define_shape_methods
  end

  # The slots used for the slot resolution in the conversation.
  class ConversationLevelSlotResolutionResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The intents used in the slots list for the slot resolution details.
    member intent_name : ::String, "intentName", required: true

    # **Required.**
    # The slot name in the slots list for the slot resolution details.
    member slot_name : ::String, "slotName", required: true

    # **Required.**
    # The number of matching slots used in the slots listings for the slot
    # resolution evaluation.
    member match_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "matchResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus, required: true

    define_shape_methods
  end

  # The test result evaluation item at the conversation level.
  class ConversationLevelTestResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The conversation Id of the test result evaluation item.
    member conversation_id : ::String, "conversationId", required: true

    # **Required.**
    # The end-to-end success or failure of the test result evaluation item.
    member end_to_end_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "endToEndResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus, required: true

    # **Required.**
    # The intent classification of the test result evaluation item.
    member intent_classification_results : ::Array(AWS::LexModelsV2::ConversationLevelIntentClassificationResultItem), "intentClassificationResults", required: true

    # **Required.**
    # The slot success or failure of the test result evaluation item.
    member slot_resolution_results : ::Array(AWS::LexModelsV2::ConversationLevelSlotResolutionResultItem), "slotResolutionResults", required: true

    # The speech transcription success or failure of the test result
    # evaluation item.
    member speech_transcription_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "speechTranscriptionResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus

    define_shape_methods
  end

  # The test set results data at the conversation level.
  class ConversationLevelTestResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The item list in the test set results data at the conversation level.
    member items : ::Array(AWS::LexModelsV2::ConversationLevelTestResultItem), "items", required: true

    define_shape_methods
  end

  # The selection to filter the test set results data at the conversation
  # level.
  class ConversationLevelTestResultsFilterBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The selection of matched or mismatched end-to-end status to filter
    # test set results data at the conversation level.
    member end_to_end_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "endToEndResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus

    define_shape_methods
  end

  # Configures conversation logging that saves audio, text, and metadata for
  # the conversations with your users.
  class ConversationLogSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon CloudWatch Logs settings for logging text and metadata.
    member text_log_settings : ::Array(AWS::LexModelsV2::TextLogSetting), "textLogSettings"

    # The Amazon S3 settings for logging audio to an S3 bucket.
    member audio_log_settings : ::Array(AWS::LexModelsV2::AudioLogSetting), "audioLogSettings"

    define_shape_methods
  end

  # The data source that uses conversation logs.
  class ConversationLogsDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The bot Id from the conversation logs.
    member bot_id : ::String, "botId", required: true

    # **Required.**
    # The bot alias Id from the conversation logs.
    member bot_alias_id : ::String, "botAliasId", required: true

    # **Required.**
    # The locale Id of the conversation log.
    member locale_id : ::String, "localeId", required: true

    # **Required.**
    # The filter for the data source of the conversation log.
    member filter : AWS::LexModelsV2::ConversationLogsDataSourceFilterBy, "filter", required: true

    define_shape_methods
  end

  # The selected data source to filter the conversation log.
  class ConversationLogsDataSourceFilterBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start time for the conversation log.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time for the conversation log.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The selection to filter by input mode for the conversation logs.
    member input_mode : (AWS::LexModelsV2::ConversationLogsInputModeFilter | ::String), "inputMode", converter: AWS::LexModelsV2::Converters::ConversationLogsInputModeFilter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ConversationLogsInputModeFilter, ConversationLogsInputModeFilter,
    {Speech, "Speech", ""},
    {Text, "Text", ""},
  )

  class CreateBotAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The alias to create. The name must be unique for the bot.
    member bot_alias_name : ::String, "botAliasName", required: true

    # A description of the alias. Use this description to help identify the
    # alias.
    member description : ::String, "description"

    # The version of the bot that this alias points to. You can use the
    # [UpdateBotAlias](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_UpdateBotAlias.html)
    # operation to change the bot version associated with the alias.
    member bot_version : ::String, "botVersion"

    # Maps configuration information to a specific locale. You can use this
    # parameter to specify a specific Lambda function to run different
    # functions in different locales.
    member bot_alias_locale_settings : ::Hash(::String, AWS::LexModelsV2::BotAliasLocaleSettings), "botAliasLocaleSettings"

    # Specifies whether Amazon Lex logs text and audio for a conversation
    # with the bot. When you enable conversation logs, text logs store text
    # input, transcripts of audio input, and associated metadata in Amazon
    # CloudWatch Logs. Audio logs store audio input in Amazon S3.
    member conversation_log_settings : AWS::LexModelsV2::ConversationLogSettings, "conversationLogSettings"

    member sentiment_analysis_settings : AWS::LexModelsV2::SentimentAnalysisSettings, "sentimentAnalysisSettings"

    # **Required.**
    # The unique identifier of the bot that the alias applies to.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # A list of tags to add to the bot alias. You can only add tags when you
    # create an alias, you can't use the `UpdateBotAlias` operation to
    # update the tags on a bot alias. To update tags, use the `TagResource`
    # operation.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateBotAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot alias.
    member bot_alias_id : ::String, "botAliasId"

    # The name specified for the bot alias.
    member bot_alias_name : ::String, "botAliasName"

    # The description specified for the bot alias.
    member description : ::String, "description"

    # The version of the bot associated with this alias.
    member bot_version : ::String, "botVersion"

    # Configuration information for a specific locale.
    member bot_alias_locale_settings : ::Hash(::String, AWS::LexModelsV2::BotAliasLocaleSettings), "botAliasLocaleSettings"

    # The conversation log settings specified for the alias.
    member conversation_log_settings : AWS::LexModelsV2::ConversationLogSettings, "conversationLogSettings"

    member sentiment_analysis_settings : AWS::LexModelsV2::SentimentAnalysisSettings, "sentimentAnalysisSettings"

    # The current status of the alias. The alias is first put into the
    # `Creating` state. When the alias is ready to be used, it is put into
    # the `Available` state. You can use the `DescribeBotAlias` operation to
    # get the current state of an alias.
    member bot_alias_status : (AWS::LexModelsV2::BotAliasStatus | ::String), "botAliasStatus", converter: AWS::LexModelsV2::Converters::BotAliasStatus

    # The unique identifier of the bot that this alias applies to.
    member bot_id : ::String, "botId"

    # A Unix timestamp indicating the date and time that the bot alias was
    # created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of tags associated with the bot alias.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateBotLocaleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot to create the locale for.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot to create the locale for. This can only be the
    # draft version of the bot.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale that the bot will be used
    # in. The string must match one of the supported locales. All of the
    # intents, slot types, and slots used in the bot must have the same
    # locale. For more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", required: true

    # A description of the bot locale. Use this to help identify the bot
    # locale in lists.
    member description : ::String, "description"

    # **Required.**
    # Determines the threshold where Amazon Lex will insert the
    # `AMAZON.FallbackIntent`, `AMAZON.KendraSearchIntent`, or both when
    # returning alternative intents. `AMAZON.FallbackIntent` and
    # `AMAZON.KendraSearchIntent` are only inserted if they are configured
    # for the bot.
    #
    # For example, suppose a bot is configured with the confidence threshold
    # of 0.80 and the `AMAZON.FallbackIntent`. Amazon Lex returns three
    # alternative intents with the following confidence scores: IntentA
    # (0.70), IntentB (0.60), IntentC (0.50). The response from the
    # `RecognizeText` operation would be:
    #
    # - AMAZON.FallbackIntent
    # - IntentA
    # - IntentB
    # - IntentC
    member nlu_intent_confidence_threshold : ::Float64, "nluIntentConfidenceThreshold", converter: AWS::JSON::Float64Converter, required: true

    # The Amazon Polly voice ID that Amazon Lex uses for voice interaction
    # with the user.
    member voice_settings : AWS::LexModelsV2::VoiceSettings, "voiceSettings"

    # Unified speech settings to configure for the new bot locale.
    member unified_speech_settings : AWS::LexModelsV2::UnifiedSpeechSettings, "unifiedSpeechSettings"

    # Audio filler settings to configure for the new bot locale. When
    # enabled, Amazon Lex plays a brief background audio filler during
    # speech-to-speech interactions to mask processing delays. Requires
    # `unifiedSpeechSettings` (speech-to-speech) to be configured on the bot
    # locale.
    member audio_filler_settings : AWS::LexModelsV2::AudioFillerSettings, "audioFillerSettings"

    # Speech-to-text settings to configure for the new bot locale.
    member speech_recognition_settings : AWS::LexModelsV2::SpeechRecognitionSettings, "speechRecognitionSettings"

    member generative_ai_settings : AWS::LexModelsV2::GenerativeAISettings, "generativeAISettings"

    # The sensitivity level for voice activity detection (VAD) in the bot
    # locale. This setting helps optimize speech recognition accuracy by
    # adjusting how the system responds to background noise during voice
    # interactions.
    member speech_detection_sensitivity : (AWS::LexModelsV2::SpeechDetectionSensitivity | ::String), "speechDetectionSensitivity", converter: AWS::LexModelsV2::Converters::SpeechDetectionSensitivity

    # The speaker diarization settings to configure for the new bot locale.
    # When enabled, Amazon Lex restricts speech detection to the primary
    # (loudest) speaker during streaming audio conversations.
    member speaker_diarization_settings : AWS::LexModelsV2::SpeakerDiarizationSettings, "speakerDiarizationSettings"

    define_shape_methods
  end

  class CreateBotLocaleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The specified bot identifier.
    member bot_id : ::String, "botId"

    # The specified bot version.
    member bot_version : ::String, "botVersion"

    # The specified locale name.
    member locale_name : ::String, "localeName"

    # The specified locale identifier.
    member locale_id : ::String, "localeId"

    # The specified description of the bot locale.
    member description : ::String, "description"

    # The specified confidence threshold for inserting the
    # `AMAZON.FallbackIntent` and `AMAZON.KendraSearchIntent` intents.
    member nlu_intent_confidence_threshold : ::Float64, "nluIntentConfidenceThreshold", converter: AWS::JSON::Float64Converter

    # The Amazon Polly voice ID that Amazon Lex uses for voice interaction
    # with the user.
    member voice_settings : AWS::LexModelsV2::VoiceSettings, "voiceSettings"

    # The unified speech settings configured for the created bot locale.
    member unified_speech_settings : AWS::LexModelsV2::UnifiedSpeechSettings, "unifiedSpeechSettings"

    # The audio filler settings configured for the created bot locale.
    member audio_filler_settings : AWS::LexModelsV2::AudioFillerSettings, "audioFillerSettings"

    # The speech-to-text settings configured for the created bot locale.
    member speech_recognition_settings : AWS::LexModelsV2::SpeechRecognitionSettings, "speechRecognitionSettings"

    # The status of the bot.
    #
    # When the status is `Creating` the bot locale is being configured. When
    # the status is `Building` Amazon Lex is building the bot for testing
    # and use.
    #
    # If the status of the bot is `ReadyExpressTesting`, you can test the
    # bot using the exact utterances specified in the bots' intents. When
    # the bot is ready for full testing or to run, the status is `Built`.
    #
    # If there was a problem with building the bot, the status is `Failed`.
    # If the bot was saved but not built, the status is `NotBuilt`.
    member bot_locale_status : (AWS::LexModelsV2::BotLocaleStatus | ::String), "botLocaleStatus", converter: AWS::LexModelsV2::Converters::BotLocaleStatus

    # A timestamp specifying the date and time that the bot locale was
    # created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    member generative_ai_settings : AWS::LexModelsV2::GenerativeAISettings, "generativeAISettings"

    # The sensitivity level for voice activity detection (VAD) that was
    # specified for the bot locale.
    member speech_detection_sensitivity : (AWS::LexModelsV2::SpeechDetectionSensitivity | ::String), "speechDetectionSensitivity", converter: AWS::LexModelsV2::Converters::SpeechDetectionSensitivity

    # The speaker diarization settings configured for the created bot
    # locale.
    member speaker_diarization_settings : AWS::LexModelsV2::SpeakerDiarizationSettings, "speakerDiarizationSettings"

    define_shape_methods
  end

  class CreateBotReplicaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The request for the unique bot ID of the source bot to be replicated
    # in the secondary region.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The request for the secondary region that will be used in the
    # replication of the source bot.
    member replica_region : ::String, "replicaRegion", required: true

    define_shape_methods
  end

  class CreateBotReplicaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique bot ID of the replicated bot generated.
    member bot_id : ::String, "botId"

    # The region of the replicated bot generated.
    member replica_region : ::String, "replicaRegion"

    # The source region for the source bot used for the replicated bot
    # generated.
    member source_region : ::String, "sourceRegion"

    # The creation date and time of the replicated bot generated.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The operational status of the replicated bot generated.
    member bot_replica_status : (AWS::LexModelsV2::BotReplicaStatus | ::String), "botReplicaStatus", converter: AWS::LexModelsV2::Converters::BotReplicaStatus

    define_shape_methods
  end

  class CreateBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bot. The bot name must be unique in the account that
    # creates the bot.
    member bot_name : ::String, "botName", required: true

    # A description of the bot. It appears in lists to help you identify a
    # particular bot.
    member description : ::String, "description"

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that has permission to
    # access the bot.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Provides information on additional privacy protections Amazon Lex
    # should use with the bot's data.
    member data_privacy : AWS::LexModelsV2::DataPrivacy, "dataPrivacy", required: true

    # **Required.**
    # The time, in seconds, that Amazon Lex should keep information about a
    # user's conversation with the bot.
    #
    # A user interaction remains active for the amount of time specified. If
    # no conversation occurs during this time, the session expires and
    # Amazon Lex deletes any data provided before the timeout.
    #
    # You can specify between 60 (1 minute) and 86,400 (24 hours) seconds.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds", required: true

    # A list of tags to add to the bot. You can only add tags when you
    # create a bot. You can't use the `UpdateBot` operation to update tags.
    # To update tags, use the `TagResource` operation.
    member bot_tags : ::Hash(::String, ::String), "botTags"

    # A list of tags to add to the test alias for a bot. You can only add
    # tags when you create a bot. You can't use the `UpdateAlias` operation
    # to update tags. To update tags on the test alias, use the
    # `TagResource` operation.
    member test_bot_alias_tags : ::Hash(::String, ::String), "testBotAliasTags"

    # The type of a bot to create.
    member bot_type : (AWS::LexModelsV2::BotType | ::String), "botType", converter: AWS::LexModelsV2::Converters::BotType

    # The list of bot members in a network to be created.
    member bot_members : ::Array(AWS::LexModelsV2::BotMember), "botMembers"

    # Specifies the configuration for error logging during bot creation.
    member error_log_settings : AWS::LexModelsV2::ErrorLogSettings, "errorLogSettings"

    define_shape_methods
  end

  class CreateBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for a particular bot. You use this to identify the
    # bot when you call other Amazon Lex API operations.
    member bot_id : ::String, "botId"

    # The name specified for the bot.
    member bot_name : ::String, "botName"

    # The description specified for the bot.
    member description : ::String, "description"

    # The IAM role specified for the bot.
    member role_arn : ::String, "roleArn"

    # The data privacy settings specified for the bot.
    member data_privacy : AWS::LexModelsV2::DataPrivacy, "dataPrivacy"

    # The session idle time specified for the bot.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # Shows the current status of the bot. The bot is first in the
    # `Creating` status. Once the bot is read for use, it changes to the
    # `Available` status. After the bot is created, you can use the `DRAFT`
    # version of the bot.
    member bot_status : (AWS::LexModelsV2::BotStatus | ::String), "botStatus", converter: AWS::LexModelsV2::Converters::BotStatus

    # A timestamp indicating the date and time that the bot was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of tags associated with the bot.
    member bot_tags : ::Hash(::String, ::String), "botTags"

    # A list of tags associated with the test alias for the bot.
    member test_bot_alias_tags : ::Hash(::String, ::String), "testBotAliasTags"

    # The type of a bot that was created.
    member bot_type : (AWS::LexModelsV2::BotType | ::String), "botType", converter: AWS::LexModelsV2::Converters::BotType

    # The list of bots in a network that was created.
    member bot_members : ::Array(AWS::LexModelsV2::BotMember), "botMembers"

    # Specifies configuration settings for delivering error logs to
    # Cloudwatch Logs in an Amazon Lex bot response.
    member error_log_settings : AWS::LexModelsV2::ErrorLogSettings, "errorLogSettings"

    define_shape_methods
  end

  class CreateBotVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot to create the version for.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # A description of the version. Use the description to help identify the
    # version in lists.
    member description : ::String, "description"

    # **Required.**
    # Specifies the locales that Amazon Lex adds to this version. You can
    # choose the `Draft` version or any other previously published version
    # for each locale. When you specify a source version, the locale data is
    # copied from the source version to the new version.
    member bot_version_locale_specification : ::Hash(::String, AWS::LexModelsV2::BotVersionLocaleDetails), "botVersionLocaleSpecification", required: true

    define_shape_methods
  end

  class CreateBotVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bot identifier specified in the request.
    member bot_id : ::String, "botId"

    # The description of the version specified in the request.
    member description : ::String, "description"

    # The version number assigned to the version.
    member bot_version : ::String, "botVersion"

    # The source versions used for each locale in the new version.
    member bot_version_locale_specification : ::Hash(::String, AWS::LexModelsV2::BotVersionLocaleDetails), "botVersionLocaleSpecification"

    # When you send a request to create or update a bot, Amazon Lex sets the
    # status response element to `Creating`. After Amazon Lex builds the
    # bot, it sets status to `Available`. If Amazon Lex can't build the bot,
    # it sets status to `Failed`.
    member bot_status : (AWS::LexModelsV2::BotStatus | ::String), "botStatus", converter: AWS::LexModelsV2::Converters::BotStatus

    # A timestamp of the date and time that the version was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the type of resource to export, either a bot or a bot
    # locale. You can only specify one type of resource to export.
    member resource_specification : AWS::LexModelsV2::ExportResourceSpecification, "resourceSpecification", required: true

    # **Required.**
    # The file format of the bot or bot locale definition files.
    member file_format : (AWS::LexModelsV2::ImportExportFileFormat | ::String), "fileFormat", converter: AWS::LexModelsV2::Converters::ImportExportFileFormat, required: true

    # An password to use to encrypt the exported archive. Using a password
    # is optional, but you should encrypt the archive to protect the data in
    # transit between Amazon Lex and your local computer.
    member file_password : ::String, "filePassword"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_specification="
      @resource_specification.inspect(io)
      io << ", file_format="
      @file_format.inspect(io)
      io << ", file_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An identifier for a specific request to create an export.
    member export_id : ::String, "exportId"

    # A description of the type of resource that was exported, either a bot
    # or a bot locale.
    member resource_specification : AWS::LexModelsV2::ExportResourceSpecification, "resourceSpecification"

    # The file format used for the bot or bot locale definition files.
    member file_format : (AWS::LexModelsV2::ImportExportFileFormat | ::String), "fileFormat", converter: AWS::LexModelsV2::Converters::ImportExportFileFormat

    # The status of the export. When the status is `Completed`, you can use
    # the
    # [DescribeExport](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_DescribeExport.html)
    # operation to get the pre-signed S3 URL link to your exported bot or
    # bot locale.
    member export_status : (AWS::LexModelsV2::ExportStatus | ::String), "exportStatus", converter: AWS::LexModelsV2::Converters::ExportStatus

    # The date and time that the request to export a bot was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the intent. Intent names must be unique in the locale that
    # contains the intent and cannot match the name of any built-in intent.
    member intent_name : ::String, "intentName", required: true

    # A display name for the intent. If configured, This name will be shown
    # to users during Intent Disambiguation instead of the intent name.
    # Display names should be user-friendly, descriptive and match the
    # intent's purpose to improve user experience during disambiguation.
    member intent_display_name : ::String, "intentDisplayName"

    # A description of the intent. Use the description to help identify the
    # intent in lists.
    member description : ::String, "description"

    # A unique identifier for the built-in intent to base this intent on.
    member parent_intent_signature : ::String, "parentIntentSignature"

    # An array of strings that a user might say to signal the intent. For
    # example, "I want a pizza", or "I want a {PizzaSize} pizza".
    #
    # In an utterance, slot names are enclosed in curly braces ("{", "}") to
    # indicate where they should be displayed in the utterance shown to the
    # user..
    member sample_utterances : ::Array(AWS::LexModelsV2::SampleUtterance), "sampleUtterances"

    # Specifies that Amazon Lex invokes the alias Lambda function for each
    # user input. You can invoke this Lambda function to personalize user
    # interaction.
    #
    # For example, suppose that your bot determines that the user's name is
    # John. You Lambda function might retrieve John's information from a
    # backend database and prepopulate some of the values. For example, if
    # you find that John is gluten intolerant, you might set the
    # corresponding intent slot, `glutenIntolerant` to `true`. You might
    # find John's phone number and set the corresponding session attribute.
    member dialog_code_hook : AWS::LexModelsV2::DialogCodeHookSettings, "dialogCodeHook"

    # Specifies that Amazon Lex invokes the alias Lambda function when the
    # intent is ready for fulfillment. You can invoke this function to
    # complete the bot's transaction with the user.
    #
    # For example, in a pizza ordering bot, the Lambda function can look up
    # the closest pizza restaurant to the customer's location and then place
    # an order on the customer's behalf.
    member fulfillment_code_hook : AWS::LexModelsV2::FulfillmentCodeHookSettings, "fulfillmentCodeHook"

    # Provides prompts that Amazon Lex sends to the user to confirm the
    # completion of an intent. If the user answers "no," the settings
    # contain a statement that is sent to the user to end the intent.
    member intent_confirmation_setting : AWS::LexModelsV2::IntentConfirmationSetting, "intentConfirmationSetting"

    # Sets the response that Amazon Lex sends to the user when the intent is
    # closed.
    member intent_closing_setting : AWS::LexModelsV2::IntentClosingSetting, "intentClosingSetting"

    # A list of contexts that must be active for this intent to be
    # considered by Amazon Lex.
    #
    # When an intent has an input context list, Amazon Lex only considers
    # using the intent in an interaction with the user when the specified
    # contexts are included in the active context list for the session. If
    # the contexts are not active, then Amazon Lex will not use the intent.
    #
    # A context can be automatically activated using the `outputContexts`
    # property or it can be set at runtime.
    #
    # For example, if there are two intents with different input contexts
    # that respond to the same utterances, only the intent with the active
    # context will respond.
    #
    # An intent may have up to 5 input contexts. If an intent has multiple
    # input contexts, all of the contexts must be active to consider the
    # intent.
    member input_contexts : ::Array(AWS::LexModelsV2::InputContext), "inputContexts"

    # A lists of contexts that the intent activates when it is fulfilled.
    #
    # You can use an output context to indicate the intents that Amazon Lex
    # should consider for the next turn of the conversation with a customer.
    #
    # When you use the `outputContextsList` property, all of the contexts
    # specified in the list are activated when the intent is fulfilled. You
    # can set up to 10 output contexts. You can also set the number of
    # conversation turns that the context should be active, or the length of
    # time that the context should be active.
    member output_contexts : ::Array(AWS::LexModelsV2::OutputContext), "outputContexts"

    # Configuration information required to use the
    # `AMAZON.KendraSearchIntent` intent to connect to an Amazon Kendra
    # index. The `AMAZON.KendraSearchIntent` intent is called when Amazon
    # Lex can't determine another intent to invoke.
    member kendra_configuration : AWS::LexModelsV2::KendraConfiguration, "kendraConfiguration"

    # **Required.**
    # The identifier of the bot associated with this intent.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot associated with this intent.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale where this intent is used.
    # All of the bots, slot types, and slots used by the intent must have
    # the same locale. For more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # Configuration settings for the response that is sent to the user at
    # the beginning of a conversation, before eliciting slot values.
    member initial_response_setting : AWS::LexModelsV2::InitialResponseSetting, "initialResponseSetting"

    # Specifies the configuration of the built-in `Amazon.QnAIntent`. The
    # `AMAZON.QnAIntent` intent is called when Amazon Lex V2 can't determine
    # another intent to invoke. If you specify this field, you can't specify
    # the `kendraConfiguration` field.
    member qn_a_intent_configuration : AWS::LexModelsV2::QnAIntentConfiguration, "qnAIntentConfiguration"

    # Qinconnect intent configuration details for the create intent request.
    member q_in_connect_intent_configuration : AWS::LexModelsV2::QInConnectIntentConfiguration, "qInConnectIntentConfiguration"

    define_shape_methods
  end

  class CreateIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the intent.
    member intent_id : ::String, "intentId"

    # The name specified for the intent.
    member intent_name : ::String, "intentName"

    # The display name specified for the intent.
    member intent_display_name : ::String, "intentDisplayName"

    # The description specified for the intent.
    member description : ::String, "description"

    # The signature of the parent intent specified for the intent.
    member parent_intent_signature : ::String, "parentIntentSignature"

    # The sample utterances specified for the intent.
    member sample_utterances : ::Array(AWS::LexModelsV2::SampleUtterance), "sampleUtterances"

    # The dialog Lambda function specified for the intent.
    member dialog_code_hook : AWS::LexModelsV2::DialogCodeHookSettings, "dialogCodeHook"

    # The fulfillment Lambda function specified for the intent.
    member fulfillment_code_hook : AWS::LexModelsV2::FulfillmentCodeHookSettings, "fulfillmentCodeHook"

    # The confirmation setting specified for the intent.
    member intent_confirmation_setting : AWS::LexModelsV2::IntentConfirmationSetting, "intentConfirmationSetting"

    # The closing setting specified for the intent.
    member intent_closing_setting : AWS::LexModelsV2::IntentClosingSetting, "intentClosingSetting"

    # The list of input contexts specified for the intent.
    member input_contexts : ::Array(AWS::LexModelsV2::InputContext), "inputContexts"

    # The list of output contexts specified for the intent.
    member output_contexts : ::Array(AWS::LexModelsV2::OutputContext), "outputContexts"

    # Configuration for searching a Amazon Kendra index specified for the
    # intent.
    member kendra_configuration : AWS::LexModelsV2::KendraConfiguration, "kendraConfiguration"

    # The identifier of the bot associated with the intent.
    member bot_id : ::String, "botId"

    # The version of the bot associated with the intent.
    member bot_version : ::String, "botVersion"

    # The locale that the intent is specified to use.
    member locale_id : ::String, "localeId"

    # A timestamp of the date and time that the intent was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Configuration settings for the response that is sent to the user at
    # the beginning of a conversation, before eliciting slot values.
    member initial_response_setting : AWS::LexModelsV2::InitialResponseSetting, "initialResponseSetting"

    # Details about the the configuration of the built-in
    # `Amazon.QnAIntent`.
    member qn_a_intent_configuration : AWS::LexModelsV2::QnAIntentConfiguration, "qnAIntentConfiguration"

    # Qinconnect intent configuration details for the create intent
    # response.
    member q_in_connect_intent_configuration : AWS::LexModelsV2::QInConnectIntentConfiguration, "qInConnectIntentConfiguration"

    define_shape_methods
  end

  class CreateResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy is attached to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A resource policy to add to the resource. The policy is a JSON
    # structure that contains one or more statements that define the policy.
    # The policy must follow the IAM syntax. For more information about the
    # contents of a JSON policy document, see [IAM JSON policy
    # reference](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies.html).
    #
    # If the policy isn't valid, Amazon Lex returns a validation exception.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class CreateResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy was attached to.
    member resource_arn : ::String, "resourceArn"

    # The current revision of the resource policy. Use the revision ID to
    # make sure that you are updating the most current version of a resource
    # policy when you add a policy statement to a resource, delete a
    # resource, or update a resource.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  class CreateResourcePolicyStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy is attached to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The name of the statement. The ID is the same as the `Sid` IAM
    # property. The statement name must be unique within the policy. For
    # more information, see [IAM JSON policy elements:
    # Sid](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_sid.html).
    member statement_id : ::String, "statementId", required: true

    # **Required.**
    # Determines whether the statement allows or denies access to the
    # resource.
    member effect : (AWS::LexModelsV2::Effect | ::String), "effect", converter: AWS::LexModelsV2::Converters::Effect, required: true

    # **Required.**
    # An IAM principal, such as an IAM user, IAM role, or Amazon Web
    # Services services that is allowed or denied access to a resource. For
    # more information, see [Amazon Web Services JSON policy elements:
    # Principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html).
    member principal : ::Array(AWS::LexModelsV2::Principal), "principal", required: true

    # **Required.**
    # The Amazon Lex action that this policy either allows or denies. The
    # action must apply to the resource type of the specified ARN. For more
    # information, see [Actions, resources, and condition keys for Amazon
    # Lex
    # V2](https://docs.aws.amazon.com/service-authorization/latest/reference/list_amazonlexv2.html).
    member action : ::Array(::String), "action", required: true

    # Specifies a condition when the policy is in effect. If the principal
    # of the policy is a service principal, you must provide two condition
    # blocks, one with a SourceAccount global condition key and one with a
    # SourceArn global condition key.
    #
    # For more information, see [IAM JSON policy elements:
    # Condition](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_condition.html).
    member condition : ::Hash(::String, ::Hash(::String, ::String)), "condition"

    # The identifier of the revision of the policy to edit. If this revision
    # ID doesn't match the current revision ID, Amazon Lex throws an
    # exception.
    #
    # If you don't specify a revision, Amazon Lex overwrites the contents of
    # the policy with the new values.
    member expected_revision_id : ::String, "expectedRevisionId", ignore_serialize: true, http: {location: :query, wire: "expectedRevisionId"}

    define_shape_methods
  end

  class CreateResourcePolicyStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy is attached to.
    member resource_arn : ::String, "resourceArn"

    # The current revision of the resource policy. Use the revision ID to
    # make sure that you are updating the most current version of a resource
    # policy when you add a policy statement to a resource, delete a
    # resource, or update a resource.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  class CreateSlotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the slot. Slot names must be unique within the bot that
    # contains the slot.
    member slot_name : ::String, "slotName", required: true

    # A description of the slot. Use this to help identify the slot in
    # lists.
    member description : ::String, "description"

    # The unique identifier for the slot type associated with this slot. The
    # slot type determines the values that can be entered into the slot.
    member slot_type_id : ::String, "slotTypeId"

    # **Required.**
    # Specifies prompts that Amazon Lex sends to the user to elicit a
    # response that provides the value for the slot.
    member value_elicitation_setting : AWS::LexModelsV2::SlotValueElicitationSetting, "valueElicitationSetting", required: true

    # Determines how slot values are used in Amazon CloudWatch logs. If the
    # value of the `obfuscationSetting` parameter is `DefaultObfuscation`,
    # slot values are obfuscated in the log output. If the value is `None`,
    # the actual value is present in the log output.
    #
    # The default is to obfuscate values in the CloudWatch logs.
    member obfuscation_setting : AWS::LexModelsV2::ObfuscationSetting, "obfuscationSetting"

    # **Required.**
    # The identifier of the bot associated with the slot.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot associated with the slot.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale that the slot will be used
    # in. The string must match one of the supported locales. All of the
    # bots, intents, slot types used by the slot must have the same locale.
    # For more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The identifier of the intent that contains the slot.
    member intent_id : ::String, "intentId", ignore_serialize: true, required: true, http: {location: :label, wire: "intentId"}

    # Indicates whether the slot returns multiple values in one response.
    # Multi-value slots are only available in the `en-US` locale. If you set
    # this value to `true` in any other locale, Amazon Lex throws a
    # `ValidationException`.
    #
    # If the `multipleValuesSetting` is not set, the default value is
    # `false`.
    member multiple_values_setting : AWS::LexModelsV2::MultipleValuesSetting, "multipleValuesSetting"

    # Specifications for the constituent sub slots and the expression for
    # the composite slot.
    member sub_slot_setting : AWS::LexModelsV2::SubSlotSetting, "subSlotSetting"

    define_shape_methods
  end

  class CreateSlotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier associated with the slot. Use this to identify
    # the slot when you update or delete it.
    member slot_id : ::String, "slotId"

    # The name specified for the slot.
    member slot_name : ::String, "slotName"

    # The description associated with the slot.
    member description : ::String, "description"

    # The unique identifier of the slot type associated with this slot.
    member slot_type_id : ::String, "slotTypeId"

    # The value elicitation settings specified for the slot.
    member value_elicitation_setting : AWS::LexModelsV2::SlotValueElicitationSetting, "valueElicitationSetting"

    # Indicates whether the slot is configured to obfuscate values in Amazon
    # CloudWatch logs.
    member obfuscation_setting : AWS::LexModelsV2::ObfuscationSetting, "obfuscationSetting"

    # The unique identifier of the bot associated with the slot.
    member bot_id : ::String, "botId"

    # The version of the bot associated with the slot.
    member bot_version : ::String, "botVersion"

    # The language and local specified for the slot.
    member locale_id : ::String, "localeId"

    # The unique identifier of the intent associated with the slot.
    member intent_id : ::String, "intentId"

    # The timestamp of the date and time that the slot was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the slot returns multiple values in one response.
    member multiple_values_setting : AWS::LexModelsV2::MultipleValuesSetting, "multipleValuesSetting"

    # Specifications for the constituent sub slots and the expression for
    # the composite slot.
    member sub_slot_setting : AWS::LexModelsV2::SubSlotSetting, "subSlotSetting"

    define_shape_methods
  end

  class CreateSlotTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for the slot. A slot type name must be unique within the
    # intent.
    member slot_type_name : ::String, "slotTypeName", required: true

    # A description of the slot type. Use the description to help identify
    # the slot type in lists.
    member description : ::String, "description"

    # A list of `SlotTypeValue` objects that defines the values that the
    # slot type can take. Each value can have a list of synonyms, additional
    # values that help train the machine learning model about the values
    # that it resolves for a slot.
    member slot_type_values : ::Array(AWS::LexModelsV2::SlotTypeValue), "slotTypeValues"

    # Determines the strategy that Amazon Lex uses to select a value from
    # the list of possible values. The field can be set to one of the
    # following values:
    #
    # - `ORIGINAL_VALUE` - Returns the value entered by the user, if the
    #   user value is similar to the slot value.
    # - `TOP_RESOLUTION` - If there is a resolution list for the slot,
    #   return the first value in the resolution list. If there is no
    #   resolution list, return null.
    #
    # If you don't specify the `valueSelectionSetting` parameter, the
    # default is `ORIGINAL_VALUE`.
    member value_selection_setting : AWS::LexModelsV2::SlotValueSelectionSetting, "valueSelectionSetting"

    # The built-in slot type used as a parent of this slot type. When you
    # define a parent slot type, the new slot type has the configuration of
    # the parent slot type.
    #
    # Only `AMAZON.AlphaNumeric` is supported.
    member parent_slot_type_signature : ::String, "parentSlotTypeSignature"

    # **Required.**
    # The identifier of the bot associated with this slot type.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The identifier of the bot version associated with this slot type.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale that the slot type will be
    # used in. The string must match one of the supported locales. All of
    # the bots, intents, and slots used by the slot type must have the same
    # locale. For more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # Sets the type of external information used to create the slot type.
    member external_source_setting : AWS::LexModelsV2::ExternalSourceSetting, "externalSourceSetting"

    # Specifications for a composite slot type.
    member composite_slot_type_setting : AWS::LexModelsV2::CompositeSlotTypeSetting, "compositeSlotTypeSetting"

    define_shape_methods
  end

  class CreateSlotTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the slot type. Use this to identify
    # the slot type in the `UpdateSlotType` and `DeleteSlotType` operations.
    member slot_type_id : ::String, "slotTypeId"

    # The name specified for the slot type.
    member slot_type_name : ::String, "slotTypeName"

    # The description specified for the slot type.
    member description : ::String, "description"

    # The list of values that the slot type can assume.
    member slot_type_values : ::Array(AWS::LexModelsV2::SlotTypeValue), "slotTypeValues"

    # The strategy that Amazon Lex uses to select a value from the list of
    # possible values.
    member value_selection_setting : AWS::LexModelsV2::SlotValueSelectionSetting, "valueSelectionSetting"

    # The signature of the base slot type specified for the slot type.
    member parent_slot_type_signature : ::String, "parentSlotTypeSignature"

    # The identifier for the bot associated with the slot type.
    member bot_id : ::String, "botId"

    # The version of the bot associated with the slot type.
    member bot_version : ::String, "botVersion"

    # The specified language and local specified for the slot type.
    member locale_id : ::String, "localeId"

    # A timestamp of the date and time that the slot type was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of external information used to create the slot type.
    member external_source_setting : AWS::LexModelsV2::ExternalSourceSetting, "externalSourceSetting"

    # Specifications for a composite slot type.
    member composite_slot_type_setting : AWS::LexModelsV2::CompositeSlotTypeSetting, "compositeSlotTypeSetting"

    define_shape_methods
  end

  class CreateTestSetDiscrepancyReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The test set Id for the test set discrepancy report.
    member test_set_id : ::String, "testSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "testSetId"}

    # **Required.**
    # The target bot for the test set discrepancy report.
    member target : AWS::LexModelsV2::TestSetDiscrepancyReportResourceTarget, "target", required: true

    define_shape_methods
  end

  class CreateTestSetDiscrepancyReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the test set discrepancy report to describe.
    member test_set_discrepancy_report_id : ::String, "testSetDiscrepancyReportId"

    # The creation date and time for the test set discrepancy report.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The test set Id for the test set discrepancy report.
    member test_set_id : ::String, "testSetId"

    # The target bot for the test set discrepancy report.
    member target : AWS::LexModelsV2::TestSetDiscrepancyReportResourceTarget, "target"

    define_shape_methods
  end

  class CreateUploadUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class CreateUploadUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An identifier for a unique import job. Use it when you call the
    # [StartImport](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_StartImport.html)
    # operation.
    member import_id : ::String, "importId"

    # A pre-signed S3 write URL. Upload the zip archive file that contains
    # the definition of your bot or bot locale.
    member upload_url : ::String, "uploadUrl"

    define_shape_methods
  end

  # A custom response string that Amazon Lex sends to your application. You
  # define the content and structure the string.
  class CustomPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The string that is sent to your application.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # The unique entry identifier for the custom vocabulary items.
  class CustomVocabularyEntryId
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique item identifier for the custom vocabulary items.
    member item_id : ::String, "itemId", required: true

    define_shape_methods
  end

  # Provides the parameters required for exporting a custom vocabulary.
  class CustomVocabularyExportSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot that contains the custom vocabulary to
    # export.
    member bot_id : ::String, "botId", required: true

    # **Required.**
    # The version of the bot that contains the custom vocabulary to export.
    member bot_version : ::String, "botVersion", required: true

    # **Required.**
    # The locale of the bot that contains the custom vocabulary to export.
    member locale_id : ::String, "localeId", required: true

    define_shape_methods
  end

  # Provides the parameters required for importing a custom vocabulary.
  class CustomVocabularyImportSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot to import the custom vocabulary to.
    member bot_id : ::String, "botId", required: true

    # **Required.**
    # The version of the bot to import the custom vocabulary to.
    member bot_version : ::String, "botVersion", required: true

    # **Required.**
    # The identifier of the local to import the custom vocabulary to. The
    # value must be `en_GB`.
    member locale_id : ::String, "localeId", required: true

    define_shape_methods
  end

  # The unique custom vocabulary item from the custom vocabulary list.
  class CustomVocabularyItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique item identifer for the custom vocabulary item from the
    # custom vocabulary list.
    member item_id : ::String, "itemId", required: true

    # **Required.**
    # The unique phrase for the custom vocabulary item from the custom
    # vocabulary list.
    member phrase : ::String, "phrase", required: true

    # The weight assigned for the custom vocabulary item from the custom
    # vocabulary list.
    member weight : ::Int32, "weight"

    # The DisplayAs value for the custom vocabulary item from the custom
    # vocabulary list.
    member display_as : ::String, "displayAs"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::CustomVocabularyStatus, CustomVocabularyStatus,
    {Ready, "Ready", ""},
    {Deleting, "Deleting", ""},
    {Exporting, "Exporting", ""},
    {Importing, "Importing", ""},
    {Creating, "Creating", ""},
  )

  # Specifies the DTMF input specifications.
  class DTMFSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum number of DTMF digits allowed in an utterance.
    member max_length : ::Int32, "maxLength", required: true

    # **Required.**
    # How long the bot should wait after the last DTMF character input
    # before assuming that the input has concluded.
    member end_timeout_ms : ::Int32, "endTimeoutMs", required: true

    # **Required.**
    # The DTMF character that clears the accumulated DTMF digits and
    # immediately ends the input.
    member deletion_character : ::String, "deletionCharacter", required: true

    # **Required.**
    # The DTMF character that immediately ends input. If the user does not
    # press this character, the input ends after the end timeout.
    member end_character : ::String, "endCharacter", required: true

    define_shape_methods
  end

  # By default, data stored by Amazon Lex is encrypted. The `DataPrivacy`
  # structure provides settings that determine how Amazon Lex handles
  # special cases of securing the data for your bot.
  class DataPrivacy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # For each Amazon Lex bot created with the Amazon Lex Model Building
    # Service, you must specify whether your use of Amazon Lex is related to
    # a website, program, or other application that is directed or targeted,
    # in whole or in part, to children under age 13 and subject to the
    # Children's Online Privacy Protection Act (COPPA) by specifying `true`
    # or `false` in the `childDirected` field. By specifying `true` in the
    # `childDirected` field, you confirm that your use of Amazon Lex **is**
    # related to a website, program, or other application that is directed
    # or targeted, in whole or in part, to children under age 13 and subject
    # to COPPA. By specifying `false` in the `childDirected` field, you
    # confirm that your use of Amazon Lex **is not** related to a website,
    # program, or other application that is directed or targeted, in whole
    # or in part, to children under age 13 and subject to COPPA. You may not
    # specify a default value for the `childDirected` field that does not
    # accurately reflect whether your use of Amazon Lex is related to a
    # website, program, or other application that is directed or targeted,
    # in whole or in part, to children under age 13 and subject to COPPA. If
    # your use of Amazon Lex relates to a website, program, or other
    # application that is directed in whole or in part, to children under
    # age 13, you must obtain any required verifiable parental consent under
    # COPPA. For information regarding the use of Amazon Lex in connection
    # with websites, programs, or other applications that are directed or
    # targeted, in whole or in part, to children under age 13, see the
    # [Amazon Lex FAQ](http://aws.amazon.com/lex/faqs#data-security).
    member child_directed : ::Bool, "childDirected", default: false, required: true

    define_shape_methods
  end

  # Contains details about the configuration of the knowledge store used for
  # the `AMAZON.QnAIntent`. You must have already created the knowledge
  # store and indexed the documents within it.
  class DataSourceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains details about the configuration of the Amazon OpenSearch
    # Service database used for the `AMAZON.QnAIntent`. To create a domain,
    # follow the steps at [Creating and managing Amazon OpenSearch Service
    # domains](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html).
    member opensearch_configuration : AWS::LexModelsV2::OpensearchConfiguration, "opensearchConfiguration"

    # Contains details about the configuration of the Amazon Kendra index
    # used for the `AMAZON.QnAIntent`. To create a Amazon Kendra index,
    # follow the steps at [Creating an
    # index](https://docs.aws.amazon.com/kendra/latest/dg/create-index.html).
    member kendra_configuration : AWS::LexModelsV2::QnAKendraConfiguration, "kendraConfiguration"

    # Contains details about the configuration of the Amazon Bedrock
    # knowledge base used for the `AMAZON.QnAIntent`. To set up a knowledge
    # base, follow the steps at [Building a knowledge
    # base](https://docs.aws.amazon.com/bedrock/latest/userguide/knowledge-base.html).
    member bedrock_knowledge_store_configuration : AWS::LexModelsV2::BedrockKnowledgeStoreConfiguration, "bedrockKnowledgeStoreConfiguration"

    define_shape_methods
  end

  # The object used for specifying the data range that the customer wants
  # Amazon Lex to read through in the input transcripts.
  class DateRangeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A timestamp indicating the start date for the date range filter.
    member start_date_time : ::Time, "startDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A timestamp indicating the end date for the date range filter.
    member end_date_time : ::Time, "endDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Configuration settings for integrating Deepgram speech-to-text models
  # with Amazon Lex.
  class DeepgramSpeechModelConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Secrets Manager secret that
    # contains the Deepgram API token.
    member api_token_secret_arn : ::String, "apiTokenSecretArn", required: true

    # The identifier of the Deepgram speech-to-text model to use for
    # processing speech input.
    member model_id : ::String, "modelId"

    define_shape_methods
  end

  # A set of actions that Amazon Lex should run if none of the other
  # conditions are met.
  class DefaultConditionalBranch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next step in the conversation.
    member next_step : AWS::LexModelsV2::DialogState, "nextStep"

    member response : AWS::LexModelsV2::ResponseSpecification, "response"

    define_shape_methods
  end

  class DeleteBotAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot alias to delete.
    member bot_alias_id : ::String, "botAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "botAliasId"}

    # **Required.**
    # The unique identifier of the bot associated with the alias to delete.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # By default, Amazon Lex checks if any other resource, such as a bot
    # network, is using the bot alias before it is deleted and throws a
    # `ResourceInUseException` exception if the alias is being used by
    # another resource. Set this parameter to `true` to skip this check and
    # remove the alias even if it is being used by another resource.
    member skip_resource_in_use_check : ::Bool, "skipResourceInUseCheck", ignore_serialize: true, http: {location: :query, wire: "skipResourceInUseCheck"}

    define_shape_methods
  end

  class DeleteBotAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot alias to delete.
    member bot_alias_id : ::String, "botAliasId"

    # The unique identifier of the bot that contains the alias to delete.
    member bot_id : ::String, "botId"

    # The current status of the alias. The status is `Deleting` while the
    # alias is in the process of being deleted. Once the alias is deleted,
    # it will no longer appear in the list of aliases returned by the
    # `ListBotAliases` operation.
    member bot_alias_status : (AWS::LexModelsV2::BotAliasStatus | ::String), "botAliasStatus", converter: AWS::LexModelsV2::Converters::BotAliasStatus

    define_shape_methods
  end

  class DeleteBotAnalyzerRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The unique identifier of the analysis request whose recommendations
    # should be deleted.
    member bot_analyzer_request_id : ::String, "botAnalyzerRequestId", ignore_serialize: true, required: true, http: {location: :label, wire: "botAnalyzerRequestId"}

    define_shape_methods
  end

  class DeleteBotAnalyzerRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteBotLocaleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot that contains the locale.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot that contains the locale.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale that will be deleted. The
    # string must match one of the supported locales. For more information,
    # see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    define_shape_methods
  end

  class DeleteBotLocaleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that contained the deleted locale.
    member bot_id : ::String, "botId"

    # The version of the bot that contained the deleted locale.
    member bot_version : ::String, "botVersion"

    # The language and locale of the deleted locale.
    member locale_id : ::String, "localeId"

    # The status of deleting the bot locale. The locale first enters the
    # `Deleting` status. Once the locale is deleted it no longer appears in
    # the list of locales for the bot.
    member bot_locale_status : (AWS::LexModelsV2::BotLocaleStatus | ::String), "botLocaleStatus", converter: AWS::LexModelsV2::Converters::BotLocaleStatus

    define_shape_methods
  end

  class DeleteBotReplicaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of the replicated bot to be deleted from the secondary
    # region
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The secondary region of the replicated bot that will be deleted.
    member replica_region : ::String, "replicaRegion", ignore_serialize: true, required: true, http: {location: :label, wire: "replicaRegion"}

    define_shape_methods
  end

  class DeleteBotReplicaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique bot ID of the replicated bot generated.
    member bot_id : ::String, "botId"

    # The region of the replicated bot generated.
    member replica_region : ::String, "replicaRegion"

    # The operational status of the replicated bot generated.
    member bot_replica_status : (AWS::LexModelsV2::BotReplicaStatus | ::String), "botReplicaStatus", converter: AWS::LexModelsV2::Converters::BotReplicaStatus

    define_shape_methods
  end

  class DeleteBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot to delete.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # By default, Amazon Lex checks if any other resource, such as an alias
    # or bot network, is using the bot version before it is deleted and
    # throws a `ResourceInUseException` exception if the bot is being used
    # by another resource. Set this parameter to `true` to skip this check
    # and remove the bot even if it is being used by another resource.
    member skip_resource_in_use_check : ::Bool, "skipResourceInUseCheck", ignore_serialize: true, http: {location: :query, wire: "skipResourceInUseCheck"}

    define_shape_methods
  end

  class DeleteBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot that Amazon Lex is deleting.
    member bot_id : ::String, "botId"

    # The current status of the bot. The status is `Deleting` while the bot
    # and its associated resources are being deleted.
    member bot_status : (AWS::LexModelsV2::BotStatus | ::String), "botStatus", converter: AWS::LexModelsV2::Converters::BotStatus

    define_shape_methods
  end

  class DeleteBotVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot that contains the version.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot to delete.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # By default, Amazon Lex checks if any other resource, such as an alias
    # or bot network, is using the bot version before it is deleted and
    # throws a `ResourceInUseException` exception if the version is being
    # used by another resource. Set this parameter to `true` to skip this
    # check and remove the version even if it is being used by another
    # resource.
    member skip_resource_in_use_check : ::Bool, "skipResourceInUseCheck", ignore_serialize: true, http: {location: :query, wire: "skipResourceInUseCheck"}

    define_shape_methods
  end

  class DeleteBotVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that is being deleted.
    member bot_id : ::String, "botId"

    # The version of the bot that is being deleted.
    member bot_version : ::String, "botVersion"

    # The current status of the bot.
    member bot_status : (AWS::LexModelsV2::BotStatus | ::String), "botStatus", converter: AWS::LexModelsV2::Converters::BotStatus

    define_shape_methods
  end

  class DeleteCustomVocabularyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot to remove the custom vocabulary from.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot to remove the custom vocabulary from.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The locale identifier for the locale that contains the custom
    # vocabulary to remove.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    define_shape_methods
  end

  class DeleteCustomVocabularyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that the custom vocabulary was removed from.
    member bot_id : ::String, "botId"

    # The version of the bot that the custom vocabulary was removed from.
    member bot_version : ::String, "botVersion"

    # The locale identifier for the locale that the custom vocabulary was
    # removed from.
    member locale_id : ::String, "localeId"

    # The status of removing the custom vocabulary.
    member custom_vocabulary_status : (AWS::LexModelsV2::CustomVocabularyStatus | ::String), "customVocabularyStatus", converter: AWS::LexModelsV2::Converters::CustomVocabularyStatus

    define_shape_methods
  end

  class DeleteExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the export to delete.
    member export_id : ::String, "exportId", ignore_serialize: true, required: true, http: {location: :label, wire: "exportId"}

    define_shape_methods
  end

  class DeleteExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the deleted export.
    member export_id : ::String, "exportId"

    # The current status of the deletion. When the deletion is complete, the
    # export will no longer be returned by the
    # [ListExports](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListExports.html)
    # operation and calls to the
    # [DescribeExport](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_DescribeExport.html)
    # operation with the export identifier will fail.
    member export_status : (AWS::LexModelsV2::ExportStatus | ::String), "exportStatus", converter: AWS::LexModelsV2::Converters::ExportStatus

    define_shape_methods
  end

  class DeleteImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the import to delete.
    member import_id : ::String, "importId", ignore_serialize: true, required: true, http: {location: :label, wire: "importId"}

    define_shape_methods
  end

  class DeleteImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the deleted import.
    member import_id : ::String, "importId"

    # The current status of the deletion. When the deletion is complete, the
    # import will no longer be returned by the
    # [ListImports](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListImports.html)
    # operation and calls to the
    # [DescribeImport](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_DescribeImport.html)
    # operation with the import identifier will fail.
    member import_status : (AWS::LexModelsV2::ImportStatus | ::String), "importStatus", converter: AWS::LexModelsV2::Converters::ImportStatus

    define_shape_methods
  end

  class DeleteIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the intent to delete.
    member intent_id : ::String, "intentId", ignore_serialize: true, required: true, http: {location: :label, wire: "intentId"}

    # **Required.**
    # The identifier of the bot associated with the intent.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot associated with the intent.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale where the bot will be
    # deleted. The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bot or bot alias that has the
    # resource policy attached.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # The identifier of the revision to edit. If this ID doesn't match the
    # current revision number, Amazon Lex returns an exception
    #
    # If you don't specify a revision ID, Amazon Lex will delete the current
    # policy.
    member expected_revision_id : ::String, "expectedRevisionId", ignore_serialize: true, http: {location: :query, wire: "expectedRevisionId"}

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy was deleted from.
    member resource_arn : ::String, "resourceArn"

    # The current revision of the resource policy. Use the revision ID to
    # make sure that you are updating the most current version of a resource
    # policy when you add a policy statement to a resource, delete a
    # resource, or update a resource.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  class DeleteResourcePolicyStatementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy is attached to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The name of the statement (SID) to delete from the policy.
    member statement_id : ::String, "statementId", ignore_serialize: true, required: true, http: {location: :label, wire: "statementId"}

    # The identifier of the revision of the policy to delete the statement
    # from. If this revision ID doesn't match the current revision ID,
    # Amazon Lex throws an exception.
    #
    # If you don't specify a revision, Amazon Lex removes the current
    # contents of the statement.
    member expected_revision_id : ::String, "expectedRevisionId", ignore_serialize: true, http: {location: :query, wire: "expectedRevisionId"}

    define_shape_methods
  end

  class DeleteResourcePolicyStatementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy statement was removed from.
    member resource_arn : ::String, "resourceArn"

    # The current revision of the resource policy. Use the revision ID to
    # make sure that you are updating the most current version of a resource
    # policy when you add a policy statement to a resource, delete a
    # resource, or update a resource.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  class DeleteSlotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the slot to delete.
    member slot_id : ::String, "slotId", ignore_serialize: true, required: true, http: {location: :label, wire: "slotId"}

    # **Required.**
    # The identifier of the bot associated with the slot to delete.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot associated with the slot to delete.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale that the slot will be
    # deleted from. The string must match one of the supported locales. For
    # more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The identifier of the intent associated with the slot.
    member intent_id : ::String, "intentId", ignore_serialize: true, required: true, http: {location: :label, wire: "intentId"}

    define_shape_methods
  end

  class DeleteSlotTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the slot type to delete.
    member slot_type_id : ::String, "slotTypeId", ignore_serialize: true, required: true, http: {location: :label, wire: "slotTypeId"}

    # **Required.**
    # The identifier of the bot associated with the slot type.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot associated with the slot type.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale that the slot type will be
    # deleted from. The string must match one of the supported locales. For
    # more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # By default, the `DeleteSlotType` operations throws a
    # `ResourceInUseException` exception if you try to delete a slot type
    # used by a slot. Set the `skipResourceInUseCheck` parameter to `true`
    # to skip this check and remove the slot type even if a slot uses it.
    member skip_resource_in_use_check : ::Bool, "skipResourceInUseCheck", ignore_serialize: true, http: {location: :query, wire: "skipResourceInUseCheck"}

    define_shape_methods
  end

  class DeleteTestSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The test set Id of the test set to be deleted.
    member test_set_id : ::String, "testSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "testSetId"}

    define_shape_methods
  end

  class DeleteUtterancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot that contains the utterances.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # The identifier of the language and locale where the utterances were
    # collected. The string must match one of the supported locales. For
    # more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, http: {location: :query, wire: "localeId"}

    # The unique identifier of the session with the user. The ID is returned
    # in the response from the
    # [RecognizeText](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_runtime_RecognizeText.html)
    # and
    # [RecognizeUtterance](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_runtime_RecognizeUtterance.html)
    # operations.
    member session_id : ::String, "sessionId", ignore_serialize: true, http: {location: :query, wire: "sessionId"}

    define_shape_methods
  end

  class DeleteUtterancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeBotAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot alias to describe.
    member bot_alias_id : ::String, "botAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "botAliasId"}

    # **Required.**
    # The identifier of the bot associated with the bot alias to describe.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    define_shape_methods
  end

  class DescribeBotAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot alias.
    member bot_alias_id : ::String, "botAliasId"

    # The name of the bot alias.
    member bot_alias_name : ::String, "botAliasName"

    # The description of the bot alias.
    member description : ::String, "description"

    # The version of the bot associated with the bot alias.
    member bot_version : ::String, "botVersion"

    # The locale settings that are unique to the alias.
    member bot_alias_locale_settings : ::Hash(::String, AWS::LexModelsV2::BotAliasLocaleSettings), "botAliasLocaleSettings"

    # Specifics of how Amazon Lex logs text and audio conversations with the
    # bot associated with the alias.
    member conversation_log_settings : AWS::LexModelsV2::ConversationLogSettings, "conversationLogSettings"

    member sentiment_analysis_settings : AWS::LexModelsV2::SentimentAnalysisSettings, "sentimentAnalysisSettings"

    # A list of events that affect a bot alias. For example, an event is
    # recorded when the version that the alias points to changes.
    member bot_alias_history_events : ::Array(AWS::LexModelsV2::BotAliasHistoryEvent), "botAliasHistoryEvents"

    # The current status of the alias. When the alias is `Available`, the
    # alias is ready for use with your bot.
    member bot_alias_status : (AWS::LexModelsV2::BotAliasStatus | ::String), "botAliasStatus", converter: AWS::LexModelsV2::Converters::BotAliasStatus

    # The identifier of the bot associated with the bot alias.
    member bot_id : ::String, "botId"

    # A timestamp of the date and time that the alias was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the alias was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of the networks to which the bot alias you described belongs.
    member parent_bot_networks : ::Array(AWS::LexModelsV2::ParentBotNetwork), "parentBotNetworks"

    define_shape_methods
  end

  class DescribeBotAnalyzerRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The unique identifier of the analysis request.
    member bot_analyzer_request_id : ::String, "botAnalyzerRequestId", ignore_serialize: true, required: true, http: {location: :label, wire: "botAnalyzerRequestId"}

    # If the response from a previous request was truncated, the `nextToken`
    # value is used to retrieve the next page of recommendations.
    member next_token : ::String, "nextToken"

    # The maximum number of recommendations to return in the response. The
    # default is 5.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeBotAnalyzerRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot.
    member bot_id : ::String, "botId"

    # The version of the bot that was analyzed.
    member bot_version : ::String, "botVersion"

    # The locale identifier of the bot locale that was analyzed.
    member locale_id : ::String, "localeId"

    # The current status of the analysis.
    #
    # Valid Values: `Processing | Available | Failed | Stopping | Stopped`
    member bot_analyzer_status : (AWS::LexModelsV2::BotAnalyzerStatus | ::String), "botAnalyzerStatus", converter: AWS::LexModelsV2::Converters::BotAnalyzerStatus

    # The date and time when the analysis was initiated.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of recommendations for optimizing your bot configuration. Each
    # recommendation includes the issue location, priority, description, and
    # proposed fix.
    member bot_analyzer_recommendation_list : ::Array(AWS::LexModelsV2::BotAnalyzerRecommendation), "botAnalyzerRecommendationList"

    # If the response is truncated, this token can be used in a subsequent
    # request to retrieve the next page of recommendations.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class DescribeBotLocaleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot associated with the locale.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot associated with the locale.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The unique identifier of the locale to describe. The string must match
    # one of the supported locales. For more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    define_shape_methods
  end

  class DescribeBotLocaleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot associated with the locale.
    member bot_id : ::String, "botId"

    # The version of the bot associated with the locale.
    member bot_version : ::String, "botVersion"

    # The unique identifier of the described locale.
    member locale_id : ::String, "localeId"

    # The name of the locale.
    member locale_name : ::String, "localeName"

    # The description of the locale.
    member description : ::String, "description"

    # The confidence threshold where Amazon Lex inserts the
    # `AMAZON.FallbackIntent` and `AMAZON.KendraSearchIntent` intents in the
    # list of possible intents for an utterance.
    member nlu_intent_confidence_threshold : ::Float64, "nluIntentConfidenceThreshold", converter: AWS::JSON::Float64Converter

    # The Amazon Polly voice Amazon Lex uses for voice interaction with the
    # user.
    member voice_settings : AWS::LexModelsV2::VoiceSettings, "voiceSettings"

    # The unified speech settings configured for the bot locale.
    member unified_speech_settings : AWS::LexModelsV2::UnifiedSpeechSettings, "unifiedSpeechSettings"

    # The audio filler settings configured for the bot locale.
    member audio_filler_settings : AWS::LexModelsV2::AudioFillerSettings, "audioFillerSettings"

    # The speech-to-text settings configured for the bot locale.
    member speech_recognition_settings : AWS::LexModelsV2::SpeechRecognitionSettings, "speechRecognitionSettings"

    # The number of intents defined for the locale.
    member intents_count : ::Int32, "intentsCount"

    # The number of slot types defined for the locale.
    member slot_types_count : ::Int32, "slotTypesCount"

    # The status of the bot. If the status is `Failed`, the reasons for the
    # failure are listed in the `failureReasons` field.
    member bot_locale_status : (AWS::LexModelsV2::BotLocaleStatus | ::String), "botLocaleStatus", converter: AWS::LexModelsV2::Converters::BotLocaleStatus

    # if `botLocaleStatus` is `Failed`, Amazon Lex explains why it failed to
    # build the bot.
    member failure_reasons : ::Array(::String), "failureReasons"

    # The date and time that the locale was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the locale was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the locale was last submitted for building.
    member last_build_submitted_date_time : ::Time, "lastBuildSubmittedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # History of changes, such as when a locale is used in an alias, that
    # have taken place for the locale.
    member bot_locale_history_events : ::Array(AWS::LexModelsV2::BotLocaleHistoryEvent), "botLocaleHistoryEvents"

    # Recommended actions to take to resolve an error in the
    # `failureReasons` field.
    member recommended_actions : ::Array(::String), "recommendedActions"

    # Contains settings for Amazon Bedrock's generative AI features for your
    # bot locale.
    member generative_ai_settings : AWS::LexModelsV2::GenerativeAISettings, "generativeAISettings"

    # The sensitivity level for voice activity detection (VAD) configured
    # for the bot locale.
    member speech_detection_sensitivity : (AWS::LexModelsV2::SpeechDetectionSensitivity | ::String), "speechDetectionSensitivity", converter: AWS::LexModelsV2::Converters::SpeechDetectionSensitivity

    # The speaker diarization settings configured for the bot locale.
    member speaker_diarization_settings : AWS::LexModelsV2::SpeakerDiarizationSettings, "speakerDiarizationSettings"

    define_shape_methods
  end

  class DescribeBotRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot associated with the bot
    # recommendation.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot associated with the bot recommendation.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the bot recommendation to
    # describe. The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The identifier of the bot recommendation to describe.
    member bot_recommendation_id : ::String, "botRecommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "botRecommendationId"}

    define_shape_methods
  end

  class DescribeBotRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot associated with the bot recommendation.
    member bot_id : ::String, "botId"

    # The version of the bot associated with the bot recommendation.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale of the bot recommendation to
    # describe.
    member locale_id : ::String, "localeId"

    # The status of the bot recommendation. If the status is Failed, then
    # the reasons for the failure are listed in the failureReasons field.
    member bot_recommendation_status : (AWS::LexModelsV2::BotRecommendationStatus | ::String), "botRecommendationStatus", converter: AWS::LexModelsV2::Converters::BotRecommendationStatus

    # The identifier of the bot recommendation being described.
    member bot_recommendation_id : ::String, "botRecommendationId"

    # If botRecommendationStatus is Failed, Amazon Lex explains why.
    member failure_reasons : ::Array(::String), "failureReasons"

    # The date and time that the bot recommendation was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the bot recommendation was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The object representing the Amazon S3 bucket containing the
    # transcript, as well as the associated metadata.
    member transcript_source_setting : AWS::LexModelsV2::TranscriptSourceSetting, "transcriptSourceSetting"

    # The object representing the passwords that were used to encrypt the
    # data related to the bot recommendation results, as well as the KMS key
    # ARN used to encrypt the associated metadata.
    member encryption_setting : AWS::LexModelsV2::EncryptionSetting, "encryptionSetting"

    # The object representing the URL of the bot definition, the URL of the
    # associated transcript and a statistical summary of the bot
    # recommendation results.
    member bot_recommendation_results : AWS::LexModelsV2::BotRecommendationResults, "botRecommendationResults"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", bot_version="
      @bot_version.inspect(io)
      io << ", locale_id="
      @locale_id.inspect(io)
      io << ", bot_recommendation_status="
      @bot_recommendation_status.inspect(io)
      io << ", bot_recommendation_id="
      @bot_recommendation_id.inspect(io)
      io << ", failure_reasons="
      @failure_reasons.inspect(io)
      io << ", creation_date_time="
      @creation_date_time.inspect(io)
      io << ", last_updated_date_time="
      @last_updated_date_time.inspect(io)
      io << ", transcript_source_setting="
      @transcript_source_setting.inspect(io)
      io << ", encryption_setting="
      io << "[REDACTED]"
      io << ", bot_recommendation_results="
      @bot_recommendation_results.inspect(io)
      io << ">"
    end
  end

  class DescribeBotReplicaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The request for the unique bot ID of the replicated bot being
    # monitored.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The request for the region of the replicated bot being monitored.
    member replica_region : ::String, "replicaRegion", ignore_serialize: true, required: true, http: {location: :label, wire: "replicaRegion"}

    define_shape_methods
  end

  class DescribeBotReplicaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique bot ID of the replicated bot being monitored.
    member bot_id : ::String, "botId"

    # The region of the replicated bot being monitored.
    member replica_region : ::String, "replicaRegion"

    # The source region of the replicated bot being monitored.
    member source_region : ::String, "sourceRegion"

    # The creation date and time of the replicated bot being monitored.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The operational status of the replicated bot being monitored.
    member bot_replica_status : (AWS::LexModelsV2::BotReplicaStatus | ::String), "botReplicaStatus", converter: AWS::LexModelsV2::Converters::BotReplicaStatus

    # The failure reasons the bot being monitored failed to replicate.
    member failure_reasons : ::Array(::String), "failureReasons"

    define_shape_methods
  end

  class DescribeBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot to describe.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    define_shape_methods
  end

  class DescribeBotResourceGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot for which to return the generation
    # details.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot for which to return the generation details.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The locale of the bot for which to return the generation details.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The unique identifier of the generation request for which to return
    # the generation details.
    member generation_id : ::String, "generationId", ignore_serialize: true, required: true, http: {location: :label, wire: "generationId"}

    define_shape_methods
  end

  class DescribeBotResourceGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot for which the generation request was
    # made.
    member bot_id : ::String, "botId"

    # The version of the bot for which the generation request was made.
    member bot_version : ::String, "botVersion"

    # The locale of the bot for which the generation request was made.
    member locale_id : ::String, "localeId"

    # The generation ID for which to return the generation details.
    member generation_id : ::String, "generationId"

    # A list of reasons why the generation of bot resources through natural
    # language description failed.
    member failure_reasons : ::Array(::String), "failureReasons"

    # The status of the generation request.
    member generation_status : (AWS::LexModelsV2::GenerationStatus | ::String), "generationStatus", converter: AWS::LexModelsV2::Converters::GenerationStatus

    # The prompt used in the generation request.
    member generation_input_prompt : ::String, "generationInputPrompt"

    # The Amazon S3 location of the generated bot locale configuration.
    member generated_bot_locale_url : ::String, "generatedBotLocaleUrl"

    # The date and time at which the item was generated.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the model used to generate the bot resources.
    member model_arn : ::String, "modelArn"

    # The date and time at which the generated item was updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot.
    member bot_id : ::String, "botId"

    # The name of the bot.
    member bot_name : ::String, "botName"

    # The description of the bot.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of an IAM role that has permission to
    # access the bot.
    member role_arn : ::String, "roleArn"

    # Settings for managing data privacy of the bot and its conversations
    # with users.
    member data_privacy : AWS::LexModelsV2::DataPrivacy, "dataPrivacy"

    # The maximum time in seconds that Amazon Lex retains the data gathered
    # in a conversation.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # The current status of the bot. When the status is `Available` the bot
    # is ready to be used in conversations with users.
    member bot_status : (AWS::LexModelsV2::BotStatus | ::String), "botStatus", converter: AWS::LexModelsV2::Converters::BotStatus

    # A timestamp of the date and time that the bot was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the bot was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of the bot that was described.
    member bot_type : (AWS::LexModelsV2::BotType | ::String), "botType", converter: AWS::LexModelsV2::Converters::BotType

    # The list of bots in the network that was described.
    member bot_members : ::Array(AWS::LexModelsV2::BotMember), "botMembers"

    # If the `botStatus` is `Failed`, this contains a list of reasons that
    # the bot couldn't be built.
    member failure_reasons : ::Array(::String), "failureReasons"

    # Contains the configuration for error logging that specifies where and
    # how bot errors are recorded, including destinations like CloudWatch
    # Logs.
    member error_log_settings : AWS::LexModelsV2::ErrorLogSettings, "errorLogSettings"

    define_shape_methods
  end

  class DescribeBotVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot containing the version to return metadata
    # for.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot to return metadata for.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    define_shape_methods
  end

  class DescribeBotVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that contains the version.
    member bot_id : ::String, "botId"

    # The name of the bot that contains the version.
    member bot_name : ::String, "botName"

    # The version of the bot that was described.
    member bot_version : ::String, "botVersion"

    # The description specified for the bot.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of an IAM role that has permission to
    # access the bot version.
    member role_arn : ::String, "roleArn"

    # Data privacy settings for the bot version.
    member data_privacy : AWS::LexModelsV2::DataPrivacy, "dataPrivacy"

    # The number of seconds that a session with the bot remains active
    # before it is discarded by Amazon Lex.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # The current status of the bot. When the status is `Available`, the bot
    # version is ready for use.
    member bot_status : (AWS::LexModelsV2::BotStatus | ::String), "botStatus", converter: AWS::LexModelsV2::Converters::BotStatus

    # If the `botStatus` is `Failed`, this contains a list of reasons that
    # the version couldn't be built.
    member failure_reasons : ::Array(::String), "failureReasons"

    # A timestamp of the date and time that the bot version was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A list of the networks to which the bot version you described belongs.
    member parent_bot_networks : ::Array(AWS::LexModelsV2::ParentBotNetwork), "parentBotNetworks"

    # The type of the bot in the version that was described.
    member bot_type : (AWS::LexModelsV2::BotType | ::String), "botType", converter: AWS::LexModelsV2::Converters::BotType

    # The members of bot network in the version that was described.
    member bot_members : ::Array(AWS::LexModelsV2::BotMember), "botMembers"

    define_shape_methods
  end

  class DescribeCustomVocabularyMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot that contains the custom vocabulary.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The bot version of the bot to return metadata for.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The locale to return the custom vocabulary information for. The locale
    # must be `en_GB`.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    define_shape_methods
  end

  class DescribeCustomVocabularyMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that contains the custom vocabulary.
    member bot_id : ::String, "botId"

    # The version of the bot that contains the custom vocabulary to
    # describe.
    member bot_version : ::String, "botVersion"

    # The locale that contains the custom vocabulary to describe.
    member locale_id : ::String, "localeId"

    # The status of the custom vocabulary. If the status is `Ready` the
    # custom vocabulary is ready to use.
    member custom_vocabulary_status : (AWS::LexModelsV2::CustomVocabularyStatus | ::String), "customVocabularyStatus", converter: AWS::LexModelsV2::Converters::CustomVocabularyStatus

    # The date and time that the custom vocabulary was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the custom vocabulary was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the export to describe.
    member export_id : ::String, "exportId", ignore_serialize: true, required: true, http: {location: :label, wire: "exportId"}

    define_shape_methods
  end

  class DescribeExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the described export.
    member export_id : ::String, "exportId"

    # The bot, bot ID, and optional locale ID of the exported bot or bot
    # locale.
    member resource_specification : AWS::LexModelsV2::ExportResourceSpecification, "resourceSpecification"

    # The file format used in the files that describe the resource.
    member file_format : (AWS::LexModelsV2::ImportExportFileFormat | ::String), "fileFormat", converter: AWS::LexModelsV2::Converters::ImportExportFileFormat

    # The status of the export. When the status is `Complete` the export
    # archive file is available for download.
    member export_status : (AWS::LexModelsV2::ExportStatus | ::String), "exportStatus", converter: AWS::LexModelsV2::Converters::ExportStatus

    # If the `exportStatus` is failed, contains one or more reasons why the
    # export could not be completed.
    member failure_reasons : ::Array(::String), "failureReasons"

    # A pre-signed S3 URL that points to the bot or bot locale archive. The
    # URL is only available for 5 minutes after calling the `DescribeExport`
    # operation.
    member download_url : ::String, "downloadUrl"

    # The date and time that the export was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The last date and time that the export was updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the import to describe.
    member import_id : ::String, "importId", ignore_serialize: true, required: true, http: {location: :label, wire: "importId"}

    define_shape_methods
  end

  class DescribeImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the described import.
    member import_id : ::String, "importId"

    # The specifications of the imported bot, bot locale, or custom
    # vocabulary.
    member resource_specification : AWS::LexModelsV2::ImportResourceSpecification, "resourceSpecification"

    # The unique identifier that Amazon Lex assigned to the resource created
    # by the import.
    member imported_resource_id : ::String, "importedResourceId"

    # The name of the imported resource.
    member imported_resource_name : ::String, "importedResourceName"

    # The strategy used when there was a name conflict between the imported
    # resource and an existing resource. When the merge strategy is
    # `FailOnConflict` existing resources are not overwritten and the import
    # fails.
    member merge_strategy : (AWS::LexModelsV2::MergeStrategy | ::String), "mergeStrategy", converter: AWS::LexModelsV2::Converters::MergeStrategy

    # The status of the import process. When the status is `Completed` the
    # resource is imported and ready for use.
    member import_status : (AWS::LexModelsV2::ImportStatus | ::String), "importStatus", converter: AWS::LexModelsV2::Converters::ImportStatus

    # If the `importStatus` field is `Failed`, this provides one or more
    # reasons for the failure.
    member failure_reasons : ::Array(::String), "failureReasons"

    # The date and time that the import was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the import was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the intent to describe.
    member intent_id : ::String, "intentId", ignore_serialize: true, required: true, http: {location: :label, wire: "intentId"}

    # **Required.**
    # The identifier of the bot associated with the intent.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot associated with the intent.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the intent to describe.
    # The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    define_shape_methods
  end

  class DescribeIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the intent when it was created.
    member intent_id : ::String, "intentId"

    # The name specified for the intent.
    member intent_name : ::String, "intentName"

    # The display name specified for the intent.
    member intent_display_name : ::String, "intentDisplayName"

    # The description of the intent.
    member description : ::String, "description"

    # The identifier of the built-in intent that this intent is derived
    # from, if any.
    member parent_intent_signature : ::String, "parentIntentSignature"

    # User utterances that trigger this intent.
    member sample_utterances : ::Array(AWS::LexModelsV2::SampleUtterance), "sampleUtterances"

    # The Lambda function called during each turn of a conversation with the
    # intent.
    member dialog_code_hook : AWS::LexModelsV2::DialogCodeHookSettings, "dialogCodeHook"

    # The Lambda function called when the intent is complete and ready for
    # fulfillment.
    member fulfillment_code_hook : AWS::LexModelsV2::FulfillmentCodeHookSettings, "fulfillmentCodeHook"

    # The list that determines the priority that slots should be elicited
    # from the user.
    member slot_priorities : ::Array(AWS::LexModelsV2::SlotPriority), "slotPriorities"

    # Prompts that Amazon Lex sends to the user to confirm completion of an
    # intent.
    member intent_confirmation_setting : AWS::LexModelsV2::IntentConfirmationSetting, "intentConfirmationSetting"

    # The response that Amazon Lex sends to when the intent is closed.
    member intent_closing_setting : AWS::LexModelsV2::IntentClosingSetting, "intentClosingSetting"

    # A list of contexts that must be active for the intent to be considered
    # for sending to the user.
    member input_contexts : ::Array(AWS::LexModelsV2::InputContext), "inputContexts"

    # A list of contexts that are activated when the intent is fulfilled.
    member output_contexts : ::Array(AWS::LexModelsV2::OutputContext), "outputContexts"

    # Configuration information required to use the
    # `AMAZON.KendraSearchIntent` intent.
    member kendra_configuration : AWS::LexModelsV2::KendraConfiguration, "kendraConfiguration"

    # The identifier of the bot associated with the intent.
    member bot_id : ::String, "botId"

    # The version of the bot associated with the intent.
    member bot_version : ::String, "botVersion"

    # The language and locale specified for the intent.
    member locale_id : ::String, "localeId"

    # A timestamp of the date and time that the intent was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the intent was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Configuration setting for a response sent to the user before Amazon
    # Lex starts eliciting slots.
    member initial_response_setting : AWS::LexModelsV2::InitialResponseSetting, "initialResponseSetting"

    # Details about the configuration of the built-in `Amazon.QnAIntent`.
    member qn_a_intent_configuration : AWS::LexModelsV2::QnAIntentConfiguration, "qnAIntentConfiguration"

    # Qinconnect intent configuration details for the describe intent
    # response.
    member q_in_connect_intent_configuration : AWS::LexModelsV2::QInConnectIntentConfiguration, "qInConnectIntentConfiguration"

    define_shape_methods
  end

  class DescribeResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy is attached to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class DescribeResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy is attached to.
    member resource_arn : ::String, "resourceArn"

    # The JSON structure that contains the resource policy. For more
    # information about the contents of a JSON policy document, see [IAM
    # JSON policy
    # reference](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies.html).
    member policy : ::String, "policy"

    # The current revision of the resource policy. Use the revision ID to
    # make sure that you are updating the most current version of a resource
    # policy when you add a policy statement to a resource, delete a
    # resource, or update a resource.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  class DescribeSlotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the slot.
    member slot_id : ::String, "slotId", ignore_serialize: true, required: true, http: {location: :label, wire: "slotId"}

    # **Required.**
    # The identifier of the bot associated with the slot.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot associated with the slot.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the slot to describe. The
    # string must match one of the supported locales. For more information,
    # see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The identifier of the intent that contains the slot.
    member intent_id : ::String, "intentId", ignore_serialize: true, required: true, http: {location: :label, wire: "intentId"}

    define_shape_methods
  end

  class DescribeSlotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier generated for the slot.
    member slot_id : ::String, "slotId"

    # The name specified for the slot.
    member slot_name : ::String, "slotName"

    # The description specified for the slot.
    member description : ::String, "description"

    # The identifier of the slot type that determines the values entered
    # into the slot.
    member slot_type_id : ::String, "slotTypeId"

    # Prompts that Amazon Lex uses to elicit a value for the slot.
    member value_elicitation_setting : AWS::LexModelsV2::SlotValueElicitationSetting, "valueElicitationSetting"

    # Whether slot values are shown in Amazon CloudWatch logs. If the value
    # is `None`, the actual value of the slot is shown in logs.
    member obfuscation_setting : AWS::LexModelsV2::ObfuscationSetting, "obfuscationSetting"

    # The identifier of the bot associated with the slot.
    member bot_id : ::String, "botId"

    # The version of the bot associated with the slot.
    member bot_version : ::String, "botVersion"

    # The language and locale specified for the slot.
    member locale_id : ::String, "localeId"

    # The identifier of the intent associated with the slot.
    member intent_id : ::String, "intentId"

    # A timestamp of the date and time that the slot was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the slot was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the slot accepts multiple values in a single
    # utterance.
    #
    # If the `multipleValuesSetting` is not set, the default value is
    # `false`.
    member multiple_values_setting : AWS::LexModelsV2::MultipleValuesSetting, "multipleValuesSetting"

    # Specifications for the constituent sub slots and the expression for
    # the composite slot.
    member sub_slot_setting : AWS::LexModelsV2::SubSlotSetting, "subSlotSetting"

    define_shape_methods
  end

  class DescribeSlotTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the slot type.
    member slot_type_id : ::String, "slotTypeId", ignore_serialize: true, required: true, http: {location: :label, wire: "slotTypeId"}

    # **Required.**
    # The identifier of the bot associated with the slot type.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot associated with the slot type.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the slot type to
    # describe. The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    define_shape_methods
  end

  class DescribeSlotTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the slot type.
    member slot_type_id : ::String, "slotTypeId"

    # The name specified for the slot type.
    member slot_type_name : ::String, "slotTypeName"

    # The description specified for the slot type.
    member description : ::String, "description"

    # The values that the slot type can take. Includes any synonyms for the
    # slot type values.
    member slot_type_values : ::Array(AWS::LexModelsV2::SlotTypeValue), "slotTypeValues"

    # The strategy that Amazon Lex uses to choose a value from a list of
    # possible values.
    member value_selection_setting : AWS::LexModelsV2::SlotValueSelectionSetting, "valueSelectionSetting"

    # The built in slot type used as a parent to this slot type.
    member parent_slot_type_signature : ::String, "parentSlotTypeSignature"

    # The identifier of the bot associated with the slot type.
    member bot_id : ::String, "botId"

    # The version of the bot associated with the slot type.
    member bot_version : ::String, "botVersion"

    # The language and locale specified for the slot type.
    member locale_id : ::String, "localeId"

    # A timestamp of the date and time that the slot type was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the slot type was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    member external_source_setting : AWS::LexModelsV2::ExternalSourceSetting, "externalSourceSetting"

    # Specifications for a composite slot type.
    member composite_slot_type_setting : AWS::LexModelsV2::CompositeSlotTypeSetting, "compositeSlotTypeSetting"

    define_shape_methods
  end

  class DescribeTestExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The execution Id of the test set execution.
    member test_execution_id : ::String, "testExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "testExecutionId"}

    define_shape_methods
  end

  class DescribeTestExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The execution Id for the test set execution.
    member test_execution_id : ::String, "testExecutionId"

    # The execution creation date and time for the test set execution.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of the last update for the execution.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The test execution status for the test execution.
    member test_execution_status : (AWS::LexModelsV2::TestExecutionStatus | ::String), "testExecutionStatus", converter: AWS::LexModelsV2::Converters::TestExecutionStatus

    # The test set Id for the test set execution.
    member test_set_id : ::String, "testSetId"

    # The test set name of the test set execution.
    member test_set_name : ::String, "testSetName"

    # The target bot for the test set execution details.
    member target : AWS::LexModelsV2::TestExecutionTarget, "target"

    # Indicates whether we use streaming or non-streaming APIs are used for
    # the test set execution. For streaming, `StartConversation` Amazon Lex
    # Runtime API is used. Whereas for non-streaming, `RecognizeUtterance`
    # and `RecognizeText` Amazon Lex Runtime API is used.
    member api_mode : (AWS::LexModelsV2::TestExecutionApiMode | ::String), "apiMode", converter: AWS::LexModelsV2::Converters::TestExecutionApiMode

    # Indicates whether test set is audio or text.
    member test_execution_modality : (AWS::LexModelsV2::TestExecutionModality | ::String), "testExecutionModality", converter: AWS::LexModelsV2::Converters::TestExecutionModality

    # Reasons for the failure of the test set execution.
    member failure_reasons : ::Array(::String), "failureReasons"

    define_shape_methods
  end

  class DescribeTestSetDiscrepancyReportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the test set discrepancy report.
    member test_set_discrepancy_report_id : ::String, "testSetDiscrepancyReportId", ignore_serialize: true, required: true, http: {location: :label, wire: "testSetDiscrepancyReportId"}

    define_shape_methods
  end

  class DescribeTestSetDiscrepancyReportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the test set discrepancy report to describe.
    member test_set_discrepancy_report_id : ::String, "testSetDiscrepancyReportId"

    # The test set Id for the test set discrepancy report.
    member test_set_id : ::String, "testSetId"

    # The time and date of creation for the test set discrepancy report.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The target bot location for the test set discrepancy report.
    member target : AWS::LexModelsV2::TestSetDiscrepancyReportResourceTarget, "target"

    # The status for the test set discrepancy report.
    member test_set_discrepancy_report_status : (AWS::LexModelsV2::TestSetDiscrepancyReportStatus | ::String), "testSetDiscrepancyReportStatus", converter: AWS::LexModelsV2::Converters::TestSetDiscrepancyReportStatus

    # The date and time of the last update for the test set discrepancy
    # report.
    member last_updated_data_time : ::Time, "lastUpdatedDataTime", converter: AWS::JSON::EpochSecondsConverter

    # The top 200 error results from the test set discrepancy report.
    member test_set_discrepancy_top_errors : AWS::LexModelsV2::TestSetDiscrepancyErrors, "testSetDiscrepancyTopErrors"

    # Pre-signed Amazon S3 URL to download the test set discrepancy report.
    member test_set_discrepancy_raw_output_url : ::String, "testSetDiscrepancyRawOutputUrl"

    # The failure report for the test set discrepancy report generation
    # action.
    member failure_reasons : ::Array(::String), "failureReasons"

    define_shape_methods
  end

  class DescribeTestSetGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the test set generation.
    member test_set_generation_id : ::String, "testSetGenerationId", ignore_serialize: true, required: true, http: {location: :label, wire: "testSetGenerationId"}

    define_shape_methods
  end

  class DescribeTestSetGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the test set generation.
    member test_set_generation_id : ::String, "testSetGenerationId"

    # The status for the test set generation.
    member test_set_generation_status : (AWS::LexModelsV2::TestSetGenerationStatus | ::String), "testSetGenerationStatus", converter: AWS::LexModelsV2::Converters::TestSetGenerationStatus

    # The reasons the test set generation failed.
    member failure_reasons : ::Array(::String), "failureReasons"

    # The unique identifier for the test set created for the generated test
    # set.
    member test_set_id : ::String, "testSetId"

    # The test set name for the generated test set.
    member test_set_name : ::String, "testSetName"

    # The test set description for the test set generation.
    member description : ::String, "description"

    # The Amazon S3 storage location for the test set generation.
    member storage_location : AWS::LexModelsV2::TestSetStorageLocation, "storageLocation"

    # The data source of the test set used for the test set generation.
    member generation_data_source : AWS::LexModelsV2::TestSetGenerationDataSource, "generationDataSource"

    # The roleARN of the test set used for the test set generation.
    member role_arn : ::String, "roleArn"

    # The creation date and time for the test set generation.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of the last update for the test set generation.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeTestSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The test set Id for the test set request.
    member test_set_id : ::String, "testSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "testSetId"}

    define_shape_methods
  end

  class DescribeTestSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The test set Id for the test set response.
    member test_set_id : ::String, "testSetId"

    # The test set name of the test set.
    member test_set_name : ::String, "testSetName"

    # The description of the test set.
    member description : ::String, "description"

    # Indicates whether the test set is audio or text data.
    member modality : (AWS::LexModelsV2::TestSetModality | ::String), "modality", converter: AWS::LexModelsV2::Converters::TestSetModality

    # The status of the test set.
    member status : (AWS::LexModelsV2::TestSetStatus | ::String), "status", converter: AWS::LexModelsV2::Converters::TestSetStatus

    # The roleARN used for any operation in the test set to access resources
    # in the Amazon Web Services account.
    member role_arn : ::String, "roleArn"

    # The total number of agent and user turn in the test set.
    member num_turns : ::Int32, "numTurns"

    # The Amazon S3 storage location for the test set data.
    member storage_location : AWS::LexModelsV2::TestSetStorageLocation, "storageLocation"

    # The creation date and time for the test set data.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time for the last update of the test set data.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains specifications for the descriptive bot building feature.
  class DescriptiveBotBuilderSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether the descriptive bot building feature is activated or
    # not.
    member enabled : ::Bool, "enabled", default: false, required: true

    # An object containing information about the Amazon Bedrock model used
    # to interpret the prompt used in descriptive bot building.
    member bedrock_model_specification : AWS::LexModelsV2::BedrockModelSpecification, "bedrockModelSpecification"

    define_shape_methods
  end

  # Defines the action that the bot executes at runtime when the
  # conversation reaches this step.
  class DialogAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action that the bot should execute.
    member type_ : (AWS::LexModelsV2::DialogActionType | ::String), "type", converter: AWS::LexModelsV2::Converters::DialogActionType, required: true

    # If the dialog action is `ElicitSlot`, defines the slot to elicit from
    # the user.
    member slot_to_elicit : ::String, "slotToElicit"

    # When true the next message for the intent is not used.
    member suppress_next_message : ::Bool, "suppressNextMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::DialogActionType, DialogActionType,
    {ElicitIntent, "ElicitIntent", ""},
    {StartIntent, "StartIntent", ""},
    {ElicitSlot, "ElicitSlot", ""},
    {EvaluateConditional, "EvaluateConditional", ""},
    {InvokeDialogCodeHook, "InvokeDialogCodeHook", ""},
    {ConfirmIntent, "ConfirmIntent", ""},
    {FulfillIntent, "FulfillIntent", ""},
    {CloseIntent, "CloseIntent", ""},
    {EndConversation, "EndConversation", ""},
  )

  # Settings that specify the dialog code hook that is called by Amazon Lex
  # at a step of the conversation.
  class DialogCodeHookInvocationSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether a Lambda function should be invoked for the dialog.
    member enable_code_hook_invocation : ::Bool, "enableCodeHookInvocation", required: true

    # **Required.**
    # Determines whether a dialog code hook is used when the intent is
    # activated.
    member active : ::Bool, "active", required: true

    # **Required.**
    # Contains the responses and actions that Amazon Lex takes after the
    # Lambda function is complete.
    member post_code_hook_specification : AWS::LexModelsV2::PostDialogCodeHookInvocationSpecification, "postCodeHookSpecification", required: true

    # A label that indicates the dialog step from which the dialog code hook
    # is happening.
    member invocation_label : ::String, "invocationLabel"

    define_shape_methods
  end

  # Settings that determine the Lambda function that Amazon Lex uses for
  # processing user responses.
  class DialogCodeHookSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enables the dialog code hook so that it processes user requests.
    member enabled : ::Bool, "enabled", default: false, required: true

    define_shape_methods
  end

  # The current state of the conversation with the user.
  class DialogState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member dialog_action : AWS::LexModelsV2::DialogAction, "dialogAction"

    member intent : AWS::LexModelsV2::IntentOverride, "intent"

    # Map of key/value pairs representing session-specific context
    # information. It contains application information passed between Amazon
    # Lex and a client application.
    member session_attributes : ::Hash(::String, ::String), "sessionAttributes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::Effect, Effect,
    {Allow, "Allow", ""},
    {Deny, "Deny", ""},
  )

  # Settings that specify the dialog code hook that is called by Amazon Lex
  # between eliciting slot values.
  class ElicitationCodeHookInvocationSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether a Lambda function should be invoked for the dialog.
    member enable_code_hook_invocation : ::Bool, "enableCodeHookInvocation", required: true

    # A label that indicates the dialog step from which the dialog code hook
    # is happening.
    member invocation_label : ::String, "invocationLabel"

    define_shape_methods
  end

  # The object representing the passwords that were used to encrypt the data
  # related to the bot recommendation, as well as the KMS key ARN used to
  # encrypt the associated metadata.
  class EncryptionSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The KMS key ARN used to encrypt the metadata associated with the bot
    # recommendation.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The password used to encrypt the recommended bot recommendation file.
    member bot_locale_export_password : ::String, "botLocaleExportPassword"

    # The password used to encrypt the associated transcript file.
    member associated_transcripts_password : ::String, "associatedTranscriptsPassword"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", bot_locale_export_password="
      io << "[REDACTED]"
      io << ", associated_transcripts_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ErrorCode, ErrorCode,
    {DuplicateInput, "DUPLICATE_INPUT", ""},
    {ResourceDoesNotExist, "RESOURCE_DOES_NOT_EXIST", ""},
    {ResourceAlreadyExists, "RESOURCE_ALREADY_EXISTS", ""},
    {InternalServerFailure, "INTERNAL_SERVER_FAILURE", ""},
  )

  # Settings parameters for the error logs, whether it is enabled or
  # disabled.
  class ErrorLogSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Settings parameters for the error logs, when it is enabled.
    member enabled : ::Bool, "enabled", required: true

    define_shape_methods
  end

  # Contains the names of the fields used for an exact response to the user.
  class ExactResponseFields
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field that contains the query made to the OpenSearch
    # Service database.
    member question_field : ::String, "questionField", required: true

    # **Required.**
    # The name of the field that contains the answer to the query made to
    # the OpenSearch Service database.
    member answer_field : ::String, "answerField", required: true

    define_shape_methods
  end

  # Details about an error in an execution of a test set.
  class ExecutionErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The error code for the error.
    member error_code : ::String, "errorCode", required: true

    # **Required.**
    # The message describing the error.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  # Filters the response form the
  # [ListExports](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListExports.html)
  # operation
  class ExportFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to use for filtering.
    member name : (AWS::LexModelsV2::ExportFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::ExportFilterName, required: true

    # **Required.**
    # The values to use to filter the response. The values must be `Bot`,
    # `BotLocale`, or `CustomVocabulary`.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for the filter. Specify EQ when the `ListExports`
    # operation should return only resource types that equal the specified
    # value. Specify CO when the `ListExports` operation should return
    # resource types that contain the specified value.
    member operator : (AWS::LexModelsV2::ExportFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::ExportFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ExportFilterName, ExportFilterName,
    {ExportResourceType, "ExportResourceType", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ExportFilterOperator, ExportFilterOperator,
    {Contains, "CO", ""},
    {Equals, "EQ", ""},
  )

  # Provides information about the bot or bot locale that you want to
  # export. You can specify the `botExportSpecification` or the
  # `botLocaleExportSpecification`, but not both.
  class ExportResourceSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Parameters for exporting a bot.
    member bot_export_specification : AWS::LexModelsV2::BotExportSpecification, "botExportSpecification"

    # Parameters for exporting a bot locale.
    member bot_locale_export_specification : AWS::LexModelsV2::BotLocaleExportSpecification, "botLocaleExportSpecification"

    # The parameters required to export a custom vocabulary.
    member custom_vocabulary_export_specification : AWS::LexModelsV2::CustomVocabularyExportSpecification, "customVocabularyExportSpecification"

    # Specifications for the test set that is exported as a resource.
    member test_set_export_specification : AWS::LexModelsV2::TestSetExportSpecification, "testSetExportSpecification"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ExportSortAttribute, ExportSortAttribute,
    {LastUpdatedDateTime, "LastUpdatedDateTime", ""},
  )

  # Provides information about sorting a list of exports.
  class ExportSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The export field to use for sorting.
    member attribute : (AWS::LexModelsV2::ExportSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::ExportSortAttribute, required: true

    # **Required.**
    # The order to sort the list.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ExportStatus, ExportStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Deleting, "Deleting", ""},
  )

  # Provides summary information about an export in an export list.
  class ExportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier that Amazon Lex assigned to the export.
    member export_id : ::String, "exportId"

    # Information about the bot or bot locale that was exported.
    member resource_specification : AWS::LexModelsV2::ExportResourceSpecification, "resourceSpecification"

    # The file format used in the export files.
    member file_format : (AWS::LexModelsV2::ImportExportFileFormat | ::String), "fileFormat", converter: AWS::LexModelsV2::Converters::ImportExportFileFormat

    # The status of the export. When the status is `Completed` the export is
    # ready to download.
    member export_status : (AWS::LexModelsV2::ExportStatus | ::String), "exportStatus", converter: AWS::LexModelsV2::Converters::ExportStatus

    # The date and time that the export was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the export was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Provides information about the external source of the slot type's
  # definition.
  class ExternalSourceSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Settings required for a slot type based on a grammar that you provide.
    member grammar_slot_type_setting : AWS::LexModelsV2::GrammarSlotTypeSetting, "grammarSlotTypeSetting"

    define_shape_methods
  end

  # The unique failed custom vocabulary item from the custom vocabulary
  # list.
  class FailedCustomVocabularyItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique item identifer for the failed custom vocabulary item from
    # the custom vocabulary list.
    member item_id : ::String, "itemId"

    # The error message for the failed custom vocabulary item from the
    # custom vocabulary list.
    member error_message : ::String, "errorMessage"

    # The unique error code for the failed custom vocabulary item from the
    # custom vocabulary list.
    member error_code : (AWS::LexModelsV2::ErrorCode | ::String), "errorCode", converter: AWS::LexModelsV2::Converters::ErrorCode

    define_shape_methods
  end

  # Determines if a Lambda function should be invoked for a specific intent.
  class FulfillmentCodeHookSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether a Lambda function should be invoked to fulfill a
    # specific intent.
    member enabled : ::Bool, "enabled", default: false, required: true

    # Provides settings for messages sent to the user for after the Lambda
    # fulfillment function completes. Post-fulfillment messages can be sent
    # for both streaming and non-streaming conversations.
    member post_fulfillment_status_specification : AWS::LexModelsV2::PostFulfillmentStatusSpecification, "postFulfillmentStatusSpecification"

    # Provides settings for update messages sent to the user for
    # long-running Lambda fulfillment functions. Fulfillment updates can be
    # used only with streaming conversations.
    member fulfillment_updates_specification : AWS::LexModelsV2::FulfillmentUpdatesSpecification, "fulfillmentUpdatesSpecification"

    # Determines whether the fulfillment code hook is used. When `active` is
    # false, the code hook doesn't run.
    member active : ::Bool, "active"

    define_shape_methods
  end

  # Provides settings for a message that is sent to the user when a
  # fulfillment Lambda function starts running.
  class FulfillmentStartResponseSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The delay between when the Lambda fulfillment function starts running
    # and the start message is played. If the Lambda function returns before
    # the delay is over, the start message isn't played.
    member delay_in_seconds : ::Int32, "delayInSeconds", required: true

    # **Required.**
    # 1 - 5 message groups that contain start messages. Amazon Lex chooses
    # one of the messages to play to the user.
    member message_groups : ::Array(AWS::LexModelsV2::MessageGroup), "messageGroups", required: true

    # Determines whether the user can interrupt the start message while it
    # is playing.
    member allow_interrupt : ::Bool, "allowInterrupt"

    define_shape_methods
  end

  # Provides settings for a message that is sent periodically to the user
  # while a fulfillment Lambda function is running.
  class FulfillmentUpdateResponseSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The frequency that a message is sent to the user. When the period
    # ends, Amazon Lex chooses a message from the message groups and plays
    # it to the user. If the fulfillment Lambda returns before the first
    # period ends, an update message is not played to the user.
    member frequency_in_seconds : ::Int32, "frequencyInSeconds", required: true

    # **Required.**
    # 1 - 5 message groups that contain update messages. Amazon Lex chooses
    # one of the messages to play to the user.
    member message_groups : ::Array(AWS::LexModelsV2::MessageGroup), "messageGroups", required: true

    # Determines whether the user can interrupt an update message while it
    # is playing.
    member allow_interrupt : ::Bool, "allowInterrupt"

    define_shape_methods
  end

  # Provides information for updating the user on the progress of fulfilling
  # an intent.
  class FulfillmentUpdatesSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines whether fulfillment updates are sent to the user. When this
    # field is true, updates are sent.
    #
    # If the `active` field is set to true, the `startResponse`,
    # `updateResponse`, and `timeoutInSeconds` fields are required.
    member active : ::Bool, "active", required: true

    # Provides configuration information for the message sent to users when
    # the fulfillment Lambda functions starts running.
    member start_response : AWS::LexModelsV2::FulfillmentStartResponseSpecification, "startResponse"

    # Provides configuration information for messages sent periodically to
    # the user while the fulfillment Lambda function is running.
    member update_response : AWS::LexModelsV2::FulfillmentUpdateResponseSpecification, "updateResponse"

    # The length of time that the fulfillment Lambda function should run
    # before it times out.
    member timeout_in_seconds : ::Int32, "timeoutInSeconds"

    define_shape_methods
  end

  class GenerateBotElementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The intent unique Id for the bot request to generate utterances.
    member intent_id : ::String, "intentId", required: true

    # **Required.**
    # The bot unique Id for the bot request to generate utterances.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The bot version for the bot request to generate utterances.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The unique locale Id for the bot request to generate utterances.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    define_shape_methods
  end

  class GenerateBotElementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique bot Id for the bot which received the response.
    member bot_id : ::String, "botId"

    # The unique bot version for the bot which received the response.
    member bot_version : ::String, "botVersion"

    # The unique locale Id for the bot which received the response.
    member locale_id : ::String, "localeId"

    # The unique intent Id for the bot which received the response.
    member intent_id : ::String, "intentId"

    # The sample utterances for the bot which received the response.
    member sample_utterances : ::Array(AWS::LexModelsV2::SampleUtterance), "sampleUtterances"

    define_shape_methods
  end

  # Specifies the attribute and method by which to sort the generation
  # request information.
  class GenerationSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute by which to sort the generation request information. You
    # can sort by the following attributes.
    #
    # - `creationStartTime` – The time at which the generation request was
    #   created.
    # - `lastUpdatedTime` – The time at which the generation request was
    #   last updated.
    member attribute : (AWS::LexModelsV2::GenerationSortByAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::GenerationSortByAttribute, required: true

    # **Required.**
    # The order by which to sort the generation request information.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::GenerationSortByAttribute, GenerationSortByAttribute,
    {CreationStartTime, "creationStartTime", ""},
    {LastUpdatedTime, "lastUpdatedTime", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::GenerationStatus, GenerationStatus,
    {Failed, "Failed", ""},
    {Complete, "Complete", ""},
    {InProgress, "InProgress", ""},
  )

  # Contains information about a generation request made for the bot locale.
  class GenerationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the generation request.
    member generation_id : ::String, "generationId"

    # The status of the generation request.
    member generation_status : (AWS::LexModelsV2::GenerationStatus | ::String), "generationStatus", converter: AWS::LexModelsV2::Converters::GenerationStatus

    # The date and time at which the generation request was made.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time at which the generation request was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains specifications about the generative AI capabilities from Amazon
  # Bedrock that you can turn on for your bot.
  class GenerativeAISettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member runtime_settings : AWS::LexModelsV2::RuntimeSettings, "runtimeSettings"

    member buildtime_settings : AWS::LexModelsV2::BuildtimeSettings, "buildtimeSettings"

    define_shape_methods
  end

  class GetTestExecutionArtifactsUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the completed test execution.
    member test_execution_id : ::String, "testExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "testExecutionId"}

    define_shape_methods
  end

  class GetTestExecutionArtifactsUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the completed test execution.
    member test_execution_id : ::String, "testExecutionId"

    # The pre-signed Amazon S3 URL to download completed test execution.
    member download_artifacts_url : ::String, "downloadArtifactsUrl"

    define_shape_methods
  end

  # Settings requried for a slot type based on a grammar that you provide.
  class GrammarSlotTypeSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The source of the grammar used to create the slot type.
    member source : AWS::LexModelsV2::GrammarSlotTypeSource, "source"

    define_shape_methods
  end

  # Describes the Amazon S3 bucket name and location for the grammar that is
  # the source for the slot type.
  class GrammarSlotTypeSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket that contains the grammar source.
    member s3_bucket_name : ::String, "s3BucketName", required: true

    # **Required.**
    # The path to the grammar in the Amazon S3 bucket.
    member s3_object_key : ::String, "s3ObjectKey", required: true

    # The KMS key required to decrypt the contents of the grammar, if any.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # A card that is shown to the user by a messaging platform. You define the
  # contents of the card, the card is displayed by the platform.
  #
  # When you use a response card, the response from the user is constrained
  # to the text associated with a button on the card.
  class ImageResponseCard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The title to display on the response card. The format of the title is
    # determined by the platform displaying the response card.
    member title : ::String, "title", required: true

    # The subtitle to display on the response card. The format of the
    # subtitle is determined by the platform displaying the response card.
    member subtitle : ::String, "subtitle"

    # The URL of an image to display on the response card. The image URL
    # must be publicly available so that the platform displaying the
    # response card has access to the image.
    member image_url : ::String, "imageUrl"

    # A list of buttons that should be displayed on the response card. The
    # arrangement of the buttons is determined by the platform that displays
    # the button.
    member buttons : ::Array(AWS::LexModelsV2::Button), "buttons"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ImportExportFileFormat, ImportExportFileFormat,
    {LexJson, "LexJson", ""},
    {Tsv, "TSV", ""},
    {Csv, "CSV", ""},
  )

  # Filters the response from the
  # [ListImports](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_ListImports.html)
  # operation.
  class ImportFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to use for filtering.
    member name : (AWS::LexModelsV2::ImportFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::ImportFilterName, required: true

    # **Required.**
    # The values to use to filter the response. The values must be `Bot`,
    # `BotLocale`, or `CustomVocabulary`.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for the filter. Specify EQ when the `ListImports`
    # operation should return only resource types that equal the specified
    # value. Specify CO when the `ListImports` operation should return
    # resource types that contain the specified value.
    member operator : (AWS::LexModelsV2::ImportFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::ImportFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ImportFilterName, ImportFilterName,
    {ImportResourceType, "ImportResourceType", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ImportFilterOperator, ImportFilterOperator,
    {Contains, "CO", ""},
    {Equals, "EQ", ""},
  )

  # Provides information about the bot or bot locale that you want to
  # import. You can specify the `botImportSpecification` or the
  # `botLocaleImportSpecification`, but not both.
  class ImportResourceSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Parameters for importing a bot.
    member bot_import_specification : AWS::LexModelsV2::BotImportSpecification, "botImportSpecification"

    # Parameters for importing a bot locale.
    member bot_locale_import_specification : AWS::LexModelsV2::BotLocaleImportSpecification, "botLocaleImportSpecification"

    member custom_vocabulary_import_specification : AWS::LexModelsV2::CustomVocabularyImportSpecification, "customVocabularyImportSpecification"

    # Specifications for the test set that is imported.
    member test_set_import_resource_specification : AWS::LexModelsV2::TestSetImportResourceSpecification, "testSetImportResourceSpecification"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ImportResourceType, ImportResourceType,
    {Bot, "Bot", ""},
    {BotLocale, "BotLocale", ""},
    {CustomVocabulary, "CustomVocabulary", ""},
    {TestSet, "TestSet", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ImportSortAttribute, ImportSortAttribute,
    {LastUpdatedDateTime, "LastUpdatedDateTime", ""},
  )

  # Provides information for sorting a list of imports.
  class ImportSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The export field to use for sorting.
    member attribute : (AWS::LexModelsV2::ImportSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::ImportSortAttribute, required: true

    # **Required.**
    # The order to sort the list.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ImportStatus, ImportStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Deleting, "Deleting", ""},
  )

  # Provides summary information about an import in an import list.
  class ImportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier that Amazon Lex assigned to the import.
    member import_id : ::String, "importId"

    # The unique identifier that Amazon Lex assigned to the imported
    # resource.
    member imported_resource_id : ::String, "importedResourceId"

    # The name that you gave the imported resource.
    member imported_resource_name : ::String, "importedResourceName"

    # The status of the resource. When the status is `Completed` the
    # resource is ready to build.
    member import_status : (AWS::LexModelsV2::ImportStatus | ::String), "importStatus", converter: AWS::LexModelsV2::Converters::ImportStatus

    # The strategy used to merge existing bot or bot locale definitions with
    # the imported definition.
    member merge_strategy : (AWS::LexModelsV2::MergeStrategy | ::String), "mergeStrategy", converter: AWS::LexModelsV2::Converters::MergeStrategy

    # The date and time that the import was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the import was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of resource that was imported.
    member imported_resource_type : (AWS::LexModelsV2::ImportResourceType | ::String), "importedResourceType", converter: AWS::LexModelsV2::Converters::ImportResourceType

    define_shape_methods
  end

  # Configuration setting for a response sent to the user before Amazon Lex
  # starts eliciting slots.
  class InitialResponseSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member initial_response : AWS::LexModelsV2::ResponseSpecification, "initialResponse"

    # The next step in the conversation.
    member next_step : AWS::LexModelsV2::DialogState, "nextStep"

    member conditional : AWS::LexModelsV2::ConditionalSpecification, "conditional"

    member code_hook : AWS::LexModelsV2::DialogCodeHookInvocationSetting, "codeHook"

    define_shape_methods
  end

  # A context that must be active for an intent to be selected by Amazon
  # Lex.
  class InputContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the context.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # Specifications for the current state of the dialog between the user and
  # the bot in the test set.
  class InputSessionStateSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Session attributes for the session state.
    member session_attributes : ::Hash(::String, ::String), "sessionAttributes"

    # Active contexts for the session state.
    member active_contexts : ::Array(AWS::LexModelsV2::ActiveContext), "activeContexts"

    # Runtime hints for the session state.
    member runtime_hints : AWS::LexModelsV2::RuntimeHints, "runtimeHints"

    define_shape_methods
  end

  # Information for an intent that is classified by the test workbench.
  class IntentClassificationTestResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the intent.
    member intent_name : ::String, "intentName", required: true

    # **Required.**
    # Indicates whether the conversation involves multiple turns or not.
    member multi_turn_conversation : ::Bool, "multiTurnConversation", default: false, required: true

    # **Required.**
    # The result of the intent classification test.
    member result_counts : AWS::LexModelsV2::IntentClassificationTestResultItemCounts, "resultCounts", required: true

    define_shape_methods
  end

  # The number of items in the intent classification test.
  class IntentClassificationTestResultItemCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of results in the intent classification test.
    member total_result_count : ::Int32, "totalResultCount", required: true

    # **Required.**
    # The number of matched and mismatched results for intent recognition
    # for the intent.
    member intent_match_result_counts : ::Hash((AWS::LexModelsV2::TestResultMatchStatus | ::String), ::Int32), "intentMatchResultCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::LexModelsV2::TestResultMatchStatus, AWS::JSON::IdentityConverter(::Int32)), required: true

    # The number of matched, mismatched, and execution error results for
    # speech transcription for the intent.
    member speech_transcription_result_counts : ::Hash((AWS::LexModelsV2::TestResultMatchStatus | ::String), ::Int32), "speechTranscriptionResultCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::LexModelsV2::TestResultMatchStatus, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # Information for the results of the intent classification test.
  class IntentClassificationTestResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the results for the intent classification test.
    member items : ::Array(AWS::LexModelsV2::IntentClassificationTestResultItem), "items", required: true

    define_shape_methods
  end

  # Provides a statement the Amazon Lex conveys to the user when the intent
  # is successfully fulfilled.
  class IntentClosingSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The response that Amazon Lex sends to the user when the intent is
    # complete.
    member closing_response : AWS::LexModelsV2::ResponseSpecification, "closingResponse"

    # Specifies whether an intent's closing response is used. When this
    # field is false, the closing response isn't sent to the user. If the
    # `active` field isn't specified, the default is true.
    member active : ::Bool, "active"

    # Specifies the next step that the bot executes after playing the
    # intent's closing response.
    member next_step : AWS::LexModelsV2::DialogState, "nextStep"

    # A list of conditional branches associated with the intent's closing
    # response. These branches are executed when the `nextStep` attribute is
    # set to `EvalutateConditional`.
    member conditional : AWS::LexModelsV2::ConditionalSpecification, "conditional"

    define_shape_methods
  end

  # Provides a prompt for making sure that the user is ready for the intent
  # to be fulfilled.
  class IntentConfirmationSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Prompts the user to confirm the intent. This question should have a
    # yes or no answer.
    #
    # Amazon Lex uses this prompt to ensure that the user acknowledges that
    # the intent is ready for fulfillment. For example, with the
    # `OrderPizza` intent, you might want to confirm that the order is
    # correct before placing it. For other intents, such as intents that
    # simply respond to user questions, you might not need to ask the user
    # for confirmation before providing the information.
    #
    # Required unless the bot locale's `assistedNluMode` is `DialogManager`,
    # in which case Amazon Lex generates the confirmation prompt.
    member prompt_specification : AWS::LexModelsV2::PromptSpecification, "promptSpecification"

    # When the user answers "no" to the question defined in
    # `promptSpecification`, Amazon Lex responds with this response to
    # acknowledge that the intent was canceled.
    member declination_response : AWS::LexModelsV2::ResponseSpecification, "declinationResponse"

    # Specifies whether the intent's confirmation is sent to the user. When
    # this field is false, confirmation and declination responses aren't
    # sent. If the `active` field isn't specified, the default is true.
    member active : ::Bool, "active"

    member confirmation_response : AWS::LexModelsV2::ResponseSpecification, "confirmationResponse"

    # Specifies the next step that the bot executes when the customer
    # confirms the intent.
    member confirmation_next_step : AWS::LexModelsV2::DialogState, "confirmationNextStep"

    # A list of conditional branches to evaluate after the intent is closed.
    member confirmation_conditional : AWS::LexModelsV2::ConditionalSpecification, "confirmationConditional"

    # Specifies the next step that the bot executes when the customer
    # declines the intent.
    member declination_next_step : AWS::LexModelsV2::DialogState, "declinationNextStep"

    # A list of conditional branches to evaluate after the intent is
    # declined.
    member declination_conditional : AWS::LexModelsV2::ConditionalSpecification, "declinationConditional"

    member failure_response : AWS::LexModelsV2::ResponseSpecification, "failureResponse"

    # The next step to take in the conversation if the confirmation step
    # fails.
    member failure_next_step : AWS::LexModelsV2::DialogState, "failureNextStep"

    member failure_conditional : AWS::LexModelsV2::ConditionalSpecification, "failureConditional"

    # The `DialogCodeHookInvocationSetting` object associated with intent's
    # confirmation step. The dialog code hook is triggered based on these
    # invocation settings when the confirmation next step or declination
    # next step or failure next step is `InvokeDialogCodeHook`.
    member code_hook : AWS::LexModelsV2::DialogCodeHookInvocationSetting, "codeHook"

    # The `DialogCodeHookInvocationSetting` used when the code hook is
    # invoked during confirmation prompt retries.
    member elicitation_code_hook : AWS::LexModelsV2::ElicitationCodeHookInvocationSetting, "elicitationCodeHook"

    define_shape_methods
  end

  # Configures the Intent Disambiguation feature that helps resolve
  # ambiguous user inputs when multiple intents could match. When enabled,
  # the system presents clarifying questions to users, helping them specify
  # their exact intent for improved conversation accuracy.
  class IntentDisambiguationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines whether the Intent Disambiguation feature is enabled. When
    # set to `true`, Amazon Lex will present disambiguation options to users
    # when multiple intents could match their input, with the default being
    # `false`.
    member enabled : ::Bool, "enabled", default: false, required: true

    # Specifies the maximum number of intent options (2-5) to present to
    # users when disambiguation is needed. This setting determines how many
    # intent options will be shown to users when the system detects
    # ambiguous input. The default value is 3.
    member max_disambiguation_intents : ::Int32, "maxDisambiguationIntents"

    # Provides a custom message that will be displayed before presenting the
    # disambiguation options to users. This message helps set the context
    # for users and can be customized to match your bot's tone and brand. If
    # not specified, a default message will be used.
    member custom_disambiguation_message : ::String, "customDisambiguationMessage"

    define_shape_methods
  end

  # Filters the response from the `ListIntents` operation.
  class IntentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to use for the filter.
    member name : (AWS::LexModelsV2::IntentFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::IntentFilterName, required: true

    # **Required.**
    # The value to use for the filter.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for the filter. Specify `EQ` when the
    # `ListIntents` operation should return only aliases that equal the
    # specified value. Specify `CO` when the `ListIntents` operation should
    # return aliases that contain the specified value.
    member operator : (AWS::LexModelsV2::IntentFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::IntentFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::IntentFilterName, IntentFilterName,
    {IntentName, "IntentName", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::IntentFilterOperator, IntentFilterOperator,
    {Contains, "CO", ""},
    {Equals, "EQ", ""},
  )

  # Information about intent-level slot resolution in a test result.
  class IntentLevelSlotResolutionTestResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the intent that was recognized.
    member intent_name : ::String, "intentName", required: true

    # **Required.**
    # Indicates whether the conversation involves multiple turns or not.
    member multi_turn_conversation : ::Bool, "multiTurnConversation", default: false, required: true

    # **Required.**
    # The results for the slot resolution in the test execution result.
    member slot_resolution_results : ::Array(AWS::LexModelsV2::SlotResolutionTestResultItem), "slotResolutionResults", required: true

    define_shape_methods
  end

  # Indicates the success or failure of slots at the intent level.
  class IntentLevelSlotResolutionTestResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the items for the slot level resolution for the intents.
    member items : ::Array(AWS::LexModelsV2::IntentLevelSlotResolutionTestResultItem), "items", required: true

    define_shape_methods
  end

  # Override settings to configure the intent state.
  class IntentOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the intent. Only required when you're switching intents.
    member name : ::String, "name"

    # A map of all of the slot value overrides for the intent. The name of
    # the slot maps to the value of the slot. Slots that are not included in
    # the map aren't overridden.
    member slots : ::Hash(::String, AWS::LexModelsV2::SlotValueOverride), "slots"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::IntentSortAttribute, IntentSortAttribute,
    {IntentName, "IntentName", ""},
    {LastUpdatedDateTime, "LastUpdatedDateTime", ""},
  )

  # Specifies attributes for sorting a list of intents.
  class IntentSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to use to sort the list of intents.
    member attribute : (AWS::LexModelsV2::IntentSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::IntentSortAttribute, required: true

    # **Required.**
    # The order to sort the list. You can choose ascending or descending.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::IntentState, IntentState,
    {Failed, "Failed", ""},
    {Fulfilled, "Fulfilled", ""},
    {InProgress, "InProgress", ""},
    {ReadyForFulfillment, "ReadyForFulfillment", ""},
    {Waiting, "Waiting", ""},
    {FulfillmentInProgress, "FulfillmentInProgress", ""},
  )

  # The object that contains the statistical summary of recommended intents
  # associated with the bot recommendation.
  class IntentStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of recommended intents associated with the bot
    # recommendation.
    member discovered_intent_count : ::Int32, "discoveredIntentCount"

    define_shape_methods
  end

  # Summary information about an intent returned by the `ListIntents`
  # operation.
  class IntentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the intent. Use this ID to get
    # detailed information about the intent with the `DescribeIntent`
    # operation.
    member intent_id : ::String, "intentId"

    # The name of the intent.
    member intent_name : ::String, "intentName"

    # The display name of the intent.
    member intent_display_name : ::String, "intentDisplayName"

    # The description of the intent.
    member description : ::String, "description"

    # If this intent is derived from a built-in intent, the name of the
    # parent intent.
    member parent_intent_signature : ::String, "parentIntentSignature"

    # The input contexts that must be active for this intent to be
    # considered for recognition.
    member input_contexts : ::Array(AWS::LexModelsV2::InputContext), "inputContexts"

    # The output contexts that are activated when this intent is fulfilled.
    member output_contexts : ::Array(AWS::LexModelsV2::OutputContext), "outputContexts"

    # The timestamp of the date and time that the intent was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The service encountered an unexpected condition. Try your request again.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # An object containing the name of an intent that was invoked.
  class InvokedIntentSample
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of an intent that was invoked.
    member intent_name : ::String, "intentName"

    define_shape_methods
  end

  # Specifies the location of an identified issue within the bot
  # configuration.
  class IssueLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The locale identifier where the issue was found.
    member bot_locale : ::String, "botLocale"

    # The intent identifier where the issue was found, if applicable.
    member intent_id : ::String, "intentId"

    # The slot identifier where the issue was found, if applicable.
    member slot_id : ::String, "slotId"

    define_shape_methods
  end

  # Provides configuration information for the `AMAZON.KendraSearchIntent`
  # intent. When you use this intent, Amazon Lex searches the specified
  # Amazon Kendra index and returns documents from the index that match the
  # user's utterance.
  class KendraConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Kendra index that you
    # want the `AMAZON.KendraSearchIntent` intent to search. The index must
    # be in the same account and Region as the Amazon Lex bot.
    member kendra_index : ::String, "kendraIndex", required: true

    # Determines whether the `AMAZON.KendraSearchIntent` intent uses a
    # custom query string to query the Amazon Kendra index.
    member query_filter_string_enabled : ::Bool, "queryFilterStringEnabled", default: false

    # A query filter that Amazon Lex sends to Amazon Kendra to filter the
    # response from a query. The filter is in the format defined by Amazon
    # Kendra. For more information, see [Filtering
    # queries](https://docs.aws.amazon.com/kendra/latest/dg/filtering.html).
    member query_filter_string : ::String, "queryFilterString"

    define_shape_methods
  end

  # Specifies a Lambda function that verifies requests to a bot or fulfills
  # the user's request to a bot.
  class LambdaCodeHook
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Lambda function.
    member lambda_arn : ::String, "lambdaARN", required: true

    # **Required.**
    # The version of the request-response that you want Amazon Lex to use to
    # invoke your Lambda function.
    member code_hook_interface_version : ::String, "codeHookInterfaceVersion", required: true

    define_shape_methods
  end

  # The object that contains transcript filter details that are associated
  # with a bot recommendation.
  class LexTranscriptFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The object that contains a date range filter that will be applied to
    # the transcript. Specify this object if you want Amazon Lex to only
    # read the files that are within the date range.
    member date_range_filter : AWS::LexModelsV2::DateRangeFilter, "dateRangeFilter"

    define_shape_methods
  end

  class ListAggregatedUtterancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot associated with this request.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # The identifier of the bot alias associated with this request. If you
    # specify the bot alias, you can't specify the bot version.
    member bot_alias_id : ::String, "botAliasId"

    # The identifier of the bot version associated with this request. If you
    # specify the bot version, you can't specify the bot alias.
    member bot_version : ::String, "botVersion"

    # **Required.**
    # The identifier of the language and locale where the utterances were
    # collected. For more information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", required: true

    # **Required.**
    # The time window for aggregating the utterance information. You can
    # specify a time between one hour and two weeks.
    member aggregation_duration : AWS::LexModelsV2::UtteranceAggregationDuration, "aggregationDuration", required: true

    # Specifies sorting parameters for the list of utterances. You can sort
    # by the hit count, the missed count, or the number of distinct sessions
    # the utterance appeared in.
    member sort_by : AWS::LexModelsV2::AggregatedUtterancesSortBy, "sortBy"

    # Provides the specification of a filter used to limit the utterances in
    # the response to only those that match the filter specification. You
    # can only specify one filter and one string to filter on.
    member filters : ::Array(AWS::LexModelsV2::AggregatedUtterancesFilter), "filters"

    # The maximum number of utterances to return in each page of results. If
    # there are fewer results than the maximum page size, only the actual
    # number of results are returned. If you don't specify the `maxResults`
    # parameter, 1,000 results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListAggregatedUtterances` operation contains
    # more results that specified in the `maxResults` parameter, a token is
    # returned in the response. Use that token in the `nextToken` parameter
    # to return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAggregatedUtterancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that contains the utterances.
    member bot_id : ::String, "botId"

    # The identifier of the bot alias that contains the utterances. If you
    # specified the bot version, the bot alias ID isn't returned.
    member bot_alias_id : ::String, "botAliasId"

    # The identifier of the bot version that contains the utterances. If you
    # specified the bot alias, the bot version isn't returned.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale that the utterances are in.
    member locale_id : ::String, "localeId"

    # The time period used to aggregate the utterance data.
    member aggregation_duration : AWS::LexModelsV2::UtteranceAggregationDuration, "aggregationDuration"

    # The date and time that the aggregation window begins. Only data
    # collected after this time is returned in the results.
    member aggregation_window_start_time : ::Time, "aggregationWindowStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the aggregation window ends. Only data
    # collected between the start time and the end time are returned in the
    # results.
    member aggregation_window_end_time : ::Time, "aggregationWindowEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The last date and time that the aggregated data was collected. The
    # time period depends on the length of the aggregation window.
    #
    # - **Hours** - for 1 hour time window, every half hour; otherwise every
    #   hour.
    # - **Days** - every 6 hours
    # - **Weeks** - for a one week time window, every 12 hours; otherwise,
    #   every day
    member aggregation_last_refreshed_date_time : ::Time, "aggregationLastRefreshedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Summaries of the aggregated utterance data. Each response contains
    # information about the number of times that the utterance was seen
    # during the time period, whether it was detected or missed, and when it
    # was seen during the time period.
    member aggregated_utterances_summaries : ::Array(AWS::LexModelsV2::AggregatedUtterancesSummary), "aggregatedUtterancesSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListAggregatedUtterances` operation. If the
    # `nextToken` field is present, you send the contents as the `nextToken`
    # parameter of a `ListAggregatedUtterances` operation request to get the
    # next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotAliasReplicasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The request for the unique bot ID of the replicated bot created from
    # the source bot alias.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The request for the secondary region of the replicated bot created
    # from the source bot alias.
    member replica_region : ::String, "replicaRegion", ignore_serialize: true, required: true, http: {location: :label, wire: "replicaRegion"}

    # The request for maximum results to list the replicated bots created
    # from the source bot alias.
    member max_results : ::Int32, "maxResults"

    # The request for the next token for the replicated bot created from the
    # source bot alias.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotAliasReplicasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique bot ID of the replicated bot created from the source bot
    # alias.
    member bot_id : ::String, "botId"

    # The source region of the replicated bot created from the source bot
    # alias.
    member source_region : ::String, "sourceRegion"

    # The secondary region of the replicated bot created from the source bot
    # alias.
    member replica_region : ::String, "replicaRegion"

    # The summary information of the replicated bot created from the source
    # bot alias.
    member bot_alias_replica_summaries : ::Array(AWS::LexModelsV2::BotAliasReplicaSummary), "botAliasReplicaSummaries"

    # The next token for the replicated bots created from the source bot
    # alias.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot to list aliases for.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # The maximum number of aliases to return in each page of results. If
    # there are fewer results than the max page size, only the actual number
    # of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListBotAliases` operation contains more
    # results than specified in the `maxResults` parameter, a token is
    # returned in the response. Use that token in the `nextToken` parameter
    # to return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information for the bot aliases that meet the filter criteria
    # specified in the request. The length of the list is specified in the
    # `maxResults` parameter of the request. If there are more aliases
    # available, the `nextToken` field contains a token to get the next page
    # of results.
    member bot_alias_summaries : ::Array(AWS::LexModelsV2::BotAliasSummary), "botAliasSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListBotAliases` operation. If the `nextToken` field
    # is present, you send the contents as the `nextToken` parameter of a
    # `ListBotAliases` operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    # The identifier of the bot associated with the aliases.
    member bot_id : ::String, "botId"

    define_shape_methods
  end

  class ListBotAnalyzerHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # The locale identifier to filter the history. If not specified, returns
    # history for all locales.
    member locale_id : ::String, "localeId"

    # The bot version to filter the history. If not specified, defaults to
    # `DRAFT`.
    member bot_version : ::String, "botVersion"

    # If the response from a previous request was truncated, the `nextToken`
    # value is used to retrieve the next page of history entries.
    member next_token : ::String, "nextToken"

    # The maximum number of history entries to return in the response. The
    # default is 10.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListBotAnalyzerHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot.
    member bot_id : ::String, "botId"

    # The locale identifier used to filter the history.
    member locale_id : ::String, "localeId"

    # The bot version used to filter the history.
    member bot_version : ::String, "botVersion"

    # A list of historical analysis executions, ordered by creation date
    # with the most recent first.
    member bot_analyzer_history_list : ::Array(AWS::LexModelsV2::BotAnalyzerHistorySummary), "botAnalyzerHistoryList"

    # If the response is truncated, this token can be used in a subsequent
    # request to retrieve the next page of history entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotLocalesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot to list locales for.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot to list locales for.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # Specifies sorting parameters for the list of locales. You can sort by
    # locale name in ascending or descending order.
    member sort_by : AWS::LexModelsV2::BotLocaleSortBy, "sortBy"

    # Provides the specification for a filter used to limit the response to
    # only those locales that match the filter specification. You can only
    # specify one filter and one value to filter on.
    member filters : ::Array(AWS::LexModelsV2::BotLocaleFilter), "filters"

    # The maximum number of aliases to return in each page of results. If
    # there are fewer results than the max page size, only the actual number
    # of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListBotLocales` operation contains more
    # results than specified in the `maxResults` parameter, a token is
    # returned in the response. Use that token as the `nextToken` parameter
    # to return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotLocalesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot to list locales for.
    member bot_id : ::String, "botId"

    # The version of the bot.
    member bot_version : ::String, "botVersion"

    # A token that indicates whether there are more results to return in a
    # response to the `ListBotLocales` operation. If the `nextToken` field
    # is present, you send the contents as the `nextToken` parameter of a
    # `ListBotLocales` operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    # Summary information for the locales that meet the filter criteria
    # specified in the request. The length of the list is specified in the
    # `maxResults` parameter of the request. If there are more locales
    # available, the `nextToken` field contains a token to get the next page
    # of results.
    member bot_locale_summaries : ::Array(AWS::LexModelsV2::BotLocaleSummary), "botLocaleSummaries"

    define_shape_methods
  end

  class ListBotRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot that contains the bot recommendation
    # list.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot that contains the bot recommendation list.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the bot recommendation
    # list.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # The maximum number of bot recommendations to return in each page of
    # results. If there are fewer results than the max page size, only the
    # actual number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the ListBotRecommendation operation contains more
    # results than specified in the maxResults parameter, a token is
    # returned in the response. Use that token in the nextToken parameter to
    # return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot that contains the bot recommendation
    # list.
    member bot_id : ::String, "botId"

    # The version of the bot that contains the bot recommendation list.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale of the bot recommendation
    # list.
    member locale_id : ::String, "localeId"

    # Summary information for the bot recommendations that meet the filter
    # specified in this request. The length of the list is specified in the
    # maxResults parameter of the request. If there are more bot
    # recommendations available, the nextToken field contains a token to get
    # the next page of results.
    member bot_recommendation_summaries : ::Array(AWS::LexModelsV2::BotRecommendationSummary), "botRecommendationSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the ListBotRecommendations operation. If the nextToken
    # field is present, you send the contents as the nextToken parameter of
    # a ListBotRecommendations operation request to get the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotReplicasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The request for the unique bot IDs in the list of replicated bots.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    define_shape_methods
  end

  class ListBotReplicasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # the unique bot IDs in the list of replicated bots.
    member bot_id : ::String, "botId"

    # The source region of the source bots in the list of replicated bots.
    member source_region : ::String, "sourceRegion"

    # The summary details for the replicated bots.
    member bot_replica_summaries : ::Array(AWS::LexModelsV2::BotReplicaSummary), "botReplicaSummaries"

    define_shape_methods
  end

  class ListBotResourceGenerationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot whose generation requests you want to
    # view.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot whose generation requests you want to view.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The locale of the bot whose generation requests you want to view.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # An object containing information about the attribute and the method by
    # which to sort the results
    member sort_by : AWS::LexModelsV2::GenerationSortBy, "sortBy"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    # If the total number of results is greater than the number specified in
    # the `maxResults`, the response returns a token in the `nextToken`
    # field. Use this token when making a request to return the next batch
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotResourceGenerationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot for which the generation requests
    # were made.
    member bot_id : ::String, "botId"

    # The version of the bot for which the generation requests were made.
    member bot_version : ::String, "botVersion"

    # The locale of the bot for which the generation requests were made.
    member locale_id : ::String, "localeId"

    # A list of objects, each containing information about a generation
    # request for the bot locale.
    member generation_summaries : ::Array(AWS::LexModelsV2::GenerationSummary), "generationSummaries"

    # If the total number of results is greater than the number specified in
    # the `maxResults`, the response returns a token in the `nextToken`
    # field. Use this token when making a request to return the next batch
    # of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotVersionReplicasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The request for the unique ID in the list of replicated bots.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The request for the region used in the list of replicated bots.
    member replica_region : ::String, "replicaRegion", ignore_serialize: true, required: true, http: {location: :label, wire: "replicaRegion"}

    # The maximum results given in the list of replicated bots.
    member max_results : ::Int32, "maxResults"

    # The next token given in the list of replicated bots.
    member next_token : ::String, "nextToken"

    # The requested sort category for the list of replicated bots.
    member sort_by : AWS::LexModelsV2::BotVersionReplicaSortBy, "sortBy"

    define_shape_methods
  end

  class ListBotVersionReplicasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique ID of the bots in the list of replicated bots.
    member bot_id : ::String, "botId"

    # The source region used for the bots in the list of replicated bots.
    member source_region : ::String, "sourceRegion"

    # The region used for the replicated bots in the list of replicated
    # bots.
    member replica_region : ::String, "replicaRegion"

    # The information summary used for the replicated bots in the list of
    # replicated bots.
    member bot_version_replica_summaries : ::Array(AWS::LexModelsV2::BotVersionReplicaSummary), "botVersionReplicaSummaries"

    # The next token used for the replicated bots in the list of replicated
    # bots.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot to list versions for.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # Specifies sorting parameters for the list of versions. You can specify
    # that the list be sorted by version name in either ascending or
    # descending order.
    member sort_by : AWS::LexModelsV2::BotVersionSortBy, "sortBy"

    # The maximum number of versions to return in each page of results. If
    # there are fewer results than the max page size, only the actual number
    # of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response to the `ListBotVersion` operation contains more
    # results than specified in the `maxResults` parameter, a token is
    # returned in the response. Use that token in the `nextToken` parameter
    # to return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot to list versions for.
    member bot_id : ::String, "botId"

    # Summary information for the bot versions that meet the filter criteria
    # specified in the request. The length of the list is specified in the
    # `maxResults` parameter of the request. If there are more versions
    # available, the `nextToken` field contains a token to get the next page
    # of results.
    member bot_version_summaries : ::Array(AWS::LexModelsV2::BotVersionSummary), "botVersionSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListBotVersions` operation. If the `nextToken` field
    # is present, you send the contents as the `nextToken` parameter of a
    # `ListBotAliases` operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies sorting parameters for the list of bots. You can specify
    # that the list be sorted by bot name in ascending or descending order.
    member sort_by : AWS::LexModelsV2::BotSortBy, "sortBy"

    # Provides the specification of a filter used to limit the bots in the
    # response to only those that match the filter specification. You can
    # only specify one filter and one string to filter on.
    member filters : ::Array(AWS::LexModelsV2::BotFilter), "filters"

    # The maximum number of bots to return in each page of results. If there
    # are fewer results than the maximum page size, only the actual number
    # of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListBots` operation contains more results
    # than specified in the `maxResults` parameter, a token is returned in
    # the response.
    #
    # Use the returned token in the `nextToken` parameter of a `ListBots`
    # request to return the next page of results. For a complete set of
    # results, call the `ListBots` operation until the `nextToken` returned
    # in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information for the bots that meet the filter criteria
    # specified in the request. The length of the list is specified in the
    # `maxResults` parameter of the request. If there are more bots
    # available, the `nextToken` field contains a token to the next page of
    # results.
    member bot_summaries : ::Array(AWS::LexModelsV2::BotSummary), "botSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListBots` operation. If the `nextToken` field is
    # present, you send the contents as the `nextToken` parameter of a
    # `ListBots` operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBuiltInIntentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the language and locale of the intents to list. The
    # string must match one of the supported locales. For more information,
    # see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # Specifies sorting parameters for the list of built-in intents. You can
    # specify that the list be sorted by the built-in intent signature in
    # either ascending or descending order.
    member sort_by : AWS::LexModelsV2::BuiltInIntentSortBy, "sortBy"

    # The maximum number of built-in intents to return in each page of
    # results. If there are fewer results than the max page size, only the
    # actual number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListBuiltInIntents` operation contains more
    # results than specified in the `maxResults` parameter, a token is
    # returned in the response. Use that token in the `nextToken` parameter
    # to return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBuiltInIntentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information for the built-in intents that meet the filter
    # criteria specified in the request. The length of the list is specified
    # in the `maxResults` parameter of the request. If there are more
    # intents available, the `nextToken` field contains a token to get the
    # next page of results.
    member built_in_intent_summaries : ::Array(AWS::LexModelsV2::BuiltInIntentSummary), "builtInIntentSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListBuiltInIntents` operation. If the `nextToken`
    # field is present, you send the contents as the `nextToken` parameter
    # of a `ListBotAliases` operation request to get the next page of
    # results.
    member next_token : ::String, "nextToken"

    # The language and locale of the intents in the list.
    member locale_id : ::String, "localeId"

    define_shape_methods
  end

  class ListBuiltInSlotTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the language and locale of the slot types to list.
    # The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # Determines the sort order for the response from the
    # `ListBuiltInSlotTypes` operation. You can choose to sort by the slot
    # type signature in either ascending or descending order.
    member sort_by : AWS::LexModelsV2::BuiltInSlotTypeSortBy, "sortBy"

    # The maximum number of built-in slot types to return in each page of
    # results. If there are fewer results than the max page size, only the
    # actual number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListBuiltInSlotTypes` operation contains
    # more results than specified in the `maxResults` parameter, a token is
    # returned in the response. Use that token in the `nextToken` parameter
    # to return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListBuiltInSlotTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information for the built-in slot types that meet the filter
    # criteria specified in the request. The length of the list is specified
    # in the `maxResults` parameter of the request. If there are more slot
    # types available, the `nextToken` field contains a token to get the
    # next page of results.
    member built_in_slot_type_summaries : ::Array(AWS::LexModelsV2::BuiltInSlotTypeSummary), "builtInSlotTypeSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListBuiltInSlotTypes` operation. If the `nextToken`
    # field is present, you send the contents as the `nextToken` parameter
    # of a `LIstBuiltInSlotTypes` operation request to get the next page of
    # results.
    member next_token : ::String, "nextToken"

    # The language and locale of the slot types in the list.
    member locale_id : ::String, "localeId"

    define_shape_methods
  end

  class ListCustomVocabularyItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the version of the bot associated with this custom
    # vocabulary.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The bot version of the bot to the list custom vocabulary request.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale where this custom vocabulary
    # is used. The string must match one of the supported locales. For more
    # information, see Supported languages
    # (https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # The maximum number of items returned by the list operation.
    member max_results : ::Int32, "maxResults"

    # The nextToken identifier to the list custom vocabulary request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCustomVocabularyItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot associated with this custom vocabulary.
    member bot_id : ::String, "botId"

    # The identifier of the version of the bot associated with this custom
    # vocabulary.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale where this custom vocabulary
    # is used. The string must match one of the supported locales. For more
    # information, see [Supported
    # Languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId"

    # The custom vocabulary items from the list custom vocabulary response.
    member custom_vocabulary_items : ::Array(AWS::LexModelsV2::CustomVocabularyItem), "customVocabularyItems"

    # The nextToken identifier to the list custom vocabulary response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier that Amazon Lex assigned to the bot.
    member bot_id : ::String, "botId"

    # The version of the bot to list exports for.
    member bot_version : ::String, "botVersion"

    # Determines the field that the list of exports is sorted by. You can
    # sort by the `LastUpdatedDateTime` field in ascending or descending
    # order.
    member sort_by : AWS::LexModelsV2::ExportSortBy, "sortBy"

    # Provides the specification of a filter used to limit the exports in
    # the response to only those that match the filter specification. You
    # can only specify one filter and one string to filter on.
    member filters : ::Array(AWS::LexModelsV2::ExportFilter), "filters"

    # The maximum number of exports to return in each page of results. If
    # there are fewer results than the max page size, only the actual number
    # of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListExports` operation contains more results
    # that specified in the `maxResults` parameter, a token is returned in
    # the response.
    #
    # Use the returned token in the `nextToken` parameter of a `ListExports`
    # request to return the next page of results. For a complete set of
    # results, call the `ListExports` operation until the `nextToken`
    # returned in the response is null.
    member next_token : ::String, "nextToken"

    # Specifies the resources that should be exported. If you don't specify
    # a resource type in the `filters` parameter, both bot locales and
    # custom vocabularies are exported.
    member locale_id : ::String, "localeId"

    define_shape_methods
  end

  class ListExportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the bot by Amazon Lex.
    member bot_id : ::String, "botId"

    # The version of the bot that was exported.
    member bot_version : ::String, "botVersion"

    # Summary information for the exports that meet the filter criteria
    # specified in the request. The length of the list is specified in the
    # `maxResults` parameter. If there are more exports available, the
    # `nextToken` field contains a token to get the next page of results.
    member export_summaries : ::Array(AWS::LexModelsV2::ExportSummary), "exportSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListExports` operation. If the `nextToken` field is
    # present, you send the contents as the `nextToken` parameter of a
    # `ListExports` operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    # The locale specified in the request.
    member locale_id : ::String, "localeId"

    define_shape_methods
  end

  class ListImportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier that Amazon Lex assigned to the bot.
    member bot_id : ::String, "botId"

    # The version of the bot to list imports for.
    member bot_version : ::String, "botVersion"

    # Determines the field that the list of imports is sorted by. You can
    # sort by the `LastUpdatedDateTime` field in ascending or descending
    # order.
    member sort_by : AWS::LexModelsV2::ImportSortBy, "sortBy"

    # Provides the specification of a filter used to limit the bots in the
    # response to only those that match the filter specification. You can
    # only specify one filter and one string to filter on.
    member filters : ::Array(AWS::LexModelsV2::ImportFilter), "filters"

    # The maximum number of imports to return in each page of results. If
    # there are fewer results than the max page size, only the actual number
    # of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListImports` operation contains more results
    # than specified in the `maxResults` parameter, a token is returned in
    # the response.
    #
    # Use the returned token in the `nextToken` parameter of a `ListImports`
    # request to return the next page of results. For a complete set of
    # results, call the `ListImports` operation until the `nextToken`
    # returned in the response is null.
    member next_token : ::String, "nextToken"

    # Specifies the locale that should be present in the list. If you don't
    # specify a resource type in the `filters` parameter, the list contains
    # both bot locales and custom vocabularies.
    member locale_id : ::String, "localeId"

    define_shape_methods
  end

  class ListImportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned by Amazon Lex to the bot.
    member bot_id : ::String, "botId"

    # The version of the bot that was imported. It will always be `DRAFT`.
    member bot_version : ::String, "botVersion"

    # Summary information for the imports that meet the filter criteria
    # specified in the request. The length of the list is specified in the
    # `maxResults` parameter. If there are more imports available, the
    # `nextToken` field contains a token to get the next page of results.
    member import_summaries : ::Array(AWS::LexModelsV2::ImportSummary), "importSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListImports` operation. If the `nextToken` field is
    # present, you send the contents as the `nextToken` parameter of a
    # `ListImports` operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    # The locale specified in the request.
    member locale_id : ::String, "localeId"

    define_shape_methods
  end

  class ListIntentMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the bot for which you want to retrieve intent
    # metrics.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The timestamp that marks the beginning of the range of time for which
    # you want to see intent metrics.
    member start_date_time : ::Time, "startDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that marks the end of the range of time for which
    # you want to see intent metrics.
    member end_date_time : ::Time, "endDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A list of objects, each of which contains a metric you want to list,
    # the statistic for the metric you want to return, and the order by
    # which to organize the results.
    member metrics : ::Array(AWS::LexModelsV2::AnalyticsIntentMetric), "metrics", required: true

    # A list of objects, each of which contains specifications for
    # organizing the results by time.
    member bin_by : ::Array(AWS::LexModelsV2::AnalyticsBinBySpecification), "binBy"

    # A list of objects, each of which specifies how to group the results.
    # You can group by the following criteria:
    #
    # - `IntentName` – The name of the intent.
    # - `IntentEndState` – The final state of the intent. The possible end
    #   states are detailed in [Key
    #   definitions](https://docs.aws.amazon.com/analytics-key-definitions-intents)
    #   in the user guide.
    member group_by : ::Array(AWS::LexModelsV2::AnalyticsIntentGroupBySpecification), "groupBy"

    # A list of objects, each of which describes a condition by which you
    # want to filter the results.
    member filters : ::Array(AWS::LexModelsV2::AnalyticsIntentFilter), "filters"

    # The maximum number of results to return in each page of results. If
    # there are fewer results than the maximum page size, only the actual
    # number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the ListIntentMetrics operation contains more
    # results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListIntentMetrics request to return the next page of results. For a
    # complete set of results, call the ListIntentMetrics operation until
    # the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIntentMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the bot for which you retrieved intent metrics.
    member bot_id : ::String, "botId"

    # The results for the intent metrics.
    member results : ::Array(AWS::LexModelsV2::AnalyticsIntentResult), "results"

    # If the response from the ListIntentMetrics operation contains more
    # results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListIntentMetrics request to return the next page of results. For a
    # complete set of results, call the ListIntentMetrics operation until
    # the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIntentPathsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the bot for which you want to retrieve intent path
    # metrics.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The date and time that marks the beginning of the range of time for
    # which you want to see intent path metrics.
    member start_date_time : ::Time, "startDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that marks the end of the range of time for which
    # you want to see intent path metrics.
    member end_date_time : ::Time, "endDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The intent path for which you want to retrieve metrics. Use a forward
    # slash to separate intents in the path. For example:
    #
    # - /BookCar
    # - /BookCar/BookHotel
    # - /BookHotel/BookCar
    member intent_path : ::String, "intentPath", required: true

    # A list of objects, each describes a condition by which you want to
    # filter the results.
    member filters : ::Array(AWS::LexModelsV2::AnalyticsPathFilter), "filters"

    define_shape_methods
  end

  class ListIntentPathsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects, each of which contains information about a node in
    # the intent path for which you requested metrics.
    member node_summaries : ::Array(AWS::LexModelsV2::AnalyticsIntentNodeSummary), "nodeSummaries"

    define_shape_methods
  end

  class ListIntentStageMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the bot for which you want to retrieve intent stage
    # metrics.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The date and time that marks the beginning of the range of time for
    # which you want to see intent stage metrics.
    member start_date_time : ::Time, "startDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that marks the end of the range of time for which
    # you want to see intent stage metrics.
    member end_date_time : ::Time, "endDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A list of objects, each of which contains a metric you want to list,
    # the statistic for the metric you want to return, and the method by
    # which to organize the results.
    member metrics : ::Array(AWS::LexModelsV2::AnalyticsIntentStageMetric), "metrics", required: true

    # A list of objects, each of which contains specifications for
    # organizing the results by time.
    member bin_by : ::Array(AWS::LexModelsV2::AnalyticsBinBySpecification), "binBy"

    # A list of objects, each of which specifies how to group the results.
    # You can group by the following criteria:
    #
    # - `IntentStageName` – The name of the intent stage.
    # - `SwitchedToIntent` – The intent to which the conversation was
    #   switched (if any).
    member group_by : ::Array(AWS::LexModelsV2::AnalyticsIntentStageGroupBySpecification), "groupBy"

    # A list of objects, each of which describes a condition by which you
    # want to filter the results.
    member filters : ::Array(AWS::LexModelsV2::AnalyticsIntentStageFilter), "filters"

    # The maximum number of results to return in each page of results. If
    # there are fewer results than the maximum page size, only the actual
    # number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the ListIntentStageMetrics operation contains
    # more results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListIntentStageMetrics request to return the next page of results. For
    # a complete set of results, call the ListIntentStageMetrics operation
    # until the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIntentStageMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the bot for which you retrieved intent stage
    # metrics.
    member bot_id : ::String, "botId"

    # The results for the intent stage metrics.
    member results : ::Array(AWS::LexModelsV2::AnalyticsIntentStageResult), "results"

    # If the response from the ListIntentStageMetrics operation contains
    # more results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListIntentStageMetrics request to return the next page of results. For
    # a complete set of results, call the ListIntentStageMetrics operation
    # until the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIntentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot that contains the intent.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot that contains the intent.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the intents to list. The
    # string must match one of the supported locales. For more information,
    # see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # Determines the sort order for the response from the `ListIntents`
    # operation. You can choose to sort by the intent name or last updated
    # date in either ascending or descending order.
    member sort_by : AWS::LexModelsV2::IntentSortBy, "sortBy"

    # Provides the specification of a filter used to limit the intents in
    # the response to only those that match the filter specification. You
    # can only specify one filter and only one string to filter on.
    member filters : ::Array(AWS::LexModelsV2::IntentFilter), "filters"

    # The maximum number of intents to return in each page of results. If
    # there are fewer results than the max page size, only the actual number
    # of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListIntents` operation contains more results
    # than specified in the `maxResults` parameter, a token is returned in
    # the response.
    #
    # Use the returned token in the `nextToken` parameter of a `ListIntents`
    # request to return the next page of results. For a complete set of
    # results, call the `ListIntents` operation until the `nextToken`
    # returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIntentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that contains the intent.
    member bot_id : ::String, "botId"

    # The version of the bot that contains the intent.
    member bot_version : ::String, "botVersion"

    # The language and locale of the intents in the list.
    member locale_id : ::String, "localeId"

    # Summary information for the intents that meet the filter criteria
    # specified in the request. The length of the list is specified in the
    # `maxResults` parameter of the request. If there are more intents
    # available, the `nextToken` field contains a token to get the next page
    # of results.
    member intent_summaries : ::Array(AWS::LexModelsV2::IntentSummary), "intentSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListIntents` operation. If the `nextToken` field is
    # present, you send the contents as the `nextToken` parameter of a
    # `ListIntents` operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendedIntentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot associated with the recommended
    # intents.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot that contains the recommended intents.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the recommended intents.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The identifier of the bot recommendation that contains the recommended
    # intents.
    member bot_recommendation_id : ::String, "botRecommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "botRecommendationId"}

    # If the response from the ListRecommendedIntents operation contains
    # more results than specified in the maxResults parameter, a token is
    # returned in the response. Use that token in the nextToken parameter to
    # return the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of bot recommendations to return in each page of
    # results. If there are fewer results than the max page size, only the
    # actual number of results are returned.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListRecommendedIntentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot associated with the recommended
    # intent.
    member bot_id : ::String, "botId"

    # The version of the bot that contains the intent.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale of the intents to list. The
    # string must match one of the supported locales. For more information,
    # see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId"

    # The identifier of the bot recommendation that contains the recommended
    # intent.
    member bot_recommendation_id : ::String, "botRecommendationId"

    # Summary information for the intents that meet the filter criteria
    # specified in the request. The length of the list is specified in the
    # maxResults parameter of the request. If there are more intents
    # available, the nextToken field contains a token to get the next page
    # of results.
    member summary_list : ::Array(AWS::LexModelsV2::RecommendedIntentSummary), "summaryList"

    # A token that indicates whether there are more results to return in a
    # response to the ListRecommendedIntents operation. If the nextToken
    # field is present, you send the contents as the nextToken parameter of
    # a ListRecommendedIntents operation request to get the next page of
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSessionAnalyticsDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the bot for which you want to retrieve session
    # analytics.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The date and time that marks the beginning of the range of time for
    # which you want to see session analytics.
    member start_date_time : ::Time, "startDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that marks the end of the range of time for which
    # you want to see session analytics.
    member end_date_time : ::Time, "endDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An object specifying the measure and method by which to sort the
    # session analytics data.
    member sort_by : AWS::LexModelsV2::SessionDataSortBy, "sortBy"

    # A list of objects, each of which describes a condition by which you
    # want to filter the results.
    member filters : ::Array(AWS::LexModelsV2::AnalyticsSessionFilter), "filters"

    # The maximum number of results to return in each page of results. If
    # there are fewer results than the maximum page size, only the actual
    # number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the ListSessionAnalyticsData operation contains
    # more results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListSessionAnalyticsData request to return the next page of results.
    # For a complete set of results, call the ListSessionAnalyticsData
    # operation until the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSessionAnalyticsDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot that the sessions belong to.
    member bot_id : ::String, "botId"

    # If the response from the ListSessionAnalyticsData operation contains
    # more results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListSessionAnalyticsData request to return the next page of results.
    # For a complete set of results, call the ListSessionAnalyticsData
    # operation until the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    # A list of objects, each of which contains information about a session
    # with the bot.
    member sessions : ::Array(AWS::LexModelsV2::SessionSpecification), "sessions"

    define_shape_methods
  end

  class ListSessionMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the bot for which you want to retrieve session
    # metrics.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The date and time that marks the beginning of the range of time for
    # which you want to see session metrics.
    member start_date_time : ::Time, "startDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that marks the end of the range of time for which
    # you want to see session metrics.
    member end_date_time : ::Time, "endDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A list of objects, each of which contains a metric you want to list,
    # the statistic for the metric you want to return, and the method by
    # which to organize the results.
    member metrics : ::Array(AWS::LexModelsV2::AnalyticsSessionMetric), "metrics", required: true

    # A list of objects, each of which contains specifications for
    # organizing the results by time.
    member bin_by : ::Array(AWS::LexModelsV2::AnalyticsBinBySpecification), "binBy"

    # A list of objects, each of which specifies how to group the results.
    # You can group by the following criteria:
    #
    # - `ConversationEndState` – The final state of the conversation. The
    #   possible end states are detailed in [Key
    #   definitions](https://docs.aws.amazon.com/analytics-key-definitions-conversations)
    #   in the user guide.
    # - `LocaleId` – The unique identifier of the bot locale.
    member group_by : ::Array(AWS::LexModelsV2::AnalyticsSessionGroupBySpecification), "groupBy"

    # A list of objects, each of which describes a condition by which you
    # want to filter the results.
    member filters : ::Array(AWS::LexModelsV2::AnalyticsSessionFilter), "filters"

    # The maximum number of results to return in each page of results. If
    # there are fewer results than the maximum page size, only the actual
    # number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the ListSessionMetrics operation contains more
    # results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListSessionMetrics request to return the next page of results. For a
    # complete set of results, call the ListSessionMetrics operation until
    # the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSessionMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the bot for which you retrieved session metrics.
    member bot_id : ::String, "botId"

    # The results for the session metrics.
    member results : ::Array(AWS::LexModelsV2::AnalyticsSessionResult), "results"

    # If the response from the ListSessionMetrics operation contains more
    # results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListSessionMetrics request to return the next page of results. For a
    # complete set of results, call the ListSessionMetrics operation until
    # the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSlotTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot that contains the slot types.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot that contains the slot type.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the slot types to list.
    # The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # Determines the sort order for the response from the `ListSlotTypes`
    # operation. You can choose to sort by the slot type name or last
    # updated date in either ascending or descending order.
    member sort_by : AWS::LexModelsV2::SlotTypeSortBy, "sortBy"

    # Provides the specification of a filter used to limit the slot types in
    # the response to only those that match the filter specification. You
    # can only specify one filter and only one string to filter on.
    member filters : ::Array(AWS::LexModelsV2::SlotTypeFilter), "filters"

    # The maximum number of slot types to return in each page of results. If
    # there are fewer results than the max page size, only the actual number
    # of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListSlotTypes` operation contains more
    # results than specified in the `maxResults` parameter, a token is
    # returned in the response. Use that token in the `nextToken` parameter
    # to return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSlotTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that contains the slot types.
    member bot_id : ::String, "botId"

    # The version of the bot that contains the slot types.
    member bot_version : ::String, "botVersion"

    # The language and local of the slot types in the list.
    member locale_id : ::String, "localeId"

    # Summary information for the slot types that meet the filter criteria
    # specified in the request. The length of the list is specified in the
    # `maxResults` parameter of the request. If there are more slot types
    # available, the `nextToken` field contains a token to get the next page
    # of results.
    member slot_type_summaries : ::Array(AWS::LexModelsV2::SlotTypeSummary), "slotTypeSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListSlotTypes` operation. If the `nextToken` field is
    # present, you send the contents as the `nextToken` parameter of a
    # `ListSlotTypes` operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSlotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the bot that contains the slot.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot that contains the slot.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the slots to list. The
    # string must match one of the supported locales. For more information,
    # see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The unique identifier of the intent that contains the slot.
    member intent_id : ::String, "intentId", ignore_serialize: true, required: true, http: {location: :label, wire: "intentId"}

    # Determines the sort order for the response from the `ListSlots`
    # operation. You can choose to sort by the slot name or last updated
    # date in either ascending or descending order.
    member sort_by : AWS::LexModelsV2::SlotSortBy, "sortBy"

    # Provides the specification of a filter used to limit the slots in the
    # response to only those that match the filter specification. You can
    # only specify one filter and only one string to filter on.
    member filters : ::Array(AWS::LexModelsV2::SlotFilter), "filters"

    # The maximum number of slots to return in each page of results. If
    # there are fewer results than the max page size, only the actual number
    # of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListSlots` operation contains more results
    # than specified in the `maxResults` parameter, a token is returned in
    # the response. Use that token in the `nextToken` parameter to return
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSlotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that contains the slots.
    member bot_id : ::String, "botId"

    # The version of the bot that contains the slots.
    member bot_version : ::String, "botVersion"

    # The language and locale of the slots in the list.
    member locale_id : ::String, "localeId"

    # The identifier of the intent that contains the slots.
    member intent_id : ::String, "intentId"

    # Summary information for the slots that meet the filter criteria
    # specified in the request. The length of the list is specified in the
    # `maxResults` parameter of the request. If there are more slots
    # available, the `nextToken` field contains a token to get the next page
    # of results.
    member slot_summaries : ::Array(AWS::LexModelsV2::SlotSummary), "slotSummaries"

    # A token that indicates whether there are more results to return in a
    # response to the `ListSlots` operation. If the `nextToken` field is
    # present, you send the contents as the `nextToken` parameter of a
    # `ListSlots` operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to get a list of tags
    # for.
    member resource_arn : ::String, "resourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceARN"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with a resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListTestExecutionResultItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the test execution to list the result items.
    member test_execution_id : ::String, "testExecutionId", ignore_serialize: true, required: true, http: {location: :label, wire: "testExecutionId"}

    # **Required.**
    # The filter for the list of results from the test set execution.
    member result_filter_by : AWS::LexModelsV2::TestExecutionResultFilterBy, "resultFilterBy", required: true

    # The maximum number of test execution result items to return in each
    # page. If there are fewer results than the max page size, only the
    # actual number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the `ListTestExecutionResultItems` operation
    # contains more results than specified in the `maxResults` parameter, a
    # token is returned in the response. Use that token in the `nextToken`
    # parameter to return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestExecutionResultItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of results from the test execution.
    member test_execution_results : AWS::LexModelsV2::TestExecutionResultItems, "testExecutionResults"

    # A token that indicates whether there are more results to return in a
    # response to the `ListTestExecutionResultItems` operation. If the
    # `nextToken` field is present, you send the contents as the `nextToken`
    # parameter of a `ListTestExecutionResultItems` operation request to get
    # the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The sort order of the test set executions.
    member sort_by : AWS::LexModelsV2::TestExecutionSortBy, "sortBy"

    # The maximum number of test executions to return in each page. If there
    # are fewer results than the max page size, only the actual number of
    # results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the ListTestExecutions operation contains more
    # results than specified in the maxResults parameter, a token is
    # returned in the response. Use that token in the nextToken parameter to
    # return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of test executions.
    member test_executions : ::Array(AWS::LexModelsV2::TestExecutionSummary), "testExecutions"

    # A token that indicates whether there are more results to return in a
    # response to the ListTestExecutions operation. If the nextToken field
    # is present, you send the contents as the nextToken parameter of a
    # ListTestExecutions operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestSetRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the test set to list its test set records.
    member test_set_id : ::String, "testSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "testSetId"}

    # The maximum number of test set records to return in each page. If
    # there are fewer records than the max page size, only the actual number
    # of records are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the ListTestSetRecords operation contains more
    # results than specified in the maxResults parameter, a token is
    # returned in the response. Use that token in the nextToken parameter to
    # return the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestSetRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of records from the test set.
    member test_set_records : ::Array(AWS::LexModelsV2::TestSetTurnRecord), "testSetRecords"

    # A token that indicates whether there are more records to return in a
    # response to the ListTestSetRecords operation. If the nextToken field
    # is present, you send the contents as the nextToken parameter of a
    # ListTestSetRecords operation request to get the next page of records.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The sort order for the list of test sets.
    member sort_by : AWS::LexModelsV2::TestSetSortBy, "sortBy"

    # The maximum number of test sets to return in each page. If there are
    # fewer results than the max page size, only the actual number of
    # results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the ListTestSets operation contains more results
    # than specified in the maxResults parameter, a token is returned in the
    # response. Use that token in the nextToken parameter to return the next
    # page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTestSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The selected test sets in a list of test sets.
    member test_sets : ::Array(AWS::LexModelsV2::TestSetSummary), "testSets"

    # A token that indicates whether there are more results to return in a
    # response to the ListTestSets operation. If the nextToken field is
    # present, you send the contents as the nextToken parameter of a
    # ListTestSets operation request to get the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUtteranceAnalyticsDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the bot for which you want to retrieve utterance
    # analytics.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The date and time that marks the beginning of the range of time for
    # which you want to see utterance analytics.
    member start_date_time : ::Time, "startDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that marks the end of the range of time for which
    # you want to see utterance analytics.
    member end_date_time : ::Time, "endDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An object specifying the measure and method by which to sort the
    # utterance analytics data.
    member sort_by : AWS::LexModelsV2::UtteranceDataSortBy, "sortBy"

    # A list of objects, each of which describes a condition by which you
    # want to filter the results.
    member filters : ::Array(AWS::LexModelsV2::AnalyticsUtteranceFilter), "filters"

    # The maximum number of results to return in each page of results. If
    # there are fewer results than the maximum page size, only the actual
    # number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the ListUtteranceAnalyticsData operation contains
    # more results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListUtteranceAnalyticsData request to return the next page of results.
    # For a complete set of results, call the ListUtteranceAnalyticsData
    # operation until the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUtteranceAnalyticsDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot that the utterances belong to.
    member bot_id : ::String, "botId"

    # If the response from the ListUtteranceAnalyticsData operation contains
    # more results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListUtteranceAnalyticsData request to return the next page of results.
    # For a complete set of results, call the ListUtteranceAnalyticsData
    # operation until the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    # A list of objects, each of which contains information about an
    # utterance in a user session with your bot.
    member utterances : ::Array(AWS::LexModelsV2::UtteranceSpecification), "utterances"

    define_shape_methods
  end

  class ListUtteranceMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the bot for which you want to retrieve utterance
    # metrics.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The date and time that marks the beginning of the range of time for
    # which you want to see utterance metrics.
    member start_date_time : ::Time, "startDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time that marks the end of the range of time for which
    # you want to see utterance metrics.
    member end_date_time : ::Time, "endDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A list of objects, each of which contains a metric you want to list,
    # the statistic for the metric you want to return, and the method by
    # which to organize the results.
    member metrics : ::Array(AWS::LexModelsV2::AnalyticsUtteranceMetric), "metrics", required: true

    # A list of objects, each of which contains specifications for
    # organizing the results by time.
    member bin_by : ::Array(AWS::LexModelsV2::AnalyticsBinBySpecification), "binBy"

    # A list of objects, each of which specifies how to group the results.
    # You can group by the following criteria:
    #
    # - `UtteranceText` – The transcription of the utterance.
    # - `UtteranceState` – The state of the utterance. The possible states
    #   are detailed in [Key
    #   definitions](https://docs.aws.amazon.com/analytics-key-definitions-utterances)
    #   in the user guide.
    member group_by : ::Array(AWS::LexModelsV2::AnalyticsUtteranceGroupBySpecification), "groupBy"

    # A list containing attributes related to the utterance that you want
    # the response to return. The following attributes are possible:
    #
    # - `LastUsedIntent` – The last used intent at the time of the
    #   utterance.
    member attributes : ::Array(AWS::LexModelsV2::AnalyticsUtteranceAttribute), "attributes"

    # A list of objects, each of which describes a condition by which you
    # want to filter the results.
    member filters : ::Array(AWS::LexModelsV2::AnalyticsUtteranceFilter), "filters"

    # The maximum number of results to return in each page of results. If
    # there are fewer results than the maximum page size, only the actual
    # number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the ListUtteranceMetrics operation contains more
    # results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListUtteranceMetrics request to return the next page of results. For a
    # complete set of results, call the ListUtteranceMetrics operation until
    # the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUtteranceMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier for the bot for which you retrieved utterance metrics.
    member bot_id : ::String, "botId"

    # The results for the utterance metrics.
    member results : ::Array(AWS::LexModelsV2::AnalyticsUtteranceResult), "results"

    # If the response from the ListUtteranceMetrics operation contains more
    # results than specified in the maxResults parameter, a token is
    # returned in the response.
    #
    # Use the returned token in the nextToken parameter of a
    # ListUtteranceMetrics request to return the next page of results. For a
    # complete set of results, call the ListUtteranceMetrics operation until
    # the nextToken returned in the response is null.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::MergeStrategy, MergeStrategy,
    {Overwrite, "Overwrite", ""},
    {FailOnConflict, "FailOnConflict", ""},
    {Append, "Append", ""},
  )

  # The object that provides message text and its type.
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A message in plain text format.
    member plain_text_message : AWS::LexModelsV2::PlainTextMessage, "plainTextMessage"

    # A message in a custom format defined by the client application.
    member custom_payload : AWS::LexModelsV2::CustomPayload, "customPayload"

    # A message in Speech Synthesis Markup Language (SSML).
    member ssml_message : AWS::LexModelsV2::SSMLMessage, "ssmlMessage"

    # A message that defines a response card that the client application can
    # show to the user.
    member image_response_card : AWS::LexModelsV2::ImageResponseCard, "imageResponseCard"

    define_shape_methods
  end

  # Provides one or more messages that Amazon Lex should send to the user.
  class MessageGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The primary message that Amazon Lex should send to the user.
    member message : AWS::LexModelsV2::Message, "message", required: true

    # Message variations to send to the user. When variations are defined,
    # Amazon Lex chooses the primary message or one of the variations to
    # send to the user.
    member variations : ::Array(AWS::LexModelsV2::Message), "variations"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::MessageSelectionStrategy, MessageSelectionStrategy,
    {Random, "Random", ""},
    {Ordered, "Ordered", ""},
  )

  # Indicates whether a slot can return multiple values.
  class MultipleValuesSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether a slot can return multiple values. When `true`, the
    # slot may return more than one value in a response. When `false`, the
    # slot returns only a single value.
    #
    # Multi-value slots are only available in the en-US locale. If you set
    # this value to `true` in any other locale, Amazon Lex throws a
    # `ValidationException`.
    #
    # If the `allowMutlipleValues` is not set, the default value is `false`.
    member allow_multiple_values : ::Bool, "allowMultipleValues", default: false

    define_shape_methods
  end

  # The new custom vocabulary item from the custom vocabulary list.
  class NewCustomVocabularyItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique phrase for the new custom vocabulary item from the custom
    # vocabulary list.
    member phrase : ::String, "phrase", required: true

    # The weight assigned to the new custom vocabulary item from the custom
    # vocabulary list.
    member weight : ::Int32, "weight"

    # The display as value assigned to the new custom vocabulary item from
    # the custom vocabulary list.
    member display_as : ::String, "displayAs"

    define_shape_methods
  end

  # Configures the Assisted Natural Language Understanding (NLU) feature for
  # your bot. This specification determines whether enhanced intent
  # recognition and utterance understanding capabilities are active.
  class NluImprovementSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines whether the Assisted NLU feature is enabled for the bot.
    # When set to `true`, Amazon Lex uses advanced models to improve intent
    # recognition and slot resolution, with the default being `false`.
    member enabled : ::Bool, "enabled", default: false, required: true

    # Specifies the mode for Assisted NLU operation. Use `Primary` to make
    # Assisted NLU the primary intent recognition method, `Fallback` to use
    # it only when standard NLU confidence is low, or `DialogManager` to use
    # a large language model to manage the conversation, including intent
    # recognition, slot elicitation, and confirmation.
    member assisted_nlu_mode : (AWS::LexModelsV2::AssistedNluMode | ::String), "assistedNluMode", converter: AWS::LexModelsV2::Converters::AssistedNluMode

    # An object containing specifications for the Intent Disambiguation
    # feature within the Assisted NLU settings. These settings determine how
    # the bot handles ambiguous user inputs that could match multiple
    # intents.
    member intent_disambiguation_settings : AWS::LexModelsV2::IntentDisambiguationSettings, "intentDisambiguationSettings"

    define_shape_methods
  end

  # Determines whether Amazon Lex obscures slot values in conversation logs.
  class ObfuscationSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Value that determines whether Amazon Lex obscures slot values in
    # conversation logs. The default is to obscure the values.
    member obfuscation_setting_type : (AWS::LexModelsV2::ObfuscationSettingType | ::String), "obfuscationSettingType", converter: AWS::LexModelsV2::Converters::ObfuscationSettingType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::ObfuscationSettingType, ObfuscationSettingType,
    {None, "None", ""},
    {DefaultObfuscation, "DefaultObfuscation", ""},
  )

  # Contains details about the configuration of the Amazon OpenSearch
  # Service database used for the `AMAZON.QnAIntent`.
  class OpensearchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint of the Amazon OpenSearch Service domain.
    member domain_endpoint : ::String, "domainEndpoint", required: true

    # **Required.**
    # The name of the Amazon OpenSearch Service index.
    member index_name : ::String, "indexName", required: true

    # Specifies whether to return an exact response or to return an answer
    # generated by the model using the fields you specify from the database.
    member exact_response : ::Bool, "exactResponse", default: false

    # Contains the names of the fields used for an exact response to the
    # user.
    member exact_response_fields : AWS::LexModelsV2::ExactResponseFields, "exactResponseFields"

    # Contains a list of fields from the Amazon OpenSearch Service that the
    # model can use to generate the answer to the query.
    member include_fields : ::Array(::String), "includeFields"

    define_shape_methods
  end

  # Describes a session context that is activated when an intent is
  # fulfilled.
  class OutputContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the output context.
    member name : ::String, "name", required: true

    # **Required.**
    # The amount of time, in seconds, that the output context should remain
    # active. The time is figured from the first time the context is sent to
    # the user.
    member time_to_live_in_seconds : ::Int32, "timeToLiveInSeconds", required: true

    # **Required.**
    # The number of conversation turns that the output context should remain
    # active. The number of turns is counted from the first time that the
    # context is sent to the user.
    member turns_to_live : ::Int32, "turnsToLive", required: true

    define_shape_methods
  end

  # Information about the overall results for a test execution result.
  class OverallTestResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether the conversation contains multiple turns or not.
    member multi_turn_conversation : ::Bool, "multiTurnConversation", default: false, required: true

    # **Required.**
    # The total number of overall results in the result of the test
    # execution.
    member total_result_count : ::Int32, "totalResultCount", required: true

    # **Required.**
    # The number of results that succeeded.
    member end_to_end_result_counts : ::Hash((AWS::LexModelsV2::TestResultMatchStatus | ::String), ::Int32), "endToEndResultCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::LexModelsV2::TestResultMatchStatus, AWS::JSON::IdentityConverter(::Int32)), required: true

    # The number of speech transcription results in the overall test.
    member speech_transcription_result_counts : ::Hash((AWS::LexModelsV2::TestResultMatchStatus | ::String), ::Int32), "speechTranscriptionResultCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::LexModelsV2::TestResultMatchStatus, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  # Information about the overall test results.
  class OverallTestResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of the overall test results.
    member items : ::Array(AWS::LexModelsV2::OverallTestResultItem), "items", required: true

    define_shape_methods
  end

  # A network of bots.
  class ParentBotNetwork
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the network of bots assigned by Amazon Lex.
    member bot_id : ::String, "botId", required: true

    # **Required.**
    # The version of the network of bots.
    member bot_version : ::String, "botVersion", required: true

    define_shape_methods
  end

  # The object that contains a path format that will be applied when Amazon
  # Lex reads the transcript file in the bucket you provide. Specify this
  # object if you only want Lex to read a subset of files in your Amazon S3
  # bucket.
  class PathFormat
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of Amazon S3 prefixes that points to sub-folders in the Amazon
    # S3 bucket. Specify this list if you only want Lex to read the files
    # under this set of sub-folders.
    member object_prefixes : ::Array(::String), "objectPrefixes"

    define_shape_methods
  end

  # Defines an ASCII text message to send to the user.
  class PlainTextMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The message to send to the user.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Specifies next steps to run after the dialog code hook finishes.
  class PostDialogCodeHookInvocationSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member success_response : AWS::LexModelsV2::ResponseSpecification, "successResponse"

    # Specifics the next step the bot runs after the dialog code hook
    # finishes successfully.
    member success_next_step : AWS::LexModelsV2::DialogState, "successNextStep"

    # A list of conditional branches to evaluate after the dialog code hook
    # finishes successfully.
    member success_conditional : AWS::LexModelsV2::ConditionalSpecification, "successConditional"

    member failure_response : AWS::LexModelsV2::ResponseSpecification, "failureResponse"

    # Specifies the next step the bot runs after the dialog code hook throws
    # an exception or returns with the `State` field of the `Intent` object
    # set to `Failed`.
    member failure_next_step : AWS::LexModelsV2::DialogState, "failureNextStep"

    # A list of conditional branches to evaluate after the dialog code hook
    # throws an exception or returns with the `State` field of the `Intent`
    # object set to `Failed`.
    member failure_conditional : AWS::LexModelsV2::ConditionalSpecification, "failureConditional"

    member timeout_response : AWS::LexModelsV2::ResponseSpecification, "timeoutResponse"

    # Specifies the next step that the bot runs when the code hook times
    # out.
    member timeout_next_step : AWS::LexModelsV2::DialogState, "timeoutNextStep"

    # A list of conditional branches to evaluate if the code hook times out.
    member timeout_conditional : AWS::LexModelsV2::ConditionalSpecification, "timeoutConditional"

    define_shape_methods
  end

  # Provides a setting that determines whether the post-fulfillment response
  # is sent to the user. For more information, see
  # [https://docs.aws.amazon.com/lexv2/latest/dg/streaming-progress.html#progress-complete](https://docs.aws.amazon.com/lexv2/latest/dg/streaming-progress.html#progress-complete)
  class PostFulfillmentStatusSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member success_response : AWS::LexModelsV2::ResponseSpecification, "successResponse"

    member failure_response : AWS::LexModelsV2::ResponseSpecification, "failureResponse"

    member timeout_response : AWS::LexModelsV2::ResponseSpecification, "timeoutResponse"

    # Specifies the next step in the conversation that Amazon Lex invokes
    # when the fulfillment code hook completes successfully.
    member success_next_step : AWS::LexModelsV2::DialogState, "successNextStep"

    # A list of conditional branches to evaluate after the fulfillment code
    # hook finishes successfully.
    member success_conditional : AWS::LexModelsV2::ConditionalSpecification, "successConditional"

    # Specifies the next step the bot runs after the fulfillment code hook
    # throws an exception or returns with the `State` field of the `Intent`
    # object set to `Failed`.
    member failure_next_step : AWS::LexModelsV2::DialogState, "failureNextStep"

    # A list of conditional branches to evaluate after the fulfillment code
    # hook throws an exception or returns with the `State` field of the
    # `Intent` object set to `Failed`.
    member failure_conditional : AWS::LexModelsV2::ConditionalSpecification, "failureConditional"

    # Specifies the next step that the bot runs when the fulfillment code
    # hook times out.
    member timeout_next_step : AWS::LexModelsV2::DialogState, "timeoutNextStep"

    # A list of conditional branches to evaluate if the fulfillment code
    # hook times out.
    member timeout_conditional : AWS::LexModelsV2::ConditionalSpecification, "timeoutConditional"

    define_shape_methods
  end

  struct PreconditionFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request couldn't be completed because one or more request fields
  # aren't valid. Check the fields in your request and try again.
  class PreconditionFailedException < ServiceError
    json_error PreconditionFailedExceptionPayload, message: message, message_key: "message"
  end

  # The IAM principal that you allowing or denying access to an Amazon Lex
  # action. You must provide a `service` or an `arn`, but not both in the
  # same statement. For more information, see [AWS JSON policy elements:
  # Principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html).
  class Principal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the Amazon Web Services service that should allowed or
    # denied access to an Amazon Lex action.
    member service : ::String, "service"

    # The Amazon Resource Name (ARN) of the principal.
    member arn : ::String, "arn"

    define_shape_methods
  end

  # The priority level of a recommendation.
  #
  # Valid values include:
  #
  # - `High`
  # - `Medium`
  # - `Low`
  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::Priority, Priority,
    {High, "High", ""},
    {Medium, "Medium", ""},
    {Low, "Low", ""},
  )

  # The attempt name of attempts of a prompt.
  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::PromptAttempt, PromptAttempt,
    {Initial, "Initial", ""},
    {Retry1, "Retry1", ""},
    {Retry2, "Retry2", ""},
    {Retry3, "Retry3", ""},
    {Retry4, "Retry4", ""},
    {Retry5, "Retry5", ""},
  )

  # Specifies the settings on a prompt attempt.
  class PromptAttemptSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates the allowed input types of the prompt attempt.
    member allowed_input_types : AWS::LexModelsV2::AllowedInputTypes, "allowedInputTypes", required: true

    # Indicates whether the user can interrupt a speech prompt attempt from
    # the bot.
    member allow_interrupt : ::Bool, "allowInterrupt"

    # Specifies the settings on audio and DTMF input.
    member audio_and_dtmf_input_specification : AWS::LexModelsV2::AudioAndDTMFInputSpecification, "audioAndDTMFInputSpecification"

    # Specifies the settings on text input.
    member text_input_specification : AWS::LexModelsV2::TextInputSpecification, "textInputSpecification"

    define_shape_methods
  end

  # Specifies a list of message groups that Amazon Lex sends to a user to
  # elicit a response.
  class PromptSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A collection of messages that Amazon Lex can send to the user. Amazon
    # Lex chooses the actual message to send at runtime.
    member message_groups : ::Array(AWS::LexModelsV2::MessageGroup), "messageGroups", required: true

    # **Required.**
    # The maximum number of times the bot tries to elicit a response from
    # the user using this prompt.
    member max_retries : ::Int32, "maxRetries", required: true

    # Indicates whether the user can interrupt a speech prompt from the bot.
    member allow_interrupt : ::Bool, "allowInterrupt"

    # Indicates how a message is selected from a message group among
    # retries.
    member message_selection_strategy : (AWS::LexModelsV2::MessageSelectionStrategy | ::String), "messageSelectionStrategy", converter: AWS::LexModelsV2::Converters::MessageSelectionStrategy

    # Specifies the advanced settings on each attempt of the prompt.
    member prompt_attempts_specification : ::Hash((AWS::LexModelsV2::PromptAttempt | ::String), AWS::LexModelsV2::PromptAttemptSpecification), "promptAttemptsSpecification", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::LexModelsV2::PromptAttempt, AWS::JSON::IdentityConverter(AWS::LexModelsV2::PromptAttemptSpecification))

    define_shape_methods
  end

  # The configuration details of the Qinconnect assistant.
  class QInConnectAssistantConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The assistant Arn details of the Qinconnect assistant configuration.
    member assistant_arn : ::String, "assistantArn", required: true

    define_shape_methods
  end

  # The configuration details of the Qinconnect intent.
  class QInConnectIntentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Qinconnect assistant configuration details of the Qinconnect
    # intent.
    member q_in_connect_assistant_configuration : AWS::LexModelsV2::QInConnectAssistantConfiguration, "qInConnectAssistantConfiguration"

    define_shape_methods
  end

  # Details about the the configuration of the built-in `Amazon.QnAIntent`.
  class QnAIntentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains details about the configuration of the data source used for
    # the `AMAZON.QnAIntent`.
    member data_source_configuration : AWS::LexModelsV2::DataSourceConfiguration, "dataSourceConfiguration"

    member bedrock_model_configuration : AWS::LexModelsV2::BedrockModelSpecification, "bedrockModelConfiguration"

    define_shape_methods
  end

  # Contains details about the configuration of the Amazon Kendra index used
  # for the `AMAZON.QnAIntent`.
  class QnAKendraConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Amazon Kendra index to use.
    member kendra_index : ::String, "kendraIndex", required: true

    # Specifies whether to enable an Amazon Kendra filter string or not.
    member query_filter_string_enabled : ::Bool, "queryFilterStringEnabled", default: false

    # Contains the Amazon Kendra filter string to use if enabled. For more
    # information on the Amazon Kendra search filter JSON format, see [Using
    # document attributes to filter search
    # results](https://docs.aws.amazon.com/kendra/latest/dg/filtering.html#search-filtering).
    member query_filter_string : ::String, "queryFilterString"

    # Specifies whether to return an exact response from the Amazon Kendra
    # index or to let the Amazon Bedrock model you select generate a
    # response based on the results. To use this feature, you must first add
    # FAQ questions to your index by following the steps at [Adding
    # frequently asked questions (FAQs) to an
    # index](https://docs.aws.amazon.com/kendra/latest/dg/in-creating-faq.html).
    member exact_response : ::Bool, "exactResponse", default: false

    define_shape_methods
  end

  # An object that contains a summary of a recommended intent.
  class RecommendedIntentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of a recommended intent associated with the bot
    # recommendation.
    member intent_id : ::String, "intentId"

    # The name of a recommended intent associated with the bot
    # recommendation.
    member intent_name : ::String, "intentName"

    # The count of sample utterances of a recommended intent that is
    # associated with a bot recommendation.
    member sample_utterances_count : ::Int32, "sampleUtterancesCount"

    define_shape_methods
  end

  # Specifies the time window that utterance statistics are returned for.
  # The time window is always relative to the last time that the that
  # utterances were aggregated. For example, if the
  # `ListAggregatedUtterances` operation is called at 1600, the time window
  # is set to 1 hour, and the last refresh time was 1530, only utterances
  # made between 1430 and 1530 are returned.
  #
  # You can choose the time window that statistics should be returned for.
  #
  # - **Hours** - You can request utterance statistics for 1, 3, 6, 12, or
  #   24 hour time windows. Statistics are refreshed every half hour for 1
  #   hour time windows, and hourly for the other time windows.
  # - **Days** - You can request utterance statistics for 3 days. Statistics
  #   are refreshed every 6 hours.
  # - **Weeks** - You can see statistics for one or two weeks. Statistics
  #   are refreshed every 12 hours for one week time windows, and once per
  #   day for two week time windows.
  class RelativeAggregationDuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of time period that the `timeValue` field represents.
    member time_dimension : (AWS::LexModelsV2::TimeDimension | ::String), "timeDimension", converter: AWS::LexModelsV2::Converters::TimeDimension, required: true

    # **Required.**
    # The period of the time window to gather statistics for. The valid
    # value depends on the setting of the `timeDimension` field.
    #
    # - `Hours` - 1/3/6/12/24
    # - `Days` - 3
    # - `Weeks` - 1/2
    member time_value : ::Int32, "timeValue", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You asked to describe a resource that doesn't exist. Check the resource
  # that you are requesting and try again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Specifies a list of message groups that Amazon Lex uses to respond the
  # user input.
  class ResponseSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A collection of responses that Amazon Lex can send to the user. Amazon
    # Lex chooses the actual response to send at runtime.
    member message_groups : ::Array(AWS::LexModelsV2::MessageGroup), "messageGroups", required: true

    # Indicates whether the user can interrupt a speech response from Amazon
    # Lex.
    member allow_interrupt : ::Bool, "allowInterrupt"

    define_shape_methods
  end

  # Provides an array of phrases that should be given preference when
  # resolving values for a slot.
  class RuntimeHintDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One or more strings that Amazon Lex should look for in the input to
    # the bot. Each phrase is given preference when deciding on slot values.
    member runtime_hint_values : ::Array(AWS::LexModelsV2::RuntimeHintValue), "runtimeHintValues"

    # A map of constituent sub slot names inside a composite slot in the
    # intent and the phrases that should be added for each sub slot. Inside
    # each composite slot hints, this structure provides a mechanism to add
    # granular sub slot phrases. Only sub slot hints are supported for
    # composite slots. The intent name, composite slot name and the
    # constituent sub slot names must exist.
    member sub_slot_hints : ::Hash(::String, AWS::LexModelsV2::RuntimeHintDetails), "subSlotHints"

    define_shape_methods
  end

  # Provides the phrase that Amazon Lex should look for in the user's input
  # to the bot.
  class RuntimeHintValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The phrase that Amazon Lex should look for in the user's input to the
    # bot.
    member phrase : ::String, "phrase", required: true

    define_shape_methods
  end

  # You can provide Amazon Lex with hints to the phrases that a customer is
  # likely to use for a slot. When a slot with hints is resolved, the
  # phrases in the runtime hints are preferred in the resolution. You can
  # provide hints for a maximum of 100 intents. You can provide a maximum of
  # 100 slots.
  #
  # Before you can use runtime hints with an existing bot, you must first
  # rebuild the bot.
  #
  # For more information, see [Using runtime hints to improve recognition of
  # slot
  # values](https://docs.aws.amazon.com/lexv2/latest/dg/using-hints.html).
  class RuntimeHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the slots in the intent that should have runtime hints
    # added, and the phrases that should be added for each slot.
    #
    # The first level of the `slotHints` map is the name of the intent. The
    # second level is the name of the slot within the intent. For more
    # information, see [Using hints to improve
    # accuracy](https://docs.aws.amazon.com/lexv2/latest/dg/using-hints.html).
    #
    # The intent name and slot name must exist.
    member slot_hints : ::Hash(::String, ::Hash(::String, AWS::LexModelsV2::RuntimeHintDetails)), "slotHints"

    define_shape_methods
  end

  # Contains specifications about the Amazon Lex runtime generative AI
  # capabilities from Amazon Bedrock that you can turn on for your bot.
  class RuntimeSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object containing specifications for the assisted slot resolution
    # feature.
    member slot_resolution_improvement : AWS::LexModelsV2::SlotResolutionImprovementSpecification, "slotResolutionImprovement"

    # An object containing specifications for the Assisted NLU feature
    # within the bot's runtime settings. These settings determine how the
    # bot processes and interprets user utterances during conversations.
    member nlu_improvement : AWS::LexModelsV2::NluImprovementSpecification, "nluImprovement"

    define_shape_methods
  end

  # Specifies an Amazon S3 bucket for logging audio conversations
  class S3BucketLogDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of an Amazon S3 bucket where audio log
    # files are stored.
    member s3_bucket_arn : ::String, "s3BucketArn", required: true

    # **Required.**
    # The S3 prefix to assign to audio log files.
    member log_prefix : ::String, "logPrefix", required: true

    # The Amazon Resource Name (ARN) of an Amazon Web Services Key
    # Management Service (KMS) key for encrypting audio log files stored in
    # an S3 bucket.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # The object representing the Amazon S3 bucket containing the transcript,
  # as well as the associated metadata.
  class S3BucketTranscriptSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the bucket containing the transcript and the associated
    # metadata.
    member s3_bucket_name : ::String, "s3BucketName", required: true

    # **Required.**
    # The format of the transcript content. Currently, Genie only supports
    # the Amazon Lex transcript format.
    member transcript_format : (AWS::LexModelsV2::TranscriptFormat | ::String), "transcriptFormat", converter: AWS::LexModelsV2::Converters::TranscriptFormat, required: true

    # The object that contains a path format that will be applied when
    # Amazon Lex reads the transcript file in the bucket you provide.
    # Specify this object if you only want Lex to read a subset of files in
    # your Amazon S3 bucket.
    member path_format : AWS::LexModelsV2::PathFormat, "pathFormat"

    # The object that contains the filter which will be applied when Amazon
    # Lex reads through the Amazon S3 bucket. Specify this object if you
    # want Amazon Lex to read only a subset of the Amazon S3 bucket based on
    # the filter you provide.
    member transcript_filter : AWS::LexModelsV2::TranscriptFilter, "transcriptFilter"

    # The ARN of the KMS key that customer use to encrypt their Amazon S3
    # bucket. Only use this field if your bucket is encrypted using a
    # customer managed KMS key.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # Defines a Speech Synthesis Markup Language (SSML) prompt.
  class SSMLMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SSML text that defines the prompt.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # A sample utterance that invokes an intent or respond to a slot
  # elicitation prompt.
  class SampleUtterance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sample utterance that Amazon Lex uses to build its
    # machine-learning model to recognize intents.
    member utterance : ::String, "utterance", required: true

    define_shape_methods
  end

  # Contains specifications for the sample utterance generation feature.
  class SampleUtteranceGenerationSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to enable sample utterance generation or not.
    member enabled : ::Bool, "enabled", default: false, required: true

    member bedrock_model_specification : AWS::LexModelsV2::BedrockModelSpecification, "bedrockModelSpecification"

    define_shape_methods
  end

  # Defines one of the values for a slot type.
  class SampleValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value that can be used for a slot type.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class SearchAssociatedTranscriptsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot associated with the transcripts that
    # you are searching.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot containing the transcripts that you are
    # searching.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the transcripts to
    # search. The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html)
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The unique identifier of the bot recommendation associated with the
    # transcripts to search.
    member bot_recommendation_id : ::String, "botRecommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "botRecommendationId"}

    # How SearchResults are ordered. Valid values are Ascending or
    # Descending. The default is Descending.
    member search_order : (AWS::LexModelsV2::SearchOrder | ::String), "searchOrder", converter: AWS::LexModelsV2::Converters::SearchOrder

    # **Required.**
    # A list of filter objects.
    member filters : ::Array(AWS::LexModelsV2::AssociatedTranscriptFilter), "filters", required: true

    # The maximum number of bot recommendations to return in each page of
    # results. If there are fewer results than the max page size, only the
    # actual number of results are returned.
    member max_results : ::Int32, "maxResults"

    # If the response from the SearchAssociatedTranscriptsRequest operation
    # contains more results than specified in the maxResults parameter, an
    # index is returned in the response. Use that index in the nextIndex
    # parameter to return the next page of results.
    member next_index : ::Int32, "nextIndex"

    define_shape_methods
  end

  class SearchAssociatedTranscriptsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot associated with the transcripts that
    # you are searching.
    member bot_id : ::String, "botId"

    # The version of the bot containing the transcripts that you are
    # searching.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale of the transcripts to
    # search. The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html)
    member locale_id : ::String, "localeId"

    # The unique identifier of the bot recommendation associated with the
    # transcripts to search.
    member bot_recommendation_id : ::String, "botRecommendationId"

    # A index that indicates whether there are more results to return in a
    # response to the SearchAssociatedTranscripts operation. If the
    # nextIndex field is present, you send the contents as the nextIndex
    # parameter of a SearchAssociatedTranscriptsRequest operation to get the
    # next page of results.
    member next_index : ::Int32, "nextIndex"

    # The object that contains the associated transcript that meet the
    # criteria you specified.
    member associated_transcripts : ::Array(AWS::LexModelsV2::AssociatedTranscript), "associatedTranscripts"

    # The total number of transcripts returned by the search.
    member total_results : ::Int32, "totalResults"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SearchOrder, SearchOrder,
    {Ascending, "Ascending", ""},
    {Descending, "Descending", ""},
  )

  # Determines whether Amazon Lex will use Amazon Comprehend to detect the
  # sentiment of user utterances.
  class SentimentAnalysisSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Sets whether Amazon Lex uses Amazon Comprehend to detect the sentiment
    # of user utterances.
    member detect_sentiment : ::Bool, "detectSentiment", default: false, required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached a quota for your bot.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # An object specifying the measure and method by which to sort the session
  # analytics data.
  class SessionDataSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The measure by which to sort the session analytics data.
    #
    # - `conversationStartTime` – The date and time when the conversation
    #   began. A conversation is defined as a unique combination of a
    #   `sessionId` and an `originatingRequestId`.
    # - `numberOfTurns` – The number of turns that the session took.
    # - `conversationDurationSeconds` – The duration of the conversation
    #   in seconds.
    member name : (AWS::LexModelsV2::AnalyticsSessionSortByName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsSessionSortByName, required: true

    # **Required.**
    # Specifies whether to sort the results in ascending or descending
    # order.
    member order : (AWS::LexModelsV2::AnalyticsSortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::AnalyticsSortOrder, required: true

    define_shape_methods
  end

  # An object containing information about a specific session.
  class SessionSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the alias of the bot that the session was held with.
    member bot_alias_id : ::String, "botAliasId"

    # The version of the bot that the session was held with.
    member bot_version : ::String, "botVersion"

    # The locale of the bot that the session was held with.
    member locale_id : ::String, "localeId"

    # The channel that is integrated with the bot that the session was held
    # with.
    member channel : ::String, "channel"

    # The identifier of the session.
    member session_id : ::String, "sessionId"

    # The date and time when the conversation began. A conversation is
    # defined as a unique combination of a `sessionId` and an
    # `originatingRequestId`.
    member conversation_start_time : ::Time, "conversationStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the conversation ended. A conversation is
    # defined as a unique combination of a `sessionId` and an
    # `originatingRequestId`.
    member conversation_end_time : ::Time, "conversationEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The duration of the conversation in seconds. A conversation is defined
    # as a unique combination of a `sessionId` and an
    # `originatingRequestId`.
    member conversation_duration_seconds : ::Int64, "conversationDurationSeconds"

    # The final state of the conversation. A conversation is defined as a
    # unique combination of a `sessionId` and an `originatingRequestId`.
    member conversation_end_state : (AWS::LexModelsV2::ConversationEndState | ::String), "conversationEndState", converter: AWS::LexModelsV2::Converters::ConversationEndState

    # The mode of the session. The possible values are as follows:
    #
    # - `Speech` – The session was spoken.
    # - `Text` – The session was written.
    # - `DTMF` – The session used a touch-tone keypad (Dual Tone
    #   Multi-Frequency).
    # - `MultiMode` – The session used multiple modes.
    member mode : (AWS::LexModelsV2::AnalyticsModality | ::String), "mode", converter: AWS::LexModelsV2::Converters::AnalyticsModality

    # The number of turns that the session took.
    member number_of_turns : ::Int64, "numberOfTurns"

    # A list of objects containing the name of an intent that was invoked.
    member invoked_intent_samples : ::Array(AWS::LexModelsV2::InvokedIntentSample), "invokedIntentSamples"

    # The identifier of the first request in a session.
    member originating_request_id : ::String, "originatingRequestId"

    define_shape_methods
  end

  # Settings used when Amazon Lex successfully captures a slot value from a
  # user.
  class SlotCaptureSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member capture_response : AWS::LexModelsV2::ResponseSpecification, "captureResponse"

    # Specifies the next step that the bot runs when the slot value is
    # captured before the code hook times out.
    member capture_next_step : AWS::LexModelsV2::DialogState, "captureNextStep"

    # A list of conditional branches to evaluate after the slot value is
    # captured.
    member capture_conditional : AWS::LexModelsV2::ConditionalSpecification, "captureConditional"

    member failure_response : AWS::LexModelsV2::ResponseSpecification, "failureResponse"

    # Specifies the next step that the bot runs when the slot value code is
    # not recognized.
    member failure_next_step : AWS::LexModelsV2::DialogState, "failureNextStep"

    # A list of conditional branches to evaluate when the slot value isn't
    # captured.
    member failure_conditional : AWS::LexModelsV2::ConditionalSpecification, "failureConditional"

    # Code hook called after Amazon Lex successfully captures a slot value.
    member code_hook : AWS::LexModelsV2::DialogCodeHookInvocationSetting, "codeHook"

    # Code hook called when Amazon Lex doesn't capture a slot value.
    member elicitation_code_hook : AWS::LexModelsV2::ElicitationCodeHookInvocationSetting, "elicitationCodeHook"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotConstraint, SlotConstraint,
    {Required, "Required", ""},
    {Optional, "Optional", ""},
  )

  # Specifies the default value to use when a user doesn't provide a value
  # for a slot.
  class SlotDefaultValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The default value to use when a user doesn't provide a value for a
    # slot.
    member default_value : ::String, "defaultValue", required: true

    define_shape_methods
  end

  # Defines a list of values that Amazon Lex should use as the default value
  # for a slot.
  class SlotDefaultValueSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of default values. Amazon Lex chooses the default value to use
    # in the order that they are presented in the list.
    member default_value_list : ::Array(AWS::LexModelsV2::SlotDefaultValue), "defaultValueList", required: true

    define_shape_methods
  end

  # Filters the response from the `ListSlots` operation.
  class SlotFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to use for filtering.
    member name : (AWS::LexModelsV2::SlotFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::SlotFilterName, required: true

    # **Required.**
    # The value to use to filter the response.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for the filter. Specify `EQ` when the `ListSlots`
    # operation should return only aliases that equal the specified value.
    # Specify `CO` when the `ListSlots` operation should return aliases that
    # contain the specified value.
    member operator : (AWS::LexModelsV2::SlotFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::SlotFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotFilterName, SlotFilterName,
    {SlotName, "SlotName", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotFilterOperator, SlotFilterOperator,
    {Contains, "CO", ""},
    {Equals, "EQ", ""},
  )

  # Sets the priority that Amazon Lex should use when eliciting slot values
  # from a user.
  class SlotPriority
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The priority that Amazon Lex should apply to the slot.
    member priority : ::Int32, "priority", required: true

    # **Required.**
    # The unique identifier of the slot.
    member slot_id : ::String, "slotId", required: true

    define_shape_methods
  end

  # Contains specifications for the assisted slot resolution feature.
  class SlotResolutionImprovementSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether assisted slot resolution is turned on or off.
    member enabled : ::Bool, "enabled", default: false, required: true

    # An object containing information about the Amazon Bedrock model used
    # to assist slot resolution.
    member bedrock_model_specification : AWS::LexModelsV2::BedrockModelSpecification, "bedrockModelSpecification"

    define_shape_methods
  end

  # Contains information about whether assisted slot resolution is turned on
  # for the slot or not.
  class SlotResolutionSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether assisted slot resolution is turned on for the slot
    # or not. If the value is `EnhancedFallback`, assisted slot resolution
    # is activated when Amazon Lex V2 defaults to the
    # `AMAZON.FallbackIntent`. If the value is `Default`, assisted slot
    # resolution is turned off.
    member slot_resolution_strategy : (AWS::LexModelsV2::SlotResolutionStrategy | ::String), "slotResolutionStrategy", converter: AWS::LexModelsV2::Converters::SlotResolutionStrategy, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotResolutionStrategy, SlotResolutionStrategy,
    {EnhancedFallback, "EnhancedFallback", ""},
    {Default, "Default", ""},
  )

  # Information about the success and failure rate of slot resolution in the
  # results of a test execution.
  class SlotResolutionTestResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the slot.
    member slot_name : ::String, "slotName", required: true

    # **Required.**
    # A result for slot resolution in the results of a test execution.
    member result_counts : AWS::LexModelsV2::SlotResolutionTestResultItemCounts, "resultCounts", required: true

    define_shape_methods
  end

  # Information about the counts for a slot resolution in the results of a
  # test execution.
  class SlotResolutionTestResultItemCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of results.
    member total_result_count : ::Int32, "totalResultCount", required: true

    # **Required.**
    # The number of matched and mismatched results for slot resolution for
    # the slot.
    member slot_match_result_counts : ::Hash((AWS::LexModelsV2::TestResultMatchStatus | ::String), ::Int32), "slotMatchResultCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::LexModelsV2::TestResultMatchStatus, AWS::JSON::IdentityConverter(::Int32)), required: true

    # The number of matched, mismatched and execution error results for
    # speech transcription for the slot.
    member speech_transcription_result_counts : ::Hash((AWS::LexModelsV2::TestResultMatchStatus | ::String), ::Int32), "speechTranscriptionResultCounts", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::LexModelsV2::TestResultMatchStatus, AWS::JSON::IdentityConverter(::Int32))

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotShape, SlotShape,
    {Scalar, "Scalar", ""},
    {List, "List", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotSortAttribute, SlotSortAttribute,
    {SlotName, "SlotName", ""},
    {LastUpdatedDateTime, "LastUpdatedDateTime", ""},
  )

  # Specifies attributes for sorting a list of bots.
  class SlotSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to use to sort the list.
    member attribute : (AWS::LexModelsV2::SlotSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::SlotSortAttribute, required: true

    # **Required.**
    # The order to sort the list. You can choose ascending or descending.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  # Summary information about a slot, a value that the bot elicits from the
  # user.
  class SlotSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the slot.
    member slot_id : ::String, "slotId"

    # The name given to the slot.
    member slot_name : ::String, "slotName"

    # The description of the slot.
    member description : ::String, "description"

    # Whether the slot is required or optional. An intent is complete when
    # all required slots are filled.
    member slot_constraint : (AWS::LexModelsV2::SlotConstraint | ::String), "slotConstraint", converter: AWS::LexModelsV2::Converters::SlotConstraint

    # The unique identifier for the slot type that defines the values for
    # the slot.
    member slot_type_id : ::String, "slotTypeId"

    # Prompts that are sent to the user to elicit a value for the slot.
    member value_elicitation_prompt_specification : AWS::LexModelsV2::PromptSpecification, "valueElicitationPromptSpecification"

    # The timestamp of the last date and time that the slot was updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotTypeCategory, SlotTypeCategory,
    {Custom, "Custom", ""},
    {Extended, "Extended", ""},
    {ExternalGrammar, "ExternalGrammar", ""},
    {Composite, "Composite", ""},
  )

  # Filters the response from the `ListSlotTypes` operation.
  class SlotTypeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the field to use for filtering.
    member name : (AWS::LexModelsV2::SlotTypeFilterName | ::String), "name", converter: AWS::LexModelsV2::Converters::SlotTypeFilterName, required: true

    # **Required.**
    # The value to use to filter the response.
    member values : ::Array(::String), "values", required: true

    # **Required.**
    # The operator to use for the filter. Specify `EQ` when the
    # `ListSlotTypes` operation should return only aliases that equal the
    # specified value. Specify `CO` when the `ListSlotTypes` operation
    # should return aliases that contain the specified value.
    member operator : (AWS::LexModelsV2::SlotTypeFilterOperator | ::String), "operator", converter: AWS::LexModelsV2::Converters::SlotTypeFilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotTypeFilterName, SlotTypeFilterName,
    {SlotTypeName, "SlotTypeName", ""},
    {ExternalSourceType, "ExternalSourceType", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotTypeFilterOperator, SlotTypeFilterOperator,
    {Contains, "CO", ""},
    {Equals, "EQ", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotTypeSortAttribute, SlotTypeSortAttribute,
    {SlotTypeName, "SlotTypeName", ""},
    {LastUpdatedDateTime, "LastUpdatedDateTime", ""},
  )

  # Specifies attributes for sorting a list of slot types.
  class SlotTypeSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The attribute to use to sort the list of slot types.
    member attribute : (AWS::LexModelsV2::SlotTypeSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::SlotTypeSortAttribute, required: true

    # **Required.**
    # The order to sort the list. You can say ascending or descending.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  # The object that contains the statistical summary of the recommended slot
  # type associated with the bot recommendation.
  class SlotTypeStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of recommended slot types associated with the bot
    # recommendation.
    member discovered_slot_type_count : ::Int32, "discoveredSlotTypeCount"

    define_shape_methods
  end

  # Provides summary information about a slot type.
  class SlotTypeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the slot type.
    member slot_type_id : ::String, "slotTypeId"

    # The name of the slot type.
    member slot_type_name : ::String, "slotTypeName"

    # The description of the slot type.
    member description : ::String, "description"

    # If the slot type is derived from a built-on slot type, the name of the
    # parent slot type.
    member parent_slot_type_signature : ::String, "parentSlotTypeSignature"

    # A timestamp of the date and time that the slot type was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates the type of the slot type.
    #
    # - `Custom` - A slot type that you created using custom values. For
    #   more information, see [Creating custom slot
    #   types](https://docs.aws.amazon.com/lexv2/latest/dg/custom-slot-types.html).
    # - `Extended` - A slot type created by extending the
    #   `AMAZON.AlphaNumeric` built-in slot type. For more information, see
    #   [`AMAZON.AlphaNumeric`](https://docs.aws.amazon.com/lexv2/latest/dg/built-in-slot-alphanumerice.html).
    # - `ExternalGrammar` - A slot type using a custom GRXML grammar to
    #   define values. For more information, see [Using a custom grammar
    #   slot
    #   type](https://docs.aws.amazon.com/lexv2/latest/dg/building-grxml.html).
    member slot_type_category : (AWS::LexModelsV2::SlotTypeCategory | ::String), "slotTypeCategory", converter: AWS::LexModelsV2::Converters::SlotTypeCategory

    define_shape_methods
  end

  # Each slot type can have a set of values. Each `SlotTypeValue` represents
  # a value that the slot type can take.
  class SlotTypeValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value of the slot type entry.
    member sample_value : AWS::LexModelsV2::SampleValue, "sampleValue"

    # Additional values related to the slot type entry.
    member synonyms : ::Array(AWS::LexModelsV2::SampleValue), "synonyms"

    define_shape_methods
  end

  # The value to set in a slot.
  class SlotValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value that Amazon Lex determines for the slot. The actual value
    # depends on the setting of the value selection strategy for the bot.
    # You can choose to use the value entered by the user, or you can have
    # Amazon Lex choose the first value in the `resolvedValues` list.
    member interpreted_value : ::String, "interpretedValue"

    define_shape_methods
  end

  # Specifies the elicitation setting details eliciting a slot.
  class SlotValueElicitationSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether the slot is required or optional.
    member slot_constraint : (AWS::LexModelsV2::SlotConstraint | ::String), "slotConstraint", converter: AWS::LexModelsV2::Converters::SlotConstraint, required: true

    # A list of default values for a slot. Default values are used when
    # Amazon Lex hasn't determined a value for a slot. You can specify
    # default values from context variables, session attributes, and defined
    # values.
    member default_value_specification : AWS::LexModelsV2::SlotDefaultValueSpecification, "defaultValueSpecification"

    # The prompt that Amazon Lex uses to elicit the slot value from the
    # user.
    member prompt_specification : AWS::LexModelsV2::PromptSpecification, "promptSpecification"

    # If you know a specific pattern that users might respond to an Amazon
    # Lex request for a slot value, you can provide those utterances to
    # improve accuracy. This is optional. In most cases, Amazon Lex is
    # capable of understanding user utterances.
    member sample_utterances : ::Array(AWS::LexModelsV2::SampleUtterance), "sampleUtterances"

    member wait_and_continue_specification : AWS::LexModelsV2::WaitAndContinueSpecification, "waitAndContinueSpecification"

    # Specifies the settings that Amazon Lex uses when a slot value is
    # successfully entered by a user.
    member slot_capture_setting : AWS::LexModelsV2::SlotCaptureSetting, "slotCaptureSetting"

    # An object containing information about whether assisted slot
    # resolution is turned on for the slot or not.
    member slot_resolution_setting : AWS::LexModelsV2::SlotResolutionSetting, "slotResolutionSetting"

    define_shape_methods
  end

  # The slot values that Amazon Lex uses when it sets slot values in a
  # dialog step.
  class SlotValueOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When the shape value is `List`, it indicates that the `values` field
    # contains a list of slot values. When the value is `Scalar`, it
    # indicates that the `value` field contains a single value.
    member shape : (AWS::LexModelsV2::SlotShape | ::String), "shape", converter: AWS::LexModelsV2::Converters::SlotShape

    # The current value of the slot.
    member value : AWS::LexModelsV2::SlotValue, "value"

    # A list of one or more values that the user provided for the slot. For
    # example, for a slot that elicits pizza toppings, the values might be
    # "pepperoni" and "pineapple."
    member values : ::Array(AWS::LexModelsV2::SlotValueOverride), "values"

    define_shape_methods
  end

  # Provides a regular expression used to validate the value of a slot.
  class SlotValueRegexFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A regular expression used to validate the value of a slot.
    #
    # Use a standard regular expression. Amazon Lex supports the following
    # characters in the regular expression:
    #
    # - A-Z, a-z
    # - 0-9
    # - Unicode characters ("\⁠u")
    #
    # Represent Unicode characters with four digits, for example "\⁠u0041"
    # or "\⁠u005A".
    #
    # The following regular expression operators are not supported:
    #
    # - Infinite repeaters: *, +, or {x,} with no upper bound.
    # - Wild card (.)
    member pattern : ::String, "pattern", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SlotValueResolutionStrategy, SlotValueResolutionStrategy,
    {OriginalValue, "OriginalValue", ""},
    {TopResolution, "TopResolution", ""},
    {Concatenation, "Concatenation", ""},
  )

  # Contains settings used by Amazon Lex to select a slot value.
  class SlotValueSelectionSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines the slot resolution strategy that Amazon Lex uses to return
    # slot type values. The field can be set to one of the following values:
    #
    # - `ORIGINAL_VALUE` - Returns the value entered by the user, if the
    #   user value is similar to the slot value.
    # - `TOP_RESOLUTION` - If there is a resolution list for the slot,
    #   return the first value in the resolution list as the slot type
    #   value. If there is no resolution list, null is returned.
    #
    # If you don't specify the `valueSelectionStrategy`, the default is
    # `ORIGINAL_VALUE`.
    member resolution_strategy : (AWS::LexModelsV2::SlotValueResolutionStrategy | ::String), "resolutionStrategy", converter: AWS::LexModelsV2::Converters::SlotValueResolutionStrategy, required: true

    # A regular expression used to validate the value of a slot.
    member regex_filter : AWS::LexModelsV2::SlotValueRegexFilter, "regexFilter"

    # Provides settings that enable advanced recognition settings for slot
    # values. You can use this to enable using slot values as a custom
    # vocabulary for recognizing user utterances.
    member advanced_recognition_setting : AWS::LexModelsV2::AdvancedRecognitionSetting, "advancedRecognitionSetting"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SortOrder, SortOrder,
    {Ascending, "Ascending", ""},
    {Descending, "Descending", ""},
  )

  # Specifies configuration that restricts speech detection to the primary
  # (loudest) speaker during streaming audio conversations, so that speech
  # from background speakers does not start a turn, interrupt the bot, or
  # reach speech recognition.
  class SpeakerDiarizationSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether speaker diarization is enabled for the bot locale.
    # Set to `true` to have Amazon Lex treat speech from speakers other than
    # the primary speaker as non-speech. Set to `false` to disable speaker
    # diarization and rely on voice activity detection alone.
    member enabled : ::Bool, "enabled", default: false, required: true

    define_shape_methods
  end

  # Subslot specifications.
  class Specifications
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier assigned to the slot type.
    member slot_type_id : ::String, "slotTypeId", required: true

    # **Required.**
    # Specifies the elicitation setting details for constituent sub slots of
    # a composite slot.
    member value_elicitation_setting : AWS::LexModelsV2::SubSlotValueElicitationSetting, "valueElicitationSetting", required: true

    define_shape_methods
  end

  # Determines the sensitivity level for voice activity detection (VAD) in
  # noisy environments. This setting helps optimize speech recognition
  # accuracy by adjusting how the system responds to background noise.
  #
  # Valid values include:
  #
  # - `Default` - Standard sensitivity level suitable for most environments
  # - `HighNoiseTolerance` - Increased tolerance for moderate background
  #   noise
  # - `MaximumNoiseTolerance` - Maximum tolerance for high levels of
  #   background noise
  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SpeechDetectionSensitivity, SpeechDetectionSensitivity,
    {Default, "Default", ""},
    {HighNoiseTolerance, "HighNoiseTolerance", ""},
    {MaximumNoiseTolerance, "MaximumNoiseTolerance", ""},
  )

  # Configuration for a foundation model used for speech synthesis and
  # recognition capabilities.
  class SpeechFoundationModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the foundation model used for speech
    # processing.
    member model_arn : ::String, "modelArn", required: true

    # The identifier of the voice to use for speech synthesis with the
    # foundation model.
    member voice_id : ::String, "voiceId"

    define_shape_methods
  end

  # Configuration settings that define which speech-to-text model to use for
  # processing speech input.
  class SpeechModelConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration settings for using Deepgram as the speech-to-text
    # provider.
    member deepgram_config : AWS::LexModelsV2::DeepgramSpeechModelConfig, "deepgramConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::SpeechModelPreference, SpeechModelPreference,
    {Standard, "Standard", ""},
    {Neural, "Neural", ""},
    {Deepgram, "Deepgram", ""},
    {Advanced, "Advanced", ""},
  )

  # Settings that control how Amazon Lex processes and recognizes speech
  # input from users.
  class SpeechRecognitionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The speech-to-text model to use.
    member speech_model_preference : (AWS::LexModelsV2::SpeechModelPreference | ::String), "speechModelPreference", converter: AWS::LexModelsV2::Converters::SpeechModelPreference

    # Configuration settings for the selected speech-to-text model.
    member speech_model_config : AWS::LexModelsV2::SpeechModelConfig, "speechModelConfig"

    define_shape_methods
  end

  class StartBotAnalyzerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot to analyze.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The scope of analysis to perform. Currently only `BotLocale` scope is
    # supported.
    #
    # Valid Values: `BotLocale`
    member analysis_scope : (AWS::LexModelsV2::AnalysisScope | ::String), "analysisScope", converter: AWS::LexModelsV2::Converters::AnalysisScope, required: true

    # The locale identifier for the bot locale to analyze. Required when
    # `analysisScope` is `BotLocale`.
    member locale_id : ::String, "localeId"

    # The version of the bot to analyze. Defaults to `DRAFT` if not
    # specified.
    member bot_version : ::String, "botVersion"

    define_shape_methods
  end

  class StartBotAnalyzerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot being analyzed.
    member bot_id : ::String, "botId"

    # The version of the bot being analyzed.
    member bot_version : ::String, "botVersion"

    # The locale identifier of the bot locale being analyzed.
    member locale_id : ::String, "localeId"

    # The current status of the analysis. The initial status is
    # `Processing`.
    #
    # Valid Values: `Processing | Available | Failed | Stopping | Stopped`
    member bot_analyzer_status : (AWS::LexModelsV2::BotAnalyzerStatus | ::String), "botAnalyzerStatus", converter: AWS::LexModelsV2::Converters::BotAnalyzerStatus

    # A unique identifier for this analysis request. Use this identifier to
    # check the status and retrieve results.
    member bot_analyzer_request_id : ::String, "botAnalyzerRequestId"

    # The date and time when the analysis was initiated.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StartBotRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot containing the bot recommendation.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot containing the bot recommendation.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the bot recommendation to
    # start. The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html)
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The object representing the Amazon S3 bucket containing the
    # transcript, as well as the associated metadata.
    member transcript_source_setting : AWS::LexModelsV2::TranscriptSourceSetting, "transcriptSourceSetting", required: true

    # The object representing the passwords that will be used to encrypt the
    # data related to the bot recommendation results, as well as the KMS key
    # ARN used to encrypt the associated metadata.
    member encryption_setting : AWS::LexModelsV2::EncryptionSetting, "encryptionSetting"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", bot_version="
      @bot_version.inspect(io)
      io << ", locale_id="
      @locale_id.inspect(io)
      io << ", transcript_source_setting="
      @transcript_source_setting.inspect(io)
      io << ", encryption_setting="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartBotRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot containing the bot recommendation.
    member bot_id : ::String, "botId"

    # The version of the bot containing the bot recommendation.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale of the bot recommendation to
    # start. The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html)
    member locale_id : ::String, "localeId"

    # The status of the bot recommendation.
    #
    # If the status is Failed, then the reasons for the failure are listed
    # in the failureReasons field.
    member bot_recommendation_status : (AWS::LexModelsV2::BotRecommendationStatus | ::String), "botRecommendationStatus", converter: AWS::LexModelsV2::Converters::BotRecommendationStatus

    # The identifier of the bot recommendation that you have created.
    member bot_recommendation_id : ::String, "botRecommendationId"

    # A timestamp of the date and time that the bot recommendation was
    # created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The object representing the Amazon S3 bucket containing the
    # transcript, as well as the associated metadata.
    member transcript_source_setting : AWS::LexModelsV2::TranscriptSourceSetting, "transcriptSourceSetting"

    # The object representing the passwords that were used to encrypt the
    # data related to the bot recommendation results, as well as the KMS key
    # ARN used to encrypt the associated metadata.
    member encryption_setting : AWS::LexModelsV2::EncryptionSetting, "encryptionSetting"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", bot_version="
      @bot_version.inspect(io)
      io << ", locale_id="
      @locale_id.inspect(io)
      io << ", bot_recommendation_status="
      @bot_recommendation_status.inspect(io)
      io << ", bot_recommendation_id="
      @bot_recommendation_id.inspect(io)
      io << ", creation_date_time="
      @creation_date_time.inspect(io)
      io << ", transcript_source_setting="
      @transcript_source_setting.inspect(io)
      io << ", encryption_setting="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartBotResourceGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The prompt to generate intents and slot types for the bot locale. Your
    # description should be both *detailed* and *precise* to help generate
    # appropriate and sufficient intents for your bot. Include a list of
    # actions to improve the intent creation process.
    member generation_input_prompt : ::String, "generationInputPrompt", required: true

    # **Required.**
    # The unique identifier of the bot for which to generate intents and
    # slot types.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot for which to generate intents and slot types.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The locale of the bot for which to generate intents and slot types.
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    define_shape_methods
  end

  class StartBotResourceGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The prompt that was used generate intents and slot types for the bot
    # locale.
    member generation_input_prompt : ::String, "generationInputPrompt"

    # The unique identifier of the generation request.
    member generation_id : ::String, "generationId"

    # The unique identifier of the bot for which the generation request was
    # made.
    member bot_id : ::String, "botId"

    # The version of the bot for which the generation request was made.
    member bot_version : ::String, "botVersion"

    # The locale of the bot for which the generation request was made.
    member locale_id : ::String, "localeId"

    # The status of the generation request.
    member generation_status : (AWS::LexModelsV2::GenerationStatus | ::String), "generationStatus", converter: AWS::LexModelsV2::Converters::GenerationStatus

    # The date and time at which the generation request was made.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StartImportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the import. It is included in the response
    # from the
    # [CreateUploadUrl](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_CreateUploadUrl.html)
    # operation.
    member import_id : ::String, "importId", required: true

    # **Required.**
    # Parameters for creating the bot, bot locale or custom vocabulary.
    member resource_specification : AWS::LexModelsV2::ImportResourceSpecification, "resourceSpecification", required: true

    # **Required.**
    # The strategy to use when there is a name conflict between the imported
    # resource and an existing resource. When the merge strategy is
    # `FailOnConflict` existing resources are not overwritten and the import
    # fails.
    member merge_strategy : (AWS::LexModelsV2::MergeStrategy | ::String), "mergeStrategy", converter: AWS::LexModelsV2::Converters::MergeStrategy, required: true

    # The password used to encrypt the zip archive that contains the
    # resource definition. You should always encrypt the zip archive to
    # protect it during transit between your site and Amazon Lex.
    member file_password : ::String, "filePassword"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " import_id="
      @import_id.inspect(io)
      io << ", resource_specification="
      @resource_specification.inspect(io)
      io << ", merge_strategy="
      @merge_strategy.inspect(io)
      io << ", file_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class StartImportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the import.
    member import_id : ::String, "importId"

    # The parameters used when importing the resource.
    member resource_specification : AWS::LexModelsV2::ImportResourceSpecification, "resourceSpecification"

    # The strategy used when there was a name conflict between the imported
    # resource and an existing resource. When the merge strategy is
    # `FailOnConflict` existing resources are not overwritten and the import
    # fails.
    member merge_strategy : (AWS::LexModelsV2::MergeStrategy | ::String), "mergeStrategy", converter: AWS::LexModelsV2::Converters::MergeStrategy

    # The current status of the import. When the status is `Complete` the
    # bot, bot alias, or custom vocabulary is ready to use.
    member import_status : (AWS::LexModelsV2::ImportStatus | ::String), "importStatus", converter: AWS::LexModelsV2::Converters::ImportStatus

    # The date and time that the import request was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class StartTestExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The test set Id for the test set execution.
    member test_set_id : ::String, "testSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "testSetId"}

    # **Required.**
    # The target bot for the test set execution.
    member target : AWS::LexModelsV2::TestExecutionTarget, "target", required: true

    # **Required.**
    # Indicates whether we use streaming or non-streaming APIs for the test
    # set execution. For streaming, StartConversation Runtime API is used.
    # Whereas, for non-streaming, RecognizeUtterance and RecognizeText
    # Amazon Lex Runtime API are used.
    member api_mode : (AWS::LexModelsV2::TestExecutionApiMode | ::String), "apiMode", converter: AWS::LexModelsV2::Converters::TestExecutionApiMode, required: true

    # Indicates whether audio or text is used.
    member test_execution_modality : (AWS::LexModelsV2::TestExecutionModality | ::String), "testExecutionModality", converter: AWS::LexModelsV2::Converters::TestExecutionModality

    define_shape_methods
  end

  class StartTestExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the test set execution.
    member test_execution_id : ::String, "testExecutionId"

    # The creation date and time for the test set execution.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The test set Id for the test set execution.
    member test_set_id : ::String, "testSetId"

    # The target bot for the test set execution.
    member target : AWS::LexModelsV2::TestExecutionTarget, "target"

    # Indicates whether we use streaming or non-streaming APIs for the test
    # set execution. For streaming, StartConversation Amazon Lex Runtime API
    # is used. Whereas for non-streaming, RecognizeUtterance and
    # RecognizeText Amazon Lex Runtime API are used.
    member api_mode : (AWS::LexModelsV2::TestExecutionApiMode | ::String), "apiMode", converter: AWS::LexModelsV2::Converters::TestExecutionApiMode

    # Indicates whether audio or text is used.
    member test_execution_modality : (AWS::LexModelsV2::TestExecutionModality | ::String), "testExecutionModality", converter: AWS::LexModelsV2::Converters::TestExecutionModality

    define_shape_methods
  end

  class StartTestSetGenerationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The test set name for the test set generation request.
    member test_set_name : ::String, "testSetName", required: true

    # The test set description for the test set generation request.
    member description : ::String, "description"

    # **Required.**
    # The Amazon S3 storage location for the test set generation.
    member storage_location : AWS::LexModelsV2::TestSetStorageLocation, "storageLocation", required: true

    # **Required.**
    # The data source for the test set generation.
    member generation_data_source : AWS::LexModelsV2::TestSetGenerationDataSource, "generationDataSource", required: true

    # **Required.**
    # The roleARN used for any operation in the test set to access resources
    # in the Amazon Web Services account.
    member role_arn : ::String, "roleArn", required: true

    # A list of tags to add to the test set. You can only add tags when you
    # import/generate a new test set. You can't use the `UpdateTestSet`
    # operation to update tags. To update tags, use the `TagResource`
    # operation.
    member test_set_tags : ::Hash(::String, ::String), "testSetTags"

    define_shape_methods
  end

  class StartTestSetGenerationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the test set generation to describe.
    member test_set_generation_id : ::String, "testSetGenerationId"

    # The creation date and time for the test set generation.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The status for the test set generation.
    member test_set_generation_status : (AWS::LexModelsV2::TestSetGenerationStatus | ::String), "testSetGenerationStatus", converter: AWS::LexModelsV2::Converters::TestSetGenerationStatus

    # The test set name used for the test set generation.
    member test_set_name : ::String, "testSetName"

    # The description used for the test set generation.
    member description : ::String, "description"

    # The Amazon S3 storage location for the test set generation.
    member storage_location : AWS::LexModelsV2::TestSetStorageLocation, "storageLocation"

    # The data source for the test set generation.
    member generation_data_source : AWS::LexModelsV2::TestSetGenerationDataSource, "generationDataSource"

    # The roleARN used for any operation in the test set to access resources
    # in the Amazon Web Services account.
    member role_arn : ::String, "roleArn"

    # A list of tags that was used for the test set that is being generated.
    member test_set_tags : ::Hash(::String, ::String), "testSetTags"

    define_shape_methods
  end

  # Defines the messages that Amazon Lex sends to a user to remind them that
  # the bot is waiting for a response.
  class StillWaitingResponseSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # One or more message groups, each containing one or more messages, that
    # define the prompts that Amazon Lex sends to the user.
    member message_groups : ::Array(AWS::LexModelsV2::MessageGroup), "messageGroups", required: true

    # **Required.**
    # How often a message should be sent to the user. Minimum of 1 second,
    # maximum of 5 minutes.
    member frequency_in_seconds : ::Int32, "frequencyInSeconds", required: true

    # **Required.**
    # If Amazon Lex waits longer than this length of time for a response, it
    # will stop sending messages.
    member timeout_in_seconds : ::Int32, "timeoutInSeconds", required: true

    # Indicates that the user can interrupt the response by speaking while
    # the message is being played.
    member allow_interrupt : ::Bool, "allowInterrupt"

    define_shape_methods
  end

  class StopBotAnalyzerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The unique identifier of the analysis request to stop.
    member bot_analyzer_request_id : ::String, "botAnalyzerRequestId", ignore_serialize: true, required: true, http: {location: :label, wire: "botAnalyzerRequestId"}

    define_shape_methods
  end

  class StopBotAnalyzerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot.
    member bot_id : ::String, "botId"

    # The version of the bot.
    member bot_version : ::String, "botVersion"

    # The locale identifier of the bot locale.
    member locale_id : ::String, "localeId"

    # The updated status of the analysis. The status will be `Stopping` and
    # will eventually transition to `Stopped`.
    #
    # Valid Values: `Processing | Available | Failed | Stopping | Stopped`
    member bot_analyzer_status : (AWS::LexModelsV2::BotAnalyzerStatus | ::String), "botAnalyzerStatus", converter: AWS::LexModelsV2::Converters::BotAnalyzerStatus

    # The unique identifier of the analysis request.
    member bot_analyzer_request_id : ::String, "botAnalyzerRequestId"

    define_shape_methods
  end

  class StopBotRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot containing the bot recommendation to
    # be stopped.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot containing the bot recommendation.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the bot recommendation to
    # stop. The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html)
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The unique identifier of the bot recommendation to be stopped.
    member bot_recommendation_id : ::String, "botRecommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "botRecommendationId"}

    define_shape_methods
  end

  class StopBotRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot containing the bot recommendation
    # that is being stopped.
    member bot_id : ::String, "botId"

    # The version of the bot containing the recommendation that is being
    # stopped.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale of the bot response to stop.
    # The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html)
    member locale_id : ::String, "localeId"

    # The status of the bot recommendation. If the status is Failed, then
    # the reasons for the failure are listed in the failureReasons field.
    member bot_recommendation_status : (AWS::LexModelsV2::BotRecommendationStatus | ::String), "botRecommendationStatus", converter: AWS::LexModelsV2::Converters::BotRecommendationStatus

    # The unique identifier of the bot recommendation that is being stopped.
    member bot_recommendation_id : ::String, "botRecommendationId"

    define_shape_methods
  end

  # Specifications for the constituent sub slots and the expression for the
  # composite slot.
  class SubSlotSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The expression text for defining the constituent sub slots in the
    # composite slot using logical AND and OR operators.
    member expression : ::String, "expression"

    # Specifications for the constituent sub slots of a composite slot.
    member slot_specifications : ::Hash(::String, AWS::LexModelsV2::Specifications), "slotSpecifications"

    define_shape_methods
  end

  # Subslot type composition.
  class SubSlotTypeComposition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of a constituent sub slot inside a composite slot.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier assigned to a slot type. This refers to either a
    # built-in slot type or the unique slotTypeId of a custom slot type.
    member slot_type_id : ::String, "slotTypeId", required: true

    define_shape_methods
  end

  # Subslot elicitation settings.
  #
  # `DefaultValueSpecification` is a list of default values for a
  # constituent sub slot in a composite slot. Default values are used when
  # Amazon Lex hasn't determined a value for a slot. You can specify default
  # values from context variables, session attributes, and defined values.
  # This is similar to `DefaultValueSpecification` for slots.
  #
  # `PromptSpecification` is the prompt that Amazon Lex uses to elicit the
  # sub slot value from the user. This is similar to `PromptSpecification`
  # for slots.
  class SubSlotValueElicitationSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member prompt_specification : AWS::LexModelsV2::PromptSpecification, "promptSpecification", required: true

    member default_value_specification : AWS::LexModelsV2::SlotDefaultValueSpecification, "defaultValueSpecification"

    # If you know a specific pattern that users might respond to an Amazon
    # Lex request for a sub slot value, you can provide those utterances to
    # improve accuracy. This is optional. In most cases Amazon Lex is
    # capable of understanding user utterances. This is similar to
    # `SampleUtterances` for slots.
    member sample_utterances : ::Array(AWS::LexModelsV2::SampleUtterance), "sampleUtterances"

    member wait_and_continue_specification : AWS::LexModelsV2::WaitAndContinueSpecification, "waitAndContinueSpecification"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bot, bot alias, or bot channel
    # to tag.
    member resource_arn : ::String, "resourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceARN"}

    # **Required.**
    # A list of tag keys to add to the resource. If a tag key already
    # exists, the existing value is replaced with the new value.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestExecutionApiMode, TestExecutionApiMode,
    {Streaming, "Streaming", ""},
    {NonStreaming, "NonStreaming", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestExecutionModality, TestExecutionModality,
    {Text, "Text", ""},
    {Audio, "Audio", ""},
  )

  # Contains information about the method by which to filter the results of
  # the test execution.
  class TestExecutionResultFilterBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies which results to filter. See [Test result details">Test
    # results
    # details](https://docs.aws.amazon.com/lexv2/latest/dg/test-results-details-test-set.html)
    # for details about different types of results.
    member result_type_filter : (AWS::LexModelsV2::TestResultTypeFilter | ::String), "resultTypeFilter", converter: AWS::LexModelsV2::Converters::TestResultTypeFilter, required: true

    # Contains information about the method for filtering Conversation level
    # test results.
    member conversation_level_test_results_filter_by : AWS::LexModelsV2::ConversationLevelTestResultsFilterBy, "conversationLevelTestResultsFilterBy"

    define_shape_methods
  end

  # Contains the results of the test execution, grouped by type of results.
  # See [Test result details">Test results
  # details](https://docs.aws.amazon.com/lexv2/latest/dg/test-results-details-test-set.html)
  # for details about different types of results.
  class TestExecutionResultItems
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Overall results for the test execution, including the breakdown of
    # conversations and single-input utterances.
    member overall_test_results : AWS::LexModelsV2::OverallTestResults, "overallTestResults"

    # Results related to conversations in the test set, including metrics
    # about success and failure of conversations and intent and slot
    # failures.
    member conversation_level_test_results : AWS::LexModelsV2::ConversationLevelTestResults, "conversationLevelTestResults"

    # Intent recognition results aggregated by intent name. The aggregated
    # results contain success and failure rates of intent recognition,
    # speech transcriptions, and end-to-end conversations.
    member intent_classification_test_results : AWS::LexModelsV2::IntentClassificationTestResults, "intentClassificationTestResults"

    # Slot resolution results aggregated by intent and slot name. The
    # aggregated results contain success and failure rates of slot
    # resolution, speech transcriptions, and end-to-end conversations
    member intent_level_slot_resolution_test_results : AWS::LexModelsV2::IntentLevelSlotResolutionTestResults, "intentLevelSlotResolutionTestResults"

    # Results related to utterances in the test set.
    member utterance_level_test_results : AWS::LexModelsV2::UtteranceLevelTestResults, "utteranceLevelTestResults"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestExecutionSortAttribute, TestExecutionSortAttribute,
    {TestSetName, "TestSetName", ""},
    {CreationDateTime, "CreationDateTime", ""},
  )

  # Contains information about the method by which to sort the instances of
  # test executions you have carried out.
  class TestExecutionSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to sort the test set executions by the date and time
    # at which the test sets were created.
    member attribute : (AWS::LexModelsV2::TestExecutionSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::TestExecutionSortAttribute, required: true

    # **Required.**
    # Specifies whether to sort in ascending or descending order.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestExecutionStatus, TestExecutionStatus,
    {Pending, "Pending", ""},
    {Waiting, "Waiting", ""},
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Stopping, "Stopping", ""},
    {Stopped, "Stopped", ""},
  )

  # Summarizes metadata about the test execution.
  class TestExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the test execution.
    member test_execution_id : ::String, "testExecutionId"

    # The date and time at which the test execution was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time at which the test execution was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the test execution.
    member test_execution_status : (AWS::LexModelsV2::TestExecutionStatus | ::String), "testExecutionStatus", converter: AWS::LexModelsV2::Converters::TestExecutionStatus

    # The unique identifier of the test set used in the test execution.
    member test_set_id : ::String, "testSetId"

    # The name of the test set used in the test execution.
    member test_set_name : ::String, "testSetName"

    # Contains information about the bot used for the test execution..
    member target : AWS::LexModelsV2::TestExecutionTarget, "target"

    # Specifies whether the API mode for the test execution is streaming or
    # non-streaming.
    member api_mode : (AWS::LexModelsV2::TestExecutionApiMode | ::String), "apiMode", converter: AWS::LexModelsV2::Converters::TestExecutionApiMode

    # Specifies whether the data used for the test execution is written or
    # spoken.
    member test_execution_modality : (AWS::LexModelsV2::TestExecutionModality | ::String), "testExecutionModality", converter: AWS::LexModelsV2::Converters::TestExecutionModality

    define_shape_methods
  end

  # Contains information about the bot used for the test execution.
  class TestExecutionTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains information about the bot alias used for the test execution.
    member bot_alias_target : AWS::LexModelsV2::BotAliasTestExecutionTarget, "botAliasTarget"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestResultMatchStatus, TestResultMatchStatus,
    {Matched, "Matched", ""},
    {Mismatched, "Mismatched", ""},
    {ExecutionError, "ExecutionError", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestResultTypeFilter, TestResultTypeFilter,
    {OverallTestResults, "OverallTestResults", ""},
    {ConversationLevelTestResults, "ConversationLevelTestResults", ""},
    {IntentClassificationTestResults, "IntentClassificationTestResults", ""},
    {SlotResolutionTestResults, "SlotResolutionTestResults", ""},
    {UtteranceLevelResults, "UtteranceLevelResults", ""},
  )

  # Contains details about the errors in the test set discrepancy report
  class TestSetDiscrepancyErrors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about discrepancies found for intents between the
    # test set and the bot.
    member intent_discrepancies : ::Array(AWS::LexModelsV2::TestSetIntentDiscrepancyItem), "intentDiscrepancies", required: true

    # **Required.**
    # Contains information about discrepancies found for slots between the
    # test set and the bot.
    member slot_discrepancies : ::Array(AWS::LexModelsV2::TestSetSlotDiscrepancyItem), "slotDiscrepancies", required: true

    define_shape_methods
  end

  # Contains information about the bot alias used for the test set
  # discrepancy report.
  class TestSetDiscrepancyReportBotAliasTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the bot alias.
    member bot_id : ::String, "botId", required: true

    # **Required.**
    # The unique identifier for the bot associated with the bot alias.
    member bot_alias_id : ::String, "botAliasId", required: true

    # **Required.**
    # The unique identifier of the locale associated with the bot alias.
    member locale_id : ::String, "localeId", required: true

    define_shape_methods
  end

  # Contains information about the resource used for the test set
  # discrepancy report.
  class TestSetDiscrepancyReportResourceTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains information about the bot alias used as the resource for the
    # test set discrepancy report.
    member bot_alias_target : AWS::LexModelsV2::TestSetDiscrepancyReportBotAliasTarget, "botAliasTarget"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestSetDiscrepancyReportStatus, TestSetDiscrepancyReportStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  # Contains information about the test set that is exported.
  class TestSetExportSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the test set.
    member test_set_id : ::String, "testSetId", required: true

    define_shape_methods
  end

  # Contains information about the data source from which the test set is
  # generated.
  class TestSetGenerationDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains information about the bot from which the conversation logs
    # are sourced.
    member conversation_logs_data_source : AWS::LexModelsV2::ConversationLogsDataSource, "conversationLogsDataSource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestSetGenerationStatus, TestSetGenerationStatus,
    {Generating, "Generating", ""},
    {Ready, "Ready", ""},
    {Failed, "Failed", ""},
    {Pending, "Pending", ""},
  )

  # Contains information about the Amazon S3 location from which the test
  # set is imported.
  class TestSetImportInputLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket.
    member s3_bucket_name : ::String, "s3BucketName", required: true

    # **Required.**
    # The path inside the Amazon S3 bucket pointing to the test-set CSV
    # file.
    member s3_path : ::String, "s3Path", required: true

    define_shape_methods
  end

  # Contains information about the test set that is imported.
  class TestSetImportResourceSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the test set.
    member test_set_name : ::String, "testSetName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that has permission to
    # access the test set.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Contains information about the location that Amazon Lex uses to store
    # the test-set.
    member storage_location : AWS::LexModelsV2::TestSetStorageLocation, "storageLocation", required: true

    # **Required.**
    # Contains information about the input location from where test-set
    # should be imported.
    member import_input_location : AWS::LexModelsV2::TestSetImportInputLocation, "importInputLocation", required: true

    # **Required.**
    # Specifies whether the test-set being imported contains written or
    # spoken data.
    member modality : (AWS::LexModelsV2::TestSetModality | ::String), "modality", converter: AWS::LexModelsV2::Converters::TestSetModality, required: true

    # The description of the test set.
    member description : ::String, "description"

    # A list of tags to add to the test set. You can only add tags when you
    # import/generate a new test set. You can't use the `UpdateTestSet`
    # operation to update tags. To update tags, use the `TagResource`
    # operation.
    member test_set_tags : ::Hash(::String, ::String), "testSetTags"

    define_shape_methods
  end

  # Contains information about discrepancy in an intent information between
  # the test set and the bot.
  class TestSetIntentDiscrepancyItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the intent in the discrepancy report.
    member intent_name : ::String, "intentName", required: true

    # **Required.**
    # The error message for a discrepancy for an intent between the test set
    # and the bot.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestSetModality, TestSetModality,
    {Text, "Text", ""},
    {Audio, "Audio", ""},
  )

  # Contains information about discrepancy in a slot information between the
  # test set and the bot.
  class TestSetSlotDiscrepancyItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the intent associated with the slot in the discrepancy
    # report.
    member intent_name : ::String, "intentName", required: true

    # **Required.**
    # The name of the slot in the discrepancy report.
    member slot_name : ::String, "slotName", required: true

    # **Required.**
    # The error message for a discrepancy for an intent between the test set
    # and the bot.
    member error_message : ::String, "errorMessage", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestSetSortAttribute, TestSetSortAttribute,
    {TestSetName, "TestSetName", ""},
    {LastUpdatedDateTime, "LastUpdatedDateTime", ""},
  )

  # Contains information about the methods by which to sort the test set.
  class TestSetSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to sort the test sets by name or by the time they
    # were last updated.
    member attribute : (AWS::LexModelsV2::TestSetSortAttribute | ::String), "attribute", converter: AWS::LexModelsV2::Converters::TestSetSortAttribute, required: true

    # **Required.**
    # Specifies whether to sort in ascending or descending order.
    member order : (AWS::LexModelsV2::SortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::SortOrder, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TestSetStatus, TestSetStatus,
    {Importing, "Importing", ""},
    {PendingAnnotation, "PendingAnnotation", ""},
    {Deleting, "Deleting", ""},
    {ValidationError, "ValidationError", ""},
    {Ready, "Ready", ""},
  )

  # Contains information about the location in which the test set is stored.
  class TestSetStorageLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amazon S3 bucket in which the test set is stored.
    member s3_bucket_name : ::String, "s3BucketName", required: true

    # **Required.**
    # The path inside the Amazon S3 bucket where the test set is stored.
    member s3_path : ::String, "s3Path", required: true

    # The Amazon Resource Name (ARN) of an Amazon Web Services Key
    # Management Service (KMS) key for encrypting the test set.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # Contains summary information about the test set.
  class TestSetSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the test set.
    member test_set_id : ::String, "testSetId"

    # The name of the test set.
    member test_set_name : ::String, "testSetName"

    # The description of the test set.
    member description : ::String, "description"

    # Specifies whether the test set contains written or spoken data.
    member modality : (AWS::LexModelsV2::TestSetModality | ::String), "modality", converter: AWS::LexModelsV2::Converters::TestSetModality

    # The status of the test set.
    member status : (AWS::LexModelsV2::TestSetStatus | ::String), "status", converter: AWS::LexModelsV2::Converters::TestSetStatus

    # The Amazon Resource Name (ARN) of an IAM role that has permission to
    # access the test set.
    member role_arn : ::String, "roleArn"

    # The number of turns in the test set.
    member num_turns : ::Int32, "numTurns"

    # Contains information about the location at which the test set is
    # stored.
    member storage_location : AWS::LexModelsV2::TestSetStorageLocation, "storageLocation"

    # The date and time at which the test set was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time at which the test set was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains information about a turn in a test set.
  class TestSetTurnRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The record number associated with the turn.
    member record_number : ::Int64, "recordNumber", required: true

    # **Required.**
    # Contains information about the agent or user turn depending upon type
    # of turn.
    member turn_specification : AWS::LexModelsV2::TurnSpecification, "turnSpecification", required: true

    # The unique identifier for the conversation associated with the turn.
    member conversation_id : ::String, "conversationId"

    # The number of turns that has elapsed up to that turn.
    member turn_number : ::Int32, "turnNumber"

    define_shape_methods
  end

  # Contains information about the results of the analysis of a turn in the
  # test set.
  class TestSetTurnResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the agent messages in the turn.
    member agent : AWS::LexModelsV2::AgentTurnResult, "agent"

    # Contains information about the user messages in the turn.
    member user : AWS::LexModelsV2::UserTurnResult, "user"

    define_shape_methods
  end

  # Specifies the text input specifications.
  class TextInputSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Time for which a bot waits before re-prompting a customer for text
    # input.
    member start_timeout_ms : ::Int32, "startTimeoutMs", required: true

    define_shape_methods
  end

  # Defines the Amazon CloudWatch Logs destination log group for
  # conversation text logs.
  class TextLogDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Defines the Amazon CloudWatch Logs log group where text and metadata
    # logs are delivered.
    member cloud_watch : AWS::LexModelsV2::CloudWatchLogGroupLogDestination, "cloudWatch", required: true

    define_shape_methods
  end

  # Defines settings to enable text conversation logs.
  class TextLogSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Determines whether conversation logs should be stored for an alias.
    member enabled : ::Bool, "enabled", default: false, required: true

    # **Required.**
    member destination : AWS::LexModelsV2::TextLogDestination, "destination", required: true

    # The option to enable selective conversation log capture for text.
    member selective_logging_enabled : ::Bool, "selectiveLoggingEnabled"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of seconds after which the user can invoke the API again.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request rate is too high. Reduce the frequency of requests.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TimeDimension, TimeDimension,
    {Hours, "Hours", ""},
    {Days, "Days", ""},
    {Weeks, "Weeks", ""},
  )

  # The object representing the filter that Amazon Lex will use to select
  # the appropriate transcript.
  class TranscriptFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The object representing the filter that Amazon Lex will use to select
    # the appropriate transcript when the transcript format is the Amazon
    # Lex format.
    member lex_transcript_filter : AWS::LexModelsV2::LexTranscriptFilter, "lexTranscriptFilter"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::TranscriptFormat, TranscriptFormat,
    {Lex, "Lex", ""},
  )

  # Indicates the setting of the location where the transcript is stored.
  class TranscriptSourceSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates the setting of the Amazon S3 bucket where the transcript is
    # stored.
    member s3_bucket_transcript_source : AWS::LexModelsV2::S3BucketTranscriptSource, "s3BucketTranscriptSource"

    define_shape_methods
  end

  # Contains information about the messages in the turn.
  class TurnSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains information about the agent messages in the turn.
    member agent_turn : AWS::LexModelsV2::AgentTurnSpecification, "agentTurn"

    # Contains information about the user messages in the turn.
    member user_turn : AWS::LexModelsV2::UserTurnSpecification, "userTurn"

    define_shape_methods
  end

  # Unified configuration settings that combine speech recognition and
  # synthesis capabilities.
  class UnifiedSpeechSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The foundation model configuration to use for unified speech
    # processing capabilities.
    member speech_foundation_model : AWS::LexModelsV2::SpeechFoundationModel, "speechFoundationModel", required: true

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove the tags
    # from.
    member resource_arn : ::String, "resourceARN", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceARN"}

    # **Required.**
    # A list of tag keys to remove from the resource. If a tag key does not
    # exist on the resource, it is ignored.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateBotAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot alias.
    member bot_alias_id : ::String, "botAliasId", ignore_serialize: true, required: true, http: {location: :label, wire: "botAliasId"}

    # **Required.**
    # The new name to assign to the bot alias.
    member bot_alias_name : ::String, "botAliasName", required: true

    # The new description to assign to the bot alias.
    member description : ::String, "description"

    # The new bot version to assign to the bot alias.
    member bot_version : ::String, "botVersion"

    # The new Lambda functions to use in each locale for the bot alias.
    member bot_alias_locale_settings : ::Hash(::String, AWS::LexModelsV2::BotAliasLocaleSettings), "botAliasLocaleSettings"

    # The new settings for storing conversation logs in Amazon CloudWatch
    # Logs and Amazon S3 buckets.
    member conversation_log_settings : AWS::LexModelsV2::ConversationLogSettings, "conversationLogSettings"

    member sentiment_analysis_settings : AWS::LexModelsV2::SentimentAnalysisSettings, "sentimentAnalysisSettings"

    # **Required.**
    # The identifier of the bot with the updated alias.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    define_shape_methods
  end

  class UpdateBotAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the updated bot alias.
    member bot_alias_id : ::String, "botAliasId"

    # The updated name of the bot alias.
    member bot_alias_name : ::String, "botAliasName"

    # The updated description of the bot alias.
    member description : ::String, "description"

    # The updated version of the bot that the alias points to.
    member bot_version : ::String, "botVersion"

    # The updated Lambda functions to use in each locale for the bot alias.
    member bot_alias_locale_settings : ::Hash(::String, AWS::LexModelsV2::BotAliasLocaleSettings), "botAliasLocaleSettings"

    # The updated settings for storing conversation logs in Amazon
    # CloudWatch Logs and Amazon S3 buckets.
    member conversation_log_settings : AWS::LexModelsV2::ConversationLogSettings, "conversationLogSettings"

    member sentiment_analysis_settings : AWS::LexModelsV2::SentimentAnalysisSettings, "sentimentAnalysisSettings"

    # The current status of the bot alias. When the status is `Available`
    # the alias is ready for use.
    member bot_alias_status : (AWS::LexModelsV2::BotAliasStatus | ::String), "botAliasStatus", converter: AWS::LexModelsV2::Converters::BotAliasStatus

    # The identifier of the bot with the updated alias.
    member bot_id : ::String, "botId"

    # A timestamp of the date and time that the bot was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the bot was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateBotLocaleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot that contains the locale.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot that contains the locale to be updated. The
    # version can only be the `DRAFT` version.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale to update. The string must
    # match one of the supported locales. For more information, see
    # [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # The new description of the locale.
    member description : ::String, "description"

    # **Required.**
    # The new confidence threshold where Amazon Lex inserts the
    # `AMAZON.FallbackIntent` and `AMAZON.KendraSearchIntent` intents in the
    # list of possible intents for an utterance.
    member nlu_intent_confidence_threshold : ::Float64, "nluIntentConfidenceThreshold", converter: AWS::JSON::Float64Converter, required: true

    # The new Amazon Polly voice Amazon Lex should use for voice interaction
    # with the user.
    member voice_settings : AWS::LexModelsV2::VoiceSettings, "voiceSettings"

    # Updated unified speech settings to apply to the bot locale.
    member unified_speech_settings : AWS::LexModelsV2::UnifiedSpeechSettings, "unifiedSpeechSettings"

    # Updated audio filler settings to apply to the bot locale. When
    # enabled, requires `unifiedSpeechSettings` (speech-to-speech) to be
    # configured on the bot locale.
    member audio_filler_settings : AWS::LexModelsV2::AudioFillerSettings, "audioFillerSettings"

    # Updated speech-to-text settings to apply to the bot locale.
    member speech_recognition_settings : AWS::LexModelsV2::SpeechRecognitionSettings, "speechRecognitionSettings"

    # Contains settings for generative AI features powered by Amazon Bedrock
    # for your bot locale. Use this object to turn generative AI features on
    # and off. Pricing may differ if you turn a feature on. For more
    # information, see LINK.
    member generative_ai_settings : AWS::LexModelsV2::GenerativeAISettings, "generativeAISettings"

    # The new sensitivity level for voice activity detection (VAD) in the
    # bot locale. This setting helps optimize speech recognition accuracy by
    # adjusting how the system responds to background noise during voice
    # interactions.
    member speech_detection_sensitivity : (AWS::LexModelsV2::SpeechDetectionSensitivity | ::String), "speechDetectionSensitivity", converter: AWS::LexModelsV2::Converters::SpeechDetectionSensitivity

    # The updated speaker diarization settings to apply to the bot locale.
    # If you omit this field, Amazon Lex keeps the setting currently stored
    # on the bot locale. To turn speaker diarization off, set `enabled` to
    # `false` explicitly.
    member speaker_diarization_settings : AWS::LexModelsV2::SpeakerDiarizationSettings, "speakerDiarizationSettings"

    define_shape_methods
  end

  class UpdateBotLocaleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the bot that contains the updated locale.
    member bot_id : ::String, "botId"

    # The version of the bot that contains the updated locale.
    member bot_version : ::String, "botVersion"

    # The language and locale of the updated bot locale.
    member locale_id : ::String, "localeId"

    # The updated locale name for the locale.
    member locale_name : ::String, "localeName"

    # The updated description of the locale.
    member description : ::String, "description"

    # The updated confidence threshold for inserting the
    # `AMAZON.FallbackIntent` and `AMAZON.KendraSearchIntent` intents in the
    # list of possible intents for an utterance.
    member nlu_intent_confidence_threshold : ::Float64, "nluIntentConfidenceThreshold", converter: AWS::JSON::Float64Converter

    # The updated Amazon Polly voice to use for voice interaction with the
    # user.
    member voice_settings : AWS::LexModelsV2::VoiceSettings, "voiceSettings"

    # The updated unified speech settings for the bot locale.
    member unified_speech_settings : AWS::LexModelsV2::UnifiedSpeechSettings, "unifiedSpeechSettings"

    # The updated audio filler settings for the bot locale.
    member audio_filler_settings : AWS::LexModelsV2::AudioFillerSettings, "audioFillerSettings"

    # The updated speech-to-text settings for the bot locale.
    member speech_recognition_settings : AWS::LexModelsV2::SpeechRecognitionSettings, "speechRecognitionSettings"

    # The current status of the locale. When the bot status is `Built` the
    # locale is ready for use.
    member bot_locale_status : (AWS::LexModelsV2::BotLocaleStatus | ::String), "botLocaleStatus", converter: AWS::LexModelsV2::Converters::BotLocaleStatus

    # If the `botLocaleStatus` is `Failed`, the `failureReasons` field lists
    # the errors that occurred while building the bot.
    member failure_reasons : ::Array(::String), "failureReasons"

    # A timestamp of the date and time that the locale was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the locale was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Recommended actions to take to resolve an error in the
    # `failureReasons` field.
    member recommended_actions : ::Array(::String), "recommendedActions"

    # Contains settings for generative AI features powered by Amazon Bedrock
    # for your bot locale.
    member generative_ai_settings : AWS::LexModelsV2::GenerativeAISettings, "generativeAISettings"

    # The updated sensitivity level for voice activity detection (VAD) in
    # the bot locale.
    member speech_detection_sensitivity : (AWS::LexModelsV2::SpeechDetectionSensitivity | ::String), "speechDetectionSensitivity", converter: AWS::LexModelsV2::Converters::SpeechDetectionSensitivity

    # The updated speaker diarization settings for the bot locale.
    member speaker_diarization_settings : AWS::LexModelsV2::SpeakerDiarizationSettings, "speakerDiarizationSettings"

    define_shape_methods
  end

  class UpdateBotRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot containing the bot recommendation to
    # be updated.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot containing the bot recommendation to be
    # updated.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale of the bot recommendation to
    # update. The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html)
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The unique identifier of the bot recommendation to be updated.
    member bot_recommendation_id : ::String, "botRecommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "botRecommendationId"}

    # **Required.**
    # The object representing the passwords that will be used to encrypt the
    # data related to the bot recommendation results, as well as the KMS key
    # ARN used to encrypt the associated metadata.
    member encryption_setting : AWS::LexModelsV2::EncryptionSetting, "encryptionSetting", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", bot_version="
      @bot_version.inspect(io)
      io << ", locale_id="
      @locale_id.inspect(io)
      io << ", bot_recommendation_id="
      @bot_recommendation_id.inspect(io)
      io << ", encryption_setting="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateBotRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot containing the bot recommendation
    # that has been updated.
    member bot_id : ::String, "botId"

    # The version of the bot containing the bot recommendation that has been
    # updated.
    member bot_version : ::String, "botVersion"

    # The identifier of the language and locale of the bot recommendation to
    # update. The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html)
    member locale_id : ::String, "localeId"

    # The status of the bot recommendation.
    #
    # If the status is Failed, then the reasons for the failure are listed
    # in the failureReasons field.
    member bot_recommendation_status : (AWS::LexModelsV2::BotRecommendationStatus | ::String), "botRecommendationStatus", converter: AWS::LexModelsV2::Converters::BotRecommendationStatus

    # The unique identifier of the bot recommendation to be updated.
    member bot_recommendation_id : ::String, "botRecommendationId"

    # A timestamp of the date and time that the bot recommendation was
    # created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the bot recommendation was last
    # updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The object representing the Amazon S3 bucket containing the
    # transcript, as well as the associated metadata.
    member transcript_source_setting : AWS::LexModelsV2::TranscriptSourceSetting, "transcriptSourceSetting"

    # The object representing the passwords that were used to encrypt the
    # data related to the bot recommendation results, as well as the KMS key
    # ARN used to encrypt the associated metadata.
    member encryption_setting : AWS::LexModelsV2::EncryptionSetting, "encryptionSetting"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bot_id="
      @bot_id.inspect(io)
      io << ", bot_version="
      @bot_version.inspect(io)
      io << ", locale_id="
      @locale_id.inspect(io)
      io << ", bot_recommendation_status="
      @bot_recommendation_status.inspect(io)
      io << ", bot_recommendation_id="
      @bot_recommendation_id.inspect(io)
      io << ", creation_date_time="
      @creation_date_time.inspect(io)
      io << ", last_updated_date_time="
      @last_updated_date_time.inspect(io)
      io << ", transcript_source_setting="
      @transcript_source_setting.inspect(io)
      io << ", encryption_setting="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateBotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the bot to update. This identifier is
    # returned by the
    # [CreateBot](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_CreateBot.html)
    # operation.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The new name of the bot. The name must be unique in the account that
    # creates the bot.
    member bot_name : ::String, "botName", required: true

    # A description of the bot.
    member description : ::String, "description"

    # **Required.**
    # The Amazon Resource Name (ARN) of an IAM role that has permissions to
    # access the bot.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Provides information on additional privacy protections Amazon Lex
    # should use with the bot's data.
    member data_privacy : AWS::LexModelsV2::DataPrivacy, "dataPrivacy", required: true

    # **Required.**
    # The time, in seconds, that Amazon Lex should keep information about a
    # user's conversation with the bot.
    #
    # A user interaction remains active for the amount of time specified. If
    # no conversation occurs during this time, the session expires and
    # Amazon Lex deletes any data provided before the timeout.
    #
    # You can specify between 60 (1 minute) and 86,400 (24 hours) seconds.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds", required: true

    # The type of the bot to be updated.
    member bot_type : (AWS::LexModelsV2::BotType | ::String), "botType", converter: AWS::LexModelsV2::Converters::BotType

    # The list of bot members in the network associated with the update
    # action.
    member bot_members : ::Array(AWS::LexModelsV2::BotMember), "botMembers"

    # Allows you to modify how Amazon Lex logs errors during bot
    # interactions, including destinations for error logs and the types of
    # errors to be captured.
    member error_log_settings : AWS::LexModelsV2::ErrorLogSettings, "errorLogSettings"

    define_shape_methods
  end

  class UpdateBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the bot that was updated.
    member bot_id : ::String, "botId"

    # The name of the bot after the update.
    member bot_name : ::String, "botName"

    # The description of the bot after the update.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the IAM role used by the bot after
    # the update.
    member role_arn : ::String, "roleArn"

    # The data privacy settings for the bot after the update.
    member data_privacy : AWS::LexModelsV2::DataPrivacy, "dataPrivacy"

    # The session timeout, in seconds, for the bot after the update.
    member idle_session_ttl_in_seconds : ::Int32, "idleSessionTTLInSeconds"

    # Shows the current status of the bot. The bot is first in the
    # `Creating` status. Once the bot is read for use, it changes to the
    # `Available` status. After the bot is created, you can use the `DRAFT`
    # version of the bot.
    member bot_status : (AWS::LexModelsV2::BotStatus | ::String), "botStatus", converter: AWS::LexModelsV2::Converters::BotStatus

    # A timestamp of the date and time that the bot was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the bot was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of the bot that was updated.
    member bot_type : (AWS::LexModelsV2::BotType | ::String), "botType", converter: AWS::LexModelsV2::Converters::BotType

    # The list of bot members in the network that was updated.
    member bot_members : ::Array(AWS::LexModelsV2::BotMember), "botMembers"

    # Settings for managing error logs within the response of an update bot
    # operation.
    member error_log_settings : AWS::LexModelsV2::ErrorLogSettings, "errorLogSettings"

    define_shape_methods
  end

  class UpdateExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier Amazon Lex assigned to the export.
    member export_id : ::String, "exportId", ignore_serialize: true, required: true, http: {location: :label, wire: "exportId"}

    # The new password to use to encrypt the export zip archive.
    member file_password : ::String, "filePassword"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " export_id="
      @export_id.inspect(io)
      io << ", file_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier Amazon Lex assigned to the export.
    member export_id : ::String, "exportId"

    # A description of the type of resource that was exported, either a bot
    # or a bot locale.
    member resource_specification : AWS::LexModelsV2::ExportResourceSpecification, "resourceSpecification"

    # The file format used for the files that define the resource. The `TSV`
    # format is required to export a custom vocabulary only; otherwise use
    # `LexJson` format.
    member file_format : (AWS::LexModelsV2::ImportExportFileFormat | ::String), "fileFormat", converter: AWS::LexModelsV2::Converters::ImportExportFileFormat

    # The status of the export. When the status is `Completed` the export
    # archive is available for download.
    member export_status : (AWS::LexModelsV2::ExportStatus | ::String), "exportStatus", converter: AWS::LexModelsV2::Converters::ExportStatus

    # The date and time that the export was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the export was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateIntentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the intent to update.
    member intent_id : ::String, "intentId", ignore_serialize: true, required: true, http: {location: :label, wire: "intentId"}

    # **Required.**
    # The new name for the intent.
    member intent_name : ::String, "intentName", required: true

    # The new display name for the intent.
    member intent_display_name : ::String, "intentDisplayName"

    # The new description of the intent.
    member description : ::String, "description"

    # The signature of the new built-in intent to use as the parent of this
    # intent.
    member parent_intent_signature : ::String, "parentIntentSignature"

    # New utterances used to invoke the intent.
    member sample_utterances : ::Array(AWS::LexModelsV2::SampleUtterance), "sampleUtterances"

    # The new Lambda function to use between each turn of the conversation
    # with the bot.
    member dialog_code_hook : AWS::LexModelsV2::DialogCodeHookSettings, "dialogCodeHook"

    # The new Lambda function to call when all of the intents required slots
    # are provided and the intent is ready for fulfillment.
    member fulfillment_code_hook : AWS::LexModelsV2::FulfillmentCodeHookSettings, "fulfillmentCodeHook"

    # A new list of slots and their priorities that are contained by the
    # intent.
    member slot_priorities : ::Array(AWS::LexModelsV2::SlotPriority), "slotPriorities"

    # New prompts that Amazon Lex sends to the user to confirm the
    # completion of an intent.
    member intent_confirmation_setting : AWS::LexModelsV2::IntentConfirmationSetting, "intentConfirmationSetting"

    # The new response that Amazon Lex sends the user when the intent is
    # closed.
    member intent_closing_setting : AWS::LexModelsV2::IntentClosingSetting, "intentClosingSetting"

    # A new list of contexts that must be active in order for Amazon Lex to
    # consider the intent.
    member input_contexts : ::Array(AWS::LexModelsV2::InputContext), "inputContexts"

    # A new list of contexts that Amazon Lex activates when the intent is
    # fulfilled.
    member output_contexts : ::Array(AWS::LexModelsV2::OutputContext), "outputContexts"

    # New configuration settings for connecting to an Amazon Kendra index.
    member kendra_configuration : AWS::LexModelsV2::KendraConfiguration, "kendraConfiguration"

    # **Required.**
    # The identifier of the bot that contains the intent.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot that contains the intent. Must be `DRAFT`.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale where this intent is used.
    # The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # Configuration settings for a response sent to the user before Amazon
    # Lex starts eliciting slots.
    member initial_response_setting : AWS::LexModelsV2::InitialResponseSetting, "initialResponseSetting"

    # Specifies the configuration of the built-in `Amazon.QnAIntent`. The
    # `AMAZON.QnAIntent` intent is called when Amazon Lex V2 can't determine
    # another intent to invoke. If you specify this field, you can't specify
    # the `kendraConfiguration` field.
    member qn_a_intent_configuration : AWS::LexModelsV2::QnAIntentConfiguration, "qnAIntentConfiguration"

    # Qinconnect intent configuration details for the update intent request.
    member q_in_connect_intent_configuration : AWS::LexModelsV2::QInConnectIntentConfiguration, "qInConnectIntentConfiguration"

    define_shape_methods
  end

  class UpdateIntentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the intent that was updated.
    member intent_id : ::String, "intentId"

    # The updated name of the intent.
    member intent_name : ::String, "intentName"

    # The updated display name of the intent.
    member intent_display_name : ::String, "intentDisplayName"

    # The updated description of the intent.
    member description : ::String, "description"

    # The updated built-in intent that is the parent of this intent.
    member parent_intent_signature : ::String, "parentIntentSignature"

    # The updated list of sample utterances for the intent.
    member sample_utterances : ::Array(AWS::LexModelsV2::SampleUtterance), "sampleUtterances"

    # The updated Lambda function called during each turn of the
    # conversation with the user.
    member dialog_code_hook : AWS::LexModelsV2::DialogCodeHookSettings, "dialogCodeHook"

    # The updated Lambda function called when the intent is ready for
    # fulfillment.
    member fulfillment_code_hook : AWS::LexModelsV2::FulfillmentCodeHookSettings, "fulfillmentCodeHook"

    # The updated list of slots and their priorities that are elicited from
    # the user for the intent.
    member slot_priorities : ::Array(AWS::LexModelsV2::SlotPriority), "slotPriorities"

    # The updated prompts that Amazon Lex sends to the user to confirm the
    # completion of an intent.
    member intent_confirmation_setting : AWS::LexModelsV2::IntentConfirmationSetting, "intentConfirmationSetting"

    # The updated response that Amazon Lex sends the user when the intent is
    # closed.
    member intent_closing_setting : AWS::LexModelsV2::IntentClosingSetting, "intentClosingSetting"

    # The updated list of contexts that must be active for the intent to be
    # considered by Amazon Lex.
    member input_contexts : ::Array(AWS::LexModelsV2::InputContext), "inputContexts"

    # The updated list of contexts that Amazon Lex activates when the intent
    # is fulfilled.
    member output_contexts : ::Array(AWS::LexModelsV2::OutputContext), "outputContexts"

    # The updated configuration for connecting to an Amazon Kendra index
    # with the `AMAZON.KendraSearchIntent` intent.
    member kendra_configuration : AWS::LexModelsV2::KendraConfiguration, "kendraConfiguration"

    # The identifier of the bot that contains the intent.
    member bot_id : ::String, "botId"

    # The version of the bot that contains the intent. Will always be
    # `DRAFT`.
    member bot_version : ::String, "botVersion"

    # The updated language and locale of the intent.
    member locale_id : ::String, "localeId"

    # A timestamp of when the intent was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the last time that the intent was modified.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Configuration settings for a response sent to the user before Amazon
    # Lex starts eliciting slots.
    member initial_response_setting : AWS::LexModelsV2::InitialResponseSetting, "initialResponseSetting"

    # Details about the configuration of the built-in `Amazon.QnAIntent`.
    member qn_a_intent_configuration : AWS::LexModelsV2::QnAIntentConfiguration, "qnAIntentConfiguration"

    # Qinconnect intent configuration details for the update intent
    # response.
    member q_in_connect_intent_configuration : AWS::LexModelsV2::QInConnectIntentConfiguration, "qInConnectIntentConfiguration"

    define_shape_methods
  end

  class UpdateResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy is attached to.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # A resource policy to add to the resource. The policy is a JSON
    # structure that contains one or more statements that define the policy.
    # The policy must follow the IAM syntax. For more information about the
    # contents of a JSON policy document, see [IAM JSON policy
    # reference](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies.html).
    #
    # If the policy isn't valid, Amazon Lex returns a validation exception.
    member policy : ::String, "policy", required: true

    # The identifier of the revision of the policy to update. If this
    # revision ID doesn't match the current revision ID, Amazon Lex throws
    # an exception.
    #
    # If you don't specify a revision, Amazon Lex overwrites the contents of
    # the policy with the new values.
    member expected_revision_id : ::String, "expectedRevisionId", ignore_serialize: true, http: {location: :query, wire: "expectedRevisionId"}

    define_shape_methods
  end

  class UpdateResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the bot or bot alias that the
    # resource policy is attached to.
    member resource_arn : ::String, "resourceArn"

    # The current revision of the resource policy. Use the revision ID to
    # make sure that you are updating the most current version of a resource
    # policy when you add a policy statement to a resource, delete a
    # resource, or update a resource.
    member revision_id : ::String, "revisionId"

    define_shape_methods
  end

  class UpdateSlotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the slot to update.
    member slot_id : ::String, "slotId", ignore_serialize: true, required: true, http: {location: :label, wire: "slotId"}

    # **Required.**
    # The new name for the slot.
    member slot_name : ::String, "slotName", required: true

    # The new description for the slot.
    member description : ::String, "description"

    # The unique identifier of the new slot type to associate with this
    # slot.
    member slot_type_id : ::String, "slotTypeId"

    # **Required.**
    # A new set of prompts that Amazon Lex sends to the user to elicit a
    # response the provides a value for the slot.
    member value_elicitation_setting : AWS::LexModelsV2::SlotValueElicitationSetting, "valueElicitationSetting", required: true

    # New settings that determine how slot values are formatted in Amazon
    # CloudWatch logs.
    member obfuscation_setting : AWS::LexModelsV2::ObfuscationSetting, "obfuscationSetting"

    # **Required.**
    # The unique identifier of the bot that contains the slot.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot that contains the slot. Must always be `DRAFT`.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale that contains the slot. The
    # string must match one of the supported locales. For more information,
    # see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    # **Required.**
    # The identifier of the intent that contains the slot.
    member intent_id : ::String, "intentId", ignore_serialize: true, required: true, http: {location: :label, wire: "intentId"}

    # Determines whether the slot accepts multiple values in one response.
    # Multiple value slots are only available in the en-US locale. If you
    # set this value to `true` in any other locale, Amazon Lex throws a
    # `ValidationException`.
    #
    # If the `multipleValuesSetting` is not set, the default value is
    # `false`.
    member multiple_values_setting : AWS::LexModelsV2::MultipleValuesSetting, "multipleValuesSetting"

    # Specifications for the constituent sub slots and the expression for
    # the composite slot.
    member sub_slot_setting : AWS::LexModelsV2::SubSlotSetting, "subSlotSetting"

    define_shape_methods
  end

  class UpdateSlotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the slot that was updated.
    member slot_id : ::String, "slotId"

    # The updated name of the slot.
    member slot_name : ::String, "slotName"

    # The updated description of the bot.
    member description : ::String, "description"

    # The updated identifier of the slot type that provides values for the
    # slot.
    member slot_type_id : ::String, "slotTypeId"

    # The updated prompts that Amazon Lex sends to the user to elicit a
    # response that provides a value for the slot.
    member value_elicitation_setting : AWS::LexModelsV2::SlotValueElicitationSetting, "valueElicitationSetting"

    # The updated setting that determines whether the slot value is
    # obfuscated in the Amazon CloudWatch logs.
    member obfuscation_setting : AWS::LexModelsV2::ObfuscationSetting, "obfuscationSetting"

    # The identifier of the bot that contains the slot.
    member bot_id : ::String, "botId"

    # The version of the bot that contains the slot. Will always be `DRAFT`.
    member bot_version : ::String, "botVersion"

    # The locale that contains the slot.
    member locale_id : ::String, "localeId"

    # The intent that contains the slot.
    member intent_id : ::String, "intentId"

    # The timestamp of the date and time that the slot was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the date and time that the slot was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the slot accepts multiple values in one response.
    member multiple_values_setting : AWS::LexModelsV2::MultipleValuesSetting, "multipleValuesSetting"

    # Specifications for the constituent sub slots and the expression for
    # the composite slot.
    member sub_slot_setting : AWS::LexModelsV2::SubSlotSetting, "subSlotSetting"

    define_shape_methods
  end

  class UpdateSlotTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the slot type to update.
    member slot_type_id : ::String, "slotTypeId", ignore_serialize: true, required: true, http: {location: :label, wire: "slotTypeId"}

    # **Required.**
    # The new name of the slot type.
    member slot_type_name : ::String, "slotTypeName", required: true

    # The new description of the slot type.
    member description : ::String, "description"

    # A new list of values and their optional synonyms that define the
    # values that the slot type can take.
    member slot_type_values : ::Array(AWS::LexModelsV2::SlotTypeValue), "slotTypeValues"

    # The strategy that Amazon Lex should use when deciding on a value from
    # the list of slot type values.
    member value_selection_setting : AWS::LexModelsV2::SlotValueSelectionSetting, "valueSelectionSetting"

    # The new built-in slot type that should be used as the parent of this
    # slot type.
    member parent_slot_type_signature : ::String, "parentSlotTypeSignature"

    # **Required.**
    # The identifier of the bot that contains the slot type.
    member bot_id : ::String, "botId", ignore_serialize: true, required: true, http: {location: :label, wire: "botId"}

    # **Required.**
    # The version of the bot that contains the slot type. Must be `DRAFT`.
    member bot_version : ::String, "botVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "botVersion"}

    # **Required.**
    # The identifier of the language and locale that contains the slot type.
    # The string must match one of the supported locales. For more
    # information, see [Supported
    # languages](https://docs.aws.amazon.com/lexv2/latest/dg/how-languages.html).
    member locale_id : ::String, "localeId", ignore_serialize: true, required: true, http: {location: :label, wire: "localeId"}

    member external_source_setting : AWS::LexModelsV2::ExternalSourceSetting, "externalSourceSetting"

    # Specifications for a composite slot type.
    member composite_slot_type_setting : AWS::LexModelsV2::CompositeSlotTypeSetting, "compositeSlotTypeSetting"

    define_shape_methods
  end

  class UpdateSlotTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the updated slot type.
    member slot_type_id : ::String, "slotTypeId"

    # The updated name of the slot type.
    member slot_type_name : ::String, "slotTypeName"

    # The updated description of the slot type.
    member description : ::String, "description"

    # The updated values that the slot type provides.
    member slot_type_values : ::Array(AWS::LexModelsV2::SlotTypeValue), "slotTypeValues"

    # The updated strategy that Amazon Lex uses to determine which value to
    # select from the slot type.
    member value_selection_setting : AWS::LexModelsV2::SlotValueSelectionSetting, "valueSelectionSetting"

    # The updated signature of the built-in slot type that is the parent of
    # this slot type.
    member parent_slot_type_signature : ::String, "parentSlotTypeSignature"

    # The identifier of the bot that contains the slot type.
    member bot_id : ::String, "botId"

    # The version of the bot that contains the slot type. This is always
    # `DRAFT`.
    member bot_version : ::String, "botVersion"

    # The language and locale of the updated slot type.
    member locale_id : ::String, "localeId"

    # The timestamp of the date and time that the slot type was created.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # A timestamp of the date and time that the slot type was last updated.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    member external_source_setting : AWS::LexModelsV2::ExternalSourceSetting, "externalSourceSetting"

    # Specifications for a composite slot type.
    member composite_slot_type_setting : AWS::LexModelsV2::CompositeSlotTypeSetting, "compositeSlotTypeSetting"

    define_shape_methods
  end

  class UpdateTestSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The test set Id for which update test operation to be performed.
    member test_set_id : ::String, "testSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "testSetId"}

    # **Required.**
    # The new test set name.
    member test_set_name : ::String, "testSetName", required: true

    # The new test set description.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateTestSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The test set Id for which update test operation to be performed.
    member test_set_id : ::String, "testSetId"

    # The test set name for the updated test set.
    member test_set_name : ::String, "testSetName"

    # The test set description for the updated test set.
    member description : ::String, "description"

    # Indicates whether audio or text is used for the updated test set.
    member modality : (AWS::LexModelsV2::TestSetModality | ::String), "modality", converter: AWS::LexModelsV2::Converters::TestSetModality

    # The status for the updated test set.
    member status : (AWS::LexModelsV2::TestSetStatus | ::String), "status", converter: AWS::LexModelsV2::Converters::TestSetStatus

    # The roleARN used for any operation in the test set to access resources
    # in the Amazon Web Services account.
    member role_arn : ::String, "roleArn"

    # The number of conversation turns from the updated test set.
    member num_turns : ::Int32, "numTurns"

    # The Amazon S3 storage location for the updated test set.
    member storage_location : AWS::LexModelsV2::TestSetStorageLocation, "storageLocation"

    # The creation date and time for the updated test set.
    member creation_date_time : ::Time, "creationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time of the last update for the updated test set.
    member last_updated_date_time : ::Time, "lastUpdatedDateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains information about the user messages in the turn in the input.
  class UserTurnInputSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The utterance input in the user turn.
    member utterance_input : AWS::LexModelsV2::UtteranceInputSpecification, "utteranceInput", required: true

    # Request attributes of the user turn.
    member request_attributes : ::Hash(::String, ::String), "requestAttributes"

    # Contains information about the session state in the input.
    member session_state : AWS::LexModelsV2::InputSessionStateSpecification, "sessionState"

    define_shape_methods
  end

  # Contains information about the intent that is output for the turn by the
  # test execution.
  class UserTurnIntentOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the intent.
    member name : ::String, "name", required: true

    # The slots associated with the intent.
    member slots : ::Hash(::String, AWS::LexModelsV2::UserTurnSlotOutput), "slots"

    define_shape_methods
  end

  # Contains results that are output for the user turn by the test
  # execution.
  class UserTurnOutputSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about the intent.
    member intent : AWS::LexModelsV2::UserTurnIntentOutput, "intent", required: true

    # The contexts that are active in the turn.
    member active_contexts : ::Array(AWS::LexModelsV2::ActiveContext), "activeContexts"

    # The transcript that is output for the user turn by the test execution.
    member transcript : ::String, "transcript"

    define_shape_methods
  end

  # Contains the results for the user turn by the test execution.
  class UserTurnResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about the user messages in the turn in the input.
    member input : AWS::LexModelsV2::UserTurnInputSpecification, "input", required: true

    # **Required.**
    # Contains information about the expected output for the user turn.
    member expected_output : AWS::LexModelsV2::UserTurnOutputSpecification, "expectedOutput", required: true

    # Contains information about the actual output for the user turn.
    member actual_output : AWS::LexModelsV2::UserTurnOutputSpecification, "actualOutput"

    member error_details : AWS::LexModelsV2::ExecutionErrorDetails, "errorDetails"

    # Specifies whether the expected and actual outputs match or not, or if
    # there is an error in execution.
    member end_to_end_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "endToEndResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus

    # Specifies whether the expected and actual intents match or not.
    member intent_match_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "intentMatchResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus

    # Specifies whether the expected and actual slots match or not.
    member slot_match_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "slotMatchResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus

    # Specifies whether the expected and actual speech transcriptions match
    # or not, or if there is an error in execution.
    member speech_transcription_result : (AWS::LexModelsV2::TestResultMatchStatus | ::String), "speechTranscriptionResult", converter: AWS::LexModelsV2::Converters::TestResultMatchStatus

    # Contains information about the results related to the conversation
    # associated with the user turn.
    member conversation_level_result : AWS::LexModelsV2::ConversationLevelResultDetail, "conversationLevelResult"

    define_shape_methods
  end

  # Contains information about a slot output by the test set execution.
  class UserTurnSlotOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value output by the slot recognition.
    member value : ::String, "value"

    # Values that are output by the slot recognition.
    member values : ::Array(AWS::LexModelsV2::UserTurnSlotOutput), "values"

    # A list of items mapping the name of the subslots to information about
    # those subslots.
    member sub_slots : ::Hash(::String, AWS::LexModelsV2::UserTurnSlotOutput), "subSlots"

    define_shape_methods
  end

  # Contains information about the expected and input values for the user
  # turn.
  class UserTurnSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about the user messages in the turn in the input.
    member input : AWS::LexModelsV2::UserTurnInputSpecification, "input", required: true

    # **Required.**
    # Contains results about the expected output for the user turn.
    member expected : AWS::LexModelsV2::UserTurnOutputSpecification, "expected", required: true

    define_shape_methods
  end

  # Provides parameters for setting the time window and duration for
  # aggregating utterance data.
  class UtteranceAggregationDuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The desired time window for aggregating utterances.
    member relative_aggregation_duration : AWS::LexModelsV2::RelativeAggregationDuration, "relativeAggregationDuration", required: true

    define_shape_methods
  end

  # Contains information about the audio for an utterance.
  class UtteranceAudioInputSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon S3 file pointing to the audio.
    member audio_file_s3_location : ::String, "audioFileS3Location", required: true

    define_shape_methods
  end

  # An object that contains a response to the utterance from the bot.
  class UtteranceBotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text of the response to the utterance from the bot.
    member content : ::String, "content"

    # The type of the response. The following values are possible:
    #
    # - `PlainText` – A plain text string.
    # - `CustomPayload` – A response string that you can customize to
    #   include data or metadata for your application.
    # - `SSML` – A string that includes Speech Synthesis Markup Language
    #   to customize the audio response.
    # - `ImageResponseCard` – An image with buttons that the customer can
    #   select. See
    #   [ImageResponseCard](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_runtime_ImageResponseCard.html)
    #   for more information.
    member content_type : (AWS::LexModelsV2::UtteranceContentType | ::String), "contentType", converter: AWS::LexModelsV2::Converters::UtteranceContentType

    member image_response_card : AWS::LexModelsV2::ImageResponseCard, "imageResponseCard"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::UtteranceContentType, UtteranceContentType,
    {PlainText, "PlainText", ""},
    {CustomPayload, "CustomPayload", ""},
    {Ssml, "SSML", ""},
    {ImageResponseCard, "ImageResponseCard", ""},
  )

  # An object specifying the measure and method by which to sort the
  # utterance data.
  class UtteranceDataSortBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The measure by which to sort the utterance analytics data.
    #
    # - `Count` – The number of utterances.
    # - `UtteranceTimestamp` – The date and time of the utterance.
    member name : (AWS::LexModelsV2::AnalyticsUtteranceSortByName | ::String), "name", converter: AWS::LexModelsV2::Converters::AnalyticsUtteranceSortByName, required: true

    # **Required.**
    # Specifies whether to sort the results in ascending or descending
    # order.
    member order : (AWS::LexModelsV2::AnalyticsSortOrder | ::String), "order", converter: AWS::LexModelsV2::Converters::AnalyticsSortOrder, required: true

    define_shape_methods
  end

  # Contains information about input of an utterance.
  class UtteranceInputSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A text input transcription of the utterance. It is only applicable for
    # test-sets containing text data.
    member text_input : ::String, "textInput"

    # Contains information about the audio input for an utterance.
    member audio_input : AWS::LexModelsV2::UtteranceAudioInputSpecification, "audioInput"

    define_shape_methods
  end

  # Contains information about multiple utterances in the results of a test
  # set execution.
  class UtteranceLevelTestResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The record number of the result.
    member record_number : ::Int64, "recordNumber", required: true

    # **Required.**
    # Contains information about the turn associated with the result.
    member turn_result : AWS::LexModelsV2::TestSetTurnResult, "turnResult", required: true

    # The unique identifier for the conversation associated with the result.
    member conversation_id : ::String, "conversationId"

    define_shape_methods
  end

  # Contains information about the utterances in the results of the test set
  # execution.
  class UtteranceLevelTestResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about an utterance in the results of the test set
    # execution.
    member items : ::Array(AWS::LexModelsV2::UtteranceLevelTestResultItem), "items", required: true

    define_shape_methods
  end

  # An object containing information about a specific utterance.
  class UtteranceSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the alias of the bot that the utterance was made to.
    member bot_alias_id : ::String, "botAliasId"

    # The version of the bot that the utterance was made to.
    member bot_version : ::String, "botVersion"

    # The locale of the bot that the utterance was made to.
    member locale_id : ::String, "localeId"

    # The identifier of the session that the utterance was made in.
    member session_id : ::String, "sessionId"

    # The channel that is integrated with the bot that the utterance was
    # made to.
    member channel : ::String, "channel"

    # The mode of the session. The possible values are as follows:
    #
    # - `Speech` – The session consisted of spoken dialogue.
    # - `Text` – The session consisted of written dialogue.
    # - `DTMF` – The session consisted of touch-tone keypad (Dual Tone
    #   Multi-Frequency) key presses.
    # - `MultiMode` – The session consisted of multiple modes.
    member mode : (AWS::LexModelsV2::AnalyticsModality | ::String), "mode", converter: AWS::LexModelsV2::Converters::AnalyticsModality

    # The date and time when the conversation in which the utterance took
    # place began. A conversation is defined as a unique combination of a
    # `sessionId` and an `originatingRequestId`.
    member conversation_start_time : ::Time, "conversationStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the conversation in which the utterance took
    # place ended. A conversation is defined as a unique combination of a
    # `sessionId` and an `originatingRequestId`.
    member conversation_end_time : ::Time, "conversationEndTime", converter: AWS::JSON::EpochSecondsConverter

    # The text of the utterance.
    member utterance : ::String, "utterance"

    # The date and time when the utterance took place.
    member utterance_timestamp : ::Time, "utteranceTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The duration in milliseconds of the audio associated with the
    # utterance.
    member audio_voice_duration_millis : ::Int64, "audioVoiceDurationMillis"

    # Specifies whether the bot understood the utterance or not.
    member utterance_understood : ::Bool, "utteranceUnderstood", default: false

    # The input type of the utterance. The possible values are as follows:
    #
    # - PCM format: audio data must be in little-endian byte order.
    #   `audio/l16; rate=16000; channels=1`
    # - `audio/x-l16; sample-rate=16000; channel-count=1`
    # - `audio/lpcm; sample-rate=8000; sample-size-bits=16; channel-count=1;
    #   is-big-endian=false`
    #
    # Opus format
    #
    # - `audio/x-cbr-opus-with-preamble;preamble-size=0;bit-rate=256000;frame-size-milliseconds=4`
    #
    # Text format
    #
    # - `text/plain; charset=utf-8`
    member input_type : ::String, "inputType"

    # The output type of the utterance. The possible values are as follows:
    #
    # - `audio/mpeg`
    # - `audio/ogg`
    # - `audio/pcm (16 KHz)`
    # - `audio/` (defaults to `mpeg`)
    # - `text/plain; charset=utf-8`
    member output_type : ::String, "outputType"

    # The name of the intent that the utterance is associated to.
    member associated_intent_name : ::String, "associatedIntentName"

    # The name of the slot that the utterance is associated to.
    member associated_slot_name : ::String, "associatedSlotName"

    # The state of the intent that the utterance is associated to.
    member intent_state : (AWS::LexModelsV2::IntentState | ::String), "intentState", converter: AWS::LexModelsV2::Converters::IntentState

    # The type of dialog action that the utterance is associated to. See the
    # `type` field in
    # [DialogAction](https://docs.aws.amazon.com/lexv2/latest/APIReference/API_runtime_DialogAction.html)
    # for more information.
    member dialog_action_type : ::String, "dialogActionType"

    # The identifier for the audio of the bot response.
    member bot_response_audio_voice_id : ::String, "botResponseAudioVoiceId"

    # The slots that have been filled in the session by the time of the
    # utterance.
    member slots_filled_in_session : ::String, "slotsFilledInSession"

    # The identifier of the request associated with the utterance.
    member utterance_request_id : ::String, "utteranceRequestId"

    # A list of objects containing information about the bot response to the
    # utterance.
    member bot_responses : ::Array(AWS::LexModelsV2::UtteranceBotResponse), "botResponses"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # One of the input parameters in your request isn't valid. Check the
  # parameters and try your request again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LexModelsV2::VoiceEngine, VoiceEngine,
    {Standard, "standard", ""},
    {Neural, "neural", ""},
    {LongForm, "long-form", ""},
    {Generative, "generative", ""},
  )

  # Defines settings for using an Amazon Polly voice to communicate with a
  # user.
  #
  # Valid values include:
  #
  # - `standard`
  # - `neural`
  # - `long-form`
  # - `generative`
  class VoiceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Amazon Polly voice to use.
    member voice_id : ::String, "voiceId", required: true

    # Indicates the type of Amazon Polly voice that Amazon Lex should use
    # for voice interaction with the user. For more information, see the
    # [`engine` parameter of the `SynthesizeSpeech`
    # operation](https://docs.aws.amazon.com/polly/latest/dg/API_SynthesizeSpeech.html#polly-SynthesizeSpeech-request-Engine)
    # in the *Amazon Polly developer guide*.
    #
    # If you do not specify a value, the default is `standard`.
    member engine : (AWS::LexModelsV2::VoiceEngine | ::String), "engine", converter: AWS::LexModelsV2::Converters::VoiceEngine

    define_shape_methods
  end

  # Specifies the prompts that Amazon Lex uses while a bot is waiting for
  # customer input.
  class WaitAndContinueSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The response that Amazon Lex sends to indicate that the bot is waiting
    # for the conversation to continue. Required unless the bot locale's
    # `assistedNluMode` is `DialogManager`.
    member waiting_response : AWS::LexModelsV2::ResponseSpecification, "waitingResponse"

    # The response that Amazon Lex sends to indicate that the bot is ready
    # to continue the conversation. Required unless the bot locale's
    # `assistedNluMode` is `DialogManager`.
    member continue_response : AWS::LexModelsV2::ResponseSpecification, "continueResponse"

    # A response that Amazon Lex sends periodically to the user to indicate
    # that the bot is still waiting for input from the user.
    member still_waiting_response : AWS::LexModelsV2::StillWaitingResponseSpecification, "stillWaitingResponse"

    # Specifies whether the bot will wait for a user to respond. When this
    # field is false, wait and continue responses for a slot aren't used. If
    # the `active` field isn't specified, the default is true.
    member active : ::Bool, "active"

    define_shape_methods
  end
end
