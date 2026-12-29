module AWS::LexModelsV2::Paginators
  class DescribeBotAnalyzerRecommendation
    include ::Iterator(::AWS::LexModelsV2::DescribeBotAnalyzerRecommendationResponse)

    @input : ::AWS::LexModelsV2::DescribeBotAnalyzerRecommendationRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::DescribeBotAnalyzerRecommendationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_bot_analyzer_recommendation(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListAggregatedUtterances
    include ::Iterator(::AWS::LexModelsV2::ListAggregatedUtterancesResponse)

    @input : ::AWS::LexModelsV2::ListAggregatedUtterancesRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListAggregatedUtterancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aggregated_utterances(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBotAliases
    include ::Iterator(::AWS::LexModelsV2::ListBotAliasesResponse)

    @input : ::AWS::LexModelsV2::ListBotAliasesRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBotAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bot_aliases(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBotAliasReplicas
    include ::Iterator(::AWS::LexModelsV2::ListBotAliasReplicasResponse)

    @input : ::AWS::LexModelsV2::ListBotAliasReplicasRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBotAliasReplicasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bot_alias_replicas(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBotAnalyzerHistory
    include ::Iterator(::AWS::LexModelsV2::ListBotAnalyzerHistoryResponse)

    @input : ::AWS::LexModelsV2::ListBotAnalyzerHistoryRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBotAnalyzerHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bot_analyzer_history(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBotLocales
    include ::Iterator(::AWS::LexModelsV2::ListBotLocalesResponse)

    @input : ::AWS::LexModelsV2::ListBotLocalesRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBotLocalesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bot_locales(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBotRecommendations
    include ::Iterator(::AWS::LexModelsV2::ListBotRecommendationsResponse)

    @input : ::AWS::LexModelsV2::ListBotRecommendationsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBotRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bot_recommendations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBotResourceGenerations
    include ::Iterator(::AWS::LexModelsV2::ListBotResourceGenerationsResponse)

    @input : ::AWS::LexModelsV2::ListBotResourceGenerationsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBotResourceGenerationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bot_resource_generations(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBots
    include ::Iterator(::AWS::LexModelsV2::ListBotsResponse)

    @input : ::AWS::LexModelsV2::ListBotsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bots(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBotVersionReplicas
    include ::Iterator(::AWS::LexModelsV2::ListBotVersionReplicasResponse)

    @input : ::AWS::LexModelsV2::ListBotVersionReplicasRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBotVersionReplicasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bot_version_replicas(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBotVersions
    include ::Iterator(::AWS::LexModelsV2::ListBotVersionsResponse)

    @input : ::AWS::LexModelsV2::ListBotVersionsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBotVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bot_versions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBuiltInIntents
    include ::Iterator(::AWS::LexModelsV2::ListBuiltInIntentsResponse)

    @input : ::AWS::LexModelsV2::ListBuiltInIntentsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBuiltInIntentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_built_in_intents(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListBuiltInSlotTypes
    include ::Iterator(::AWS::LexModelsV2::ListBuiltInSlotTypesResponse)

    @input : ::AWS::LexModelsV2::ListBuiltInSlotTypesRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListBuiltInSlotTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_built_in_slot_types(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListCustomVocabularyItems
    include ::Iterator(::AWS::LexModelsV2::ListCustomVocabularyItemsResponse)

    @input : ::AWS::LexModelsV2::ListCustomVocabularyItemsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListCustomVocabularyItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_custom_vocabulary_items(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListExports
    include ::Iterator(::AWS::LexModelsV2::ListExportsResponse)

    @input : ::AWS::LexModelsV2::ListExportsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListExportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_exports(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListImports
    include ::Iterator(::AWS::LexModelsV2::ListImportsResponse)

    @input : ::AWS::LexModelsV2::ListImportsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListImportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_imports(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListIntentMetrics
    include ::Iterator(::AWS::LexModelsV2::ListIntentMetricsResponse)

    @input : ::AWS::LexModelsV2::ListIntentMetricsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListIntentMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_intent_metrics(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListIntents
    include ::Iterator(::AWS::LexModelsV2::ListIntentsResponse)

    @input : ::AWS::LexModelsV2::ListIntentsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListIntentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_intents(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListIntentStageMetrics
    include ::Iterator(::AWS::LexModelsV2::ListIntentStageMetricsResponse)

    @input : ::AWS::LexModelsV2::ListIntentStageMetricsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListIntentStageMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_intent_stage_metrics(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListRecommendedIntents
    include ::Iterator(::AWS::LexModelsV2::ListRecommendedIntentsResponse)

    @input : ::AWS::LexModelsV2::ListRecommendedIntentsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListRecommendedIntentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommended_intents(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListSessionAnalyticsData
    include ::Iterator(::AWS::LexModelsV2::ListSessionAnalyticsDataResponse)

    @input : ::AWS::LexModelsV2::ListSessionAnalyticsDataRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListSessionAnalyticsDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_session_analytics_data(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListSessionMetrics
    include ::Iterator(::AWS::LexModelsV2::ListSessionMetricsResponse)

    @input : ::AWS::LexModelsV2::ListSessionMetricsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListSessionMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_session_metrics(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListSlots
    include ::Iterator(::AWS::LexModelsV2::ListSlotsResponse)

    @input : ::AWS::LexModelsV2::ListSlotsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListSlotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_slots(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListSlotTypes
    include ::Iterator(::AWS::LexModelsV2::ListSlotTypesResponse)

    @input : ::AWS::LexModelsV2::ListSlotTypesRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListSlotTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_slot_types(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListTestExecutionResultItems
    include ::Iterator(::AWS::LexModelsV2::ListTestExecutionResultItemsResponse)

    @input : ::AWS::LexModelsV2::ListTestExecutionResultItemsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListTestExecutionResultItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_execution_result_items(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListTestExecutions
    include ::Iterator(::AWS::LexModelsV2::ListTestExecutionsResponse)

    @input : ::AWS::LexModelsV2::ListTestExecutionsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListTestExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_executions(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListTestSetRecords
    include ::Iterator(::AWS::LexModelsV2::ListTestSetRecordsResponse)

    @input : ::AWS::LexModelsV2::ListTestSetRecordsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListTestSetRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_set_records(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListTestSets
    include ::Iterator(::AWS::LexModelsV2::ListTestSetsResponse)

    @input : ::AWS::LexModelsV2::ListTestSetsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListTestSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_test_sets(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListUtteranceAnalyticsData
    include ::Iterator(::AWS::LexModelsV2::ListUtteranceAnalyticsDataResponse)

    @input : ::AWS::LexModelsV2::ListUtteranceAnalyticsDataRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListUtteranceAnalyticsDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_utterance_analytics_data(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end

  class ListUtteranceMetrics
    include ::Iterator(::AWS::LexModelsV2::ListUtteranceMetricsResponse)

    @input : ::AWS::LexModelsV2::ListUtteranceMetricsRequest

    def initialize(@client : ::AWS::LexModelsV2::Client, input : ::AWS::LexModelsV2::ListUtteranceMetricsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_utterance_metrics(@input)
      next_token = output.next_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.next_token = next_token
      end
      output
    end
  end
end

class AWS::LexModelsV2::DescribeBotAnalyzerRecommendationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListAggregatedUtterancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBotAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBotAliasReplicasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBotAnalyzerHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBotLocalesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBotRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBotResourceGenerationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBotVersionReplicasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBotVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBuiltInIntentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListBuiltInSlotTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListCustomVocabularyItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListExportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListImportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListIntentMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListIntentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListIntentStageMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListRecommendedIntentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListSessionAnalyticsDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListSessionMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListSlotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListSlotTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListTestExecutionResultItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListTestExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListTestSetRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListTestSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListUtteranceAnalyticsDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LexModelsV2::ListUtteranceMetricsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
