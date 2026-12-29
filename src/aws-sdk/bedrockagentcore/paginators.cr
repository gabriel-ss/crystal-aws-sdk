module AWS::BedrockAgentCore::Paginators
  class ListABTests
    include ::Iterator(::AWS::BedrockAgentCore::ListABTestsResponse)

    @input : ::AWS::BedrockAgentCore::ListABTestsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListABTestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ab_tests(@input)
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

  class ListAgentInsights
    include ::Iterator(::AWS::BedrockAgentCore::ListAgentInsightsResponse)

    @input : ::AWS::BedrockAgentCore::ListAgentInsightsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListAgentInsightsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_insights(@input)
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

  class ListBatchEvaluations
    include ::Iterator(::AWS::BedrockAgentCore::ListBatchEvaluationsResponse)

    @input : ::AWS::BedrockAgentCore::ListBatchEvaluationsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListBatchEvaluationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_batch_evaluations(@input)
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

  class ListDatasetGenerations
    include ::Iterator(::AWS::BedrockAgentCore::ListDatasetGenerationsResponse)

    @input : ::AWS::BedrockAgentCore::ListDatasetGenerationsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListDatasetGenerationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dataset_generations(@input)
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

  class ListRecommendations
    include ::Iterator(::AWS::BedrockAgentCore::ListRecommendationsResponse)

    @input : ::AWS::BedrockAgentCore::ListRecommendationsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListRecommendationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommendations(@input)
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

  class ListActors
    include ::Iterator(::AWS::BedrockAgentCore::ListActorsResponse)

    @input : ::AWS::BedrockAgentCore::ListActorsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListActorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_actors(@input)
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

  class ListEvents
    include ::Iterator(::AWS::BedrockAgentCore::ListEventsResponse)

    @input : ::AWS::BedrockAgentCore::ListEventsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_events(@input)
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

  class ListMemoryExtractionJobs
    include ::Iterator(::AWS::BedrockAgentCore::ListMemoryExtractionJobsResponse)

    @input : ::AWS::BedrockAgentCore::ListMemoryExtractionJobsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListMemoryExtractionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_memory_extraction_jobs(@input)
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

  class ListMemoryRecords
    include ::Iterator(::AWS::BedrockAgentCore::ListMemoryRecordsResponse)

    @input : ::AWS::BedrockAgentCore::ListMemoryRecordsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListMemoryRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_memory_records(@input)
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

  class ListSessions
    include ::Iterator(::AWS::BedrockAgentCore::ListSessionsResponse)

    @input : ::AWS::BedrockAgentCore::ListSessionsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sessions(@input)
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

  class RetrieveMemoryRecords
    include ::Iterator(::AWS::BedrockAgentCore::RetrieveMemoryRecordsResponse)

    @input : ::AWS::BedrockAgentCore::RetrieveMemoryRecordsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::RetrieveMemoryRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.retrieve_memory_records(@input)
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

  class ListPaymentInstruments
    include ::Iterator(::AWS::BedrockAgentCore::ListPaymentInstrumentsResponse)

    @input : ::AWS::BedrockAgentCore::ListPaymentInstrumentsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListPaymentInstrumentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_payment_instruments(@input)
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

  class ListPaymentSessions
    include ::Iterator(::AWS::BedrockAgentCore::ListPaymentSessionsResponse)

    @input : ::AWS::BedrockAgentCore::ListPaymentSessionsRequest

    def initialize(@client : ::AWS::BedrockAgentCore::Client, input : ::AWS::BedrockAgentCore::ListPaymentSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_payment_sessions(@input)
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

class AWS::BedrockAgentCore::ListABTestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListAgentInsightsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListBatchEvaluationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListDatasetGenerationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListRecommendationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListActorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListMemoryExtractionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListMemoryRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::RetrieveMemoryRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListPaymentInstrumentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgentCore::ListPaymentSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
