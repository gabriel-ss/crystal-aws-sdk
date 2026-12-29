module AWS::Wisdom::Paginators
  class ListAssistants
    include ::Iterator(::AWS::Wisdom::ListAssistantsResponse)

    @input : ::AWS::Wisdom::ListAssistantsRequest

    def initialize(@client : ::AWS::Wisdom::Client, input : ::AWS::Wisdom::ListAssistantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assistants(@input)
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

  class QueryAssistant
    include ::Iterator(::AWS::Wisdom::QueryAssistantResponse)

    @input : ::AWS::Wisdom::QueryAssistantRequest

    def initialize(@client : ::AWS::Wisdom::Client, input : ::AWS::Wisdom::QueryAssistantRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.query_assistant(@input)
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

  class SearchSessions
    include ::Iterator(::AWS::Wisdom::SearchSessionsResponse)

    @input : ::AWS::Wisdom::SearchSessionsRequest

    def initialize(@client : ::AWS::Wisdom::Client, input : ::AWS::Wisdom::SearchSessionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_sessions(@input)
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

  class ListAssistantAssociations
    include ::Iterator(::AWS::Wisdom::ListAssistantAssociationsResponse)

    @input : ::AWS::Wisdom::ListAssistantAssociationsRequest

    def initialize(@client : ::AWS::Wisdom::Client, input : ::AWS::Wisdom::ListAssistantAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assistant_associations(@input)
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

  class ListKnowledgeBases
    include ::Iterator(::AWS::Wisdom::ListKnowledgeBasesResponse)

    @input : ::AWS::Wisdom::ListKnowledgeBasesRequest

    def initialize(@client : ::AWS::Wisdom::Client, input : ::AWS::Wisdom::ListKnowledgeBasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_knowledge_bases(@input)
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

  class ListImportJobs
    include ::Iterator(::AWS::Wisdom::ListImportJobsResponse)

    @input : ::AWS::Wisdom::ListImportJobsRequest

    def initialize(@client : ::AWS::Wisdom::Client, input : ::AWS::Wisdom::ListImportJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_import_jobs(@input)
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

  class SearchContent
    include ::Iterator(::AWS::Wisdom::SearchContentResponse)

    @input : ::AWS::Wisdom::SearchContentRequest

    def initialize(@client : ::AWS::Wisdom::Client, input : ::AWS::Wisdom::SearchContentRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_content(@input)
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

  class SearchQuickResponses
    include ::Iterator(::AWS::Wisdom::SearchQuickResponsesResponse)

    @input : ::AWS::Wisdom::SearchQuickResponsesRequest

    def initialize(@client : ::AWS::Wisdom::Client, input : ::AWS::Wisdom::SearchQuickResponsesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_quick_responses(@input)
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

  class ListContents
    include ::Iterator(::AWS::Wisdom::ListContentsResponse)

    @input : ::AWS::Wisdom::ListContentsRequest

    def initialize(@client : ::AWS::Wisdom::Client, input : ::AWS::Wisdom::ListContentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_contents(@input)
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

  class ListQuickResponses
    include ::Iterator(::AWS::Wisdom::ListQuickResponsesResponse)

    @input : ::AWS::Wisdom::ListQuickResponsesRequest

    def initialize(@client : ::AWS::Wisdom::Client, input : ::AWS::Wisdom::ListQuickResponsesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_quick_responses(@input)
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

class AWS::Wisdom::ListAssistantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wisdom::QueryAssistantRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wisdom::SearchSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wisdom::ListAssistantAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wisdom::ListKnowledgeBasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wisdom::ListImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wisdom::SearchContentRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wisdom::SearchQuickResponsesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wisdom::ListContentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Wisdom::ListQuickResponsesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
