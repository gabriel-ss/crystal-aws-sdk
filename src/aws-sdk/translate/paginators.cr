module AWS::Translate::Paginators
  class ListLanguages
    include ::Iterator(::AWS::Translate::ListLanguagesResponse)

    @input : ::AWS::Translate::ListLanguagesRequest

    def initialize(@client : ::AWS::Translate::Client, input : ::AWS::Translate::ListLanguagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_languages(@input)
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

  class ListParallelData
    include ::Iterator(::AWS::Translate::ListParallelDataResponse)

    @input : ::AWS::Translate::ListParallelDataRequest

    def initialize(@client : ::AWS::Translate::Client, input : ::AWS::Translate::ListParallelDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_parallel_data(@input)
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

  class ListTerminologies
    include ::Iterator(::AWS::Translate::ListTerminologiesResponse)

    @input : ::AWS::Translate::ListTerminologiesRequest

    def initialize(@client : ::AWS::Translate::Client, input : ::AWS::Translate::ListTerminologiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_terminologies(@input)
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

  class ListTextTranslationJobs
    include ::Iterator(::AWS::Translate::ListTextTranslationJobsResponse)

    @input : ::AWS::Translate::ListTextTranslationJobsRequest

    def initialize(@client : ::AWS::Translate::Client, input : ::AWS::Translate::ListTextTranslationJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_text_translation_jobs(@input)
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

class AWS::Translate::ListLanguagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Translate::ListParallelDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Translate::ListTerminologiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Translate::ListTextTranslationJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
