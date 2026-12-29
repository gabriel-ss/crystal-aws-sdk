module AWS::Transcribe::Paginators
  class ListCallAnalyticsCategories
    include ::Iterator(::AWS::Transcribe::ListCallAnalyticsCategoriesResponse)

    @input : ::AWS::Transcribe::ListCallAnalyticsCategoriesRequest

    def initialize(@client : ::AWS::Transcribe::Client, input : ::AWS::Transcribe::ListCallAnalyticsCategoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_call_analytics_categories(@input)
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

  class ListCallAnalyticsJobs
    include ::Iterator(::AWS::Transcribe::ListCallAnalyticsJobsResponse)

    @input : ::AWS::Transcribe::ListCallAnalyticsJobsRequest

    def initialize(@client : ::AWS::Transcribe::Client, input : ::AWS::Transcribe::ListCallAnalyticsJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_call_analytics_jobs(@input)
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

  class ListLanguageModels
    include ::Iterator(::AWS::Transcribe::ListLanguageModelsResponse)

    @input : ::AWS::Transcribe::ListLanguageModelsRequest

    def initialize(@client : ::AWS::Transcribe::Client, input : ::AWS::Transcribe::ListLanguageModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_language_models(@input)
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

  class ListMedicalScribeJobs
    include ::Iterator(::AWS::Transcribe::ListMedicalScribeJobsResponse)

    @input : ::AWS::Transcribe::ListMedicalScribeJobsRequest

    def initialize(@client : ::AWS::Transcribe::Client, input : ::AWS::Transcribe::ListMedicalScribeJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_medical_scribe_jobs(@input)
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

  class ListMedicalTranscriptionJobs
    include ::Iterator(::AWS::Transcribe::ListMedicalTranscriptionJobsResponse)

    @input : ::AWS::Transcribe::ListMedicalTranscriptionJobsRequest

    def initialize(@client : ::AWS::Transcribe::Client, input : ::AWS::Transcribe::ListMedicalTranscriptionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_medical_transcription_jobs(@input)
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

  class ListMedicalVocabularies
    include ::Iterator(::AWS::Transcribe::ListMedicalVocabulariesResponse)

    @input : ::AWS::Transcribe::ListMedicalVocabulariesRequest

    def initialize(@client : ::AWS::Transcribe::Client, input : ::AWS::Transcribe::ListMedicalVocabulariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_medical_vocabularies(@input)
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

  class ListTranscriptionJobs
    include ::Iterator(::AWS::Transcribe::ListTranscriptionJobsResponse)

    @input : ::AWS::Transcribe::ListTranscriptionJobsRequest

    def initialize(@client : ::AWS::Transcribe::Client, input : ::AWS::Transcribe::ListTranscriptionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_transcription_jobs(@input)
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

  class ListVocabularies
    include ::Iterator(::AWS::Transcribe::ListVocabulariesResponse)

    @input : ::AWS::Transcribe::ListVocabulariesRequest

    def initialize(@client : ::AWS::Transcribe::Client, input : ::AWS::Transcribe::ListVocabulariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vocabularies(@input)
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

  class ListVocabularyFilters
    include ::Iterator(::AWS::Transcribe::ListVocabularyFiltersResponse)

    @input : ::AWS::Transcribe::ListVocabularyFiltersRequest

    def initialize(@client : ::AWS::Transcribe::Client, input : ::AWS::Transcribe::ListVocabularyFiltersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vocabulary_filters(@input)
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

class AWS::Transcribe::ListCallAnalyticsCategoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Transcribe::ListCallAnalyticsJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Transcribe::ListLanguageModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Transcribe::ListMedicalScribeJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Transcribe::ListMedicalTranscriptionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Transcribe::ListMedicalVocabulariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Transcribe::ListTranscriptionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Transcribe::ListVocabulariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Transcribe::ListVocabularyFiltersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
