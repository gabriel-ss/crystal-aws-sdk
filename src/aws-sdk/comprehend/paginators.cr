module AWS::Comprehend::Paginators
  class ListDatasets
    include ::Iterator(::AWS::Comprehend::ListDatasetsResponse)

    @input : ::AWS::Comprehend::ListDatasetsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListDatasetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_datasets(@input)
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

  class ListDocumentClassificationJobs
    include ::Iterator(::AWS::Comprehend::ListDocumentClassificationJobsResponse)

    @input : ::AWS::Comprehend::ListDocumentClassificationJobsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListDocumentClassificationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_document_classification_jobs(@input)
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

  class ListDocumentClassifiers
    include ::Iterator(::AWS::Comprehend::ListDocumentClassifiersResponse)

    @input : ::AWS::Comprehend::ListDocumentClassifiersRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListDocumentClassifiersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_document_classifiers(@input)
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

  class ListDocumentClassifierSummaries
    include ::Iterator(::AWS::Comprehend::ListDocumentClassifierSummariesResponse)

    @input : ::AWS::Comprehend::ListDocumentClassifierSummariesRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListDocumentClassifierSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_document_classifier_summaries(@input)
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

  class ListDominantLanguageDetectionJobs
    include ::Iterator(::AWS::Comprehend::ListDominantLanguageDetectionJobsResponse)

    @input : ::AWS::Comprehend::ListDominantLanguageDetectionJobsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListDominantLanguageDetectionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dominant_language_detection_jobs(@input)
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

  class ListEndpoints
    include ::Iterator(::AWS::Comprehend::ListEndpointsResponse)

    @input : ::AWS::Comprehend::ListEndpointsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_endpoints(@input)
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

  class ListEntitiesDetectionJobs
    include ::Iterator(::AWS::Comprehend::ListEntitiesDetectionJobsResponse)

    @input : ::AWS::Comprehend::ListEntitiesDetectionJobsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListEntitiesDetectionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entities_detection_jobs(@input)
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

  class ListEntityRecognizers
    include ::Iterator(::AWS::Comprehend::ListEntityRecognizersResponse)

    @input : ::AWS::Comprehend::ListEntityRecognizersRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListEntityRecognizersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entity_recognizers(@input)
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

  class ListEntityRecognizerSummaries
    include ::Iterator(::AWS::Comprehend::ListEntityRecognizerSummariesResponse)

    @input : ::AWS::Comprehend::ListEntityRecognizerSummariesRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListEntityRecognizerSummariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entity_recognizer_summaries(@input)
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

  class ListEventsDetectionJobs
    include ::Iterator(::AWS::Comprehend::ListEventsDetectionJobsResponse)

    @input : ::AWS::Comprehend::ListEventsDetectionJobsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListEventsDetectionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_events_detection_jobs(@input)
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

  class ListFlywheelIterationHistory
    include ::Iterator(::AWS::Comprehend::ListFlywheelIterationHistoryResponse)

    @input : ::AWS::Comprehend::ListFlywheelIterationHistoryRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListFlywheelIterationHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flywheel_iteration_history(@input)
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

  class ListFlywheels
    include ::Iterator(::AWS::Comprehend::ListFlywheelsResponse)

    @input : ::AWS::Comprehend::ListFlywheelsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListFlywheelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flywheels(@input)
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

  class ListKeyPhrasesDetectionJobs
    include ::Iterator(::AWS::Comprehend::ListKeyPhrasesDetectionJobsResponse)

    @input : ::AWS::Comprehend::ListKeyPhrasesDetectionJobsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListKeyPhrasesDetectionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_key_phrases_detection_jobs(@input)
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

  class ListPiiEntitiesDetectionJobs
    include ::Iterator(::AWS::Comprehend::ListPiiEntitiesDetectionJobsResponse)

    @input : ::AWS::Comprehend::ListPiiEntitiesDetectionJobsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListPiiEntitiesDetectionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pii_entities_detection_jobs(@input)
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

  class ListSentimentDetectionJobs
    include ::Iterator(::AWS::Comprehend::ListSentimentDetectionJobsResponse)

    @input : ::AWS::Comprehend::ListSentimentDetectionJobsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListSentimentDetectionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sentiment_detection_jobs(@input)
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

  class ListTargetedSentimentDetectionJobs
    include ::Iterator(::AWS::Comprehend::ListTargetedSentimentDetectionJobsResponse)

    @input : ::AWS::Comprehend::ListTargetedSentimentDetectionJobsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListTargetedSentimentDetectionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_targeted_sentiment_detection_jobs(@input)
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

  class ListTopicsDetectionJobs
    include ::Iterator(::AWS::Comprehend::ListTopicsDetectionJobsResponse)

    @input : ::AWS::Comprehend::ListTopicsDetectionJobsRequest

    def initialize(@client : ::AWS::Comprehend::Client, input : ::AWS::Comprehend::ListTopicsDetectionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_topics_detection_jobs(@input)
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

class AWS::Comprehend::ListDatasetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListDocumentClassificationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListDocumentClassifiersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListDocumentClassifierSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListDominantLanguageDetectionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListEntitiesDetectionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListEntityRecognizersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListEntityRecognizerSummariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListEventsDetectionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListFlywheelIterationHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListFlywheelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListKeyPhrasesDetectionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListPiiEntitiesDetectionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListSentimentDetectionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListTargetedSentimentDetectionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Comprehend::ListTopicsDetectionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
