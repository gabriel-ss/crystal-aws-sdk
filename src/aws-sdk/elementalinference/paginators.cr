module AWS::ElementalInference::Paginators
  class SearchFixtures
    include ::Iterator(::AWS::ElementalInference::SearchFixturesResponse)

    @input : ::AWS::ElementalInference::SearchFixturesRequest

    def initialize(@client : ::AWS::ElementalInference::Client, input : ::AWS::ElementalInference::SearchFixturesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_fixtures(@input)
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

  class ListDictionaries
    include ::Iterator(::AWS::ElementalInference::ListDictionariesResponse)

    @input : ::AWS::ElementalInference::ListDictionariesRequest

    def initialize(@client : ::AWS::ElementalInference::Client, input : ::AWS::ElementalInference::ListDictionariesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_dictionaries(@input)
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

  class ListFeeds
    include ::Iterator(::AWS::ElementalInference::ListFeedsResponse)

    @input : ::AWS::ElementalInference::ListFeedsRequest

    def initialize(@client : ::AWS::ElementalInference::Client, input : ::AWS::ElementalInference::ListFeedsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_feeds(@input)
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

  class ListScheduleActions
    include ::Iterator(::AWS::ElementalInference::ListScheduleActionsResponse)

    @input : ::AWS::ElementalInference::ListScheduleActionsRequest

    def initialize(@client : ::AWS::ElementalInference::Client, input : ::AWS::ElementalInference::ListScheduleActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_schedule_actions(@input)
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

  class ListFunctions
    include ::Iterator(::AWS::ElementalInference::ListFunctionsResponse)

    @input : ::AWS::ElementalInference::ListFunctionsRequest

    def initialize(@client : ::AWS::ElementalInference::Client, input : ::AWS::ElementalInference::ListFunctionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_functions(@input)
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

  class ListQuestionSets
    include ::Iterator(::AWS::ElementalInference::ListQuestionSetsResponse)

    @input : ::AWS::ElementalInference::ListQuestionSetsRequest

    def initialize(@client : ::AWS::ElementalInference::Client, input : ::AWS::ElementalInference::ListQuestionSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_question_sets(@input)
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

  class ListQuestionSetVersions
    include ::Iterator(::AWS::ElementalInference::ListQuestionSetVersionsResponse)

    @input : ::AWS::ElementalInference::ListQuestionSetVersionsRequest

    def initialize(@client : ::AWS::ElementalInference::Client, input : ::AWS::ElementalInference::ListQuestionSetVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_question_set_versions(@input)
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

class AWS::ElementalInference::SearchFixturesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElementalInference::ListDictionariesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElementalInference::ListFeedsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElementalInference::ListScheduleActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElementalInference::ListFunctionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElementalInference::ListQuestionSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ElementalInference::ListQuestionSetVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
