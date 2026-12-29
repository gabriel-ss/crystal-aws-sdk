module AWS::QConnect::Paginators
  class ListAssistants
    include ::Iterator(::AWS::QConnect::ListAssistantsResponse)

    @input : ::AWS::QConnect::ListAssistantsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListAssistantsRequest)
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

  class ListModels
    include ::Iterator(::AWS::QConnect::ListModelsResponse)

    @input : ::AWS::QConnect::ListModelsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListModelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_models(@input)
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
    include ::Iterator(::AWS::QConnect::QueryAssistantResponse)

    @input : ::AWS::QConnect::QueryAssistantRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::QueryAssistantRequest)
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
    include ::Iterator(::AWS::QConnect::SearchSessionsResponse)

    @input : ::AWS::QConnect::SearchSessionsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::SearchSessionsRequest)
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

  class ListAIAgents
    include ::Iterator(::AWS::QConnect::ListAIAgentsResponse)

    @input : ::AWS::QConnect::ListAIAgentsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListAIAgentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ai_agents(@input)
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

  class ListAIAgentVersions
    include ::Iterator(::AWS::QConnect::ListAIAgentVersionsResponse)

    @input : ::AWS::QConnect::ListAIAgentVersionsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListAIAgentVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ai_agent_versions(@input)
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

  class ListAIGuardrails
    include ::Iterator(::AWS::QConnect::ListAIGuardrailsResponse)

    @input : ::AWS::QConnect::ListAIGuardrailsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListAIGuardrailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ai_guardrails(@input)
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

  class ListAIGuardrailVersions
    include ::Iterator(::AWS::QConnect::ListAIGuardrailVersionsResponse)

    @input : ::AWS::QConnect::ListAIGuardrailVersionsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListAIGuardrailVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ai_guardrail_versions(@input)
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

  class ListAIPrompts
    include ::Iterator(::AWS::QConnect::ListAIPromptsResponse)

    @input : ::AWS::QConnect::ListAIPromptsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListAIPromptsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ai_prompts(@input)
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

  class ListAIPromptVersions
    include ::Iterator(::AWS::QConnect::ListAIPromptVersionsResponse)

    @input : ::AWS::QConnect::ListAIPromptVersionsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListAIPromptVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ai_prompt_versions(@input)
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
    include ::Iterator(::AWS::QConnect::ListAssistantAssociationsResponse)

    @input : ::AWS::QConnect::ListAssistantAssociationsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListAssistantAssociationsRequest)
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

  class ListMessages
    include ::Iterator(::AWS::QConnect::ListMessagesResponse)

    @input : ::AWS::QConnect::ListMessagesRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListMessagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_messages(@input)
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

  class ListSpans
    include ::Iterator(::AWS::QConnect::ListSpansResponse)

    @input : ::AWS::QConnect::ListSpansRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListSpansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_spans(@input)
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
    include ::Iterator(::AWS::QConnect::ListKnowledgeBasesResponse)

    @input : ::AWS::QConnect::ListKnowledgeBasesRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListKnowledgeBasesRequest)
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
    include ::Iterator(::AWS::QConnect::ListImportJobsResponse)

    @input : ::AWS::QConnect::ListImportJobsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListImportJobsRequest)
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
    include ::Iterator(::AWS::QConnect::SearchContentResponse)

    @input : ::AWS::QConnect::SearchContentRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::SearchContentRequest)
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

  class SearchMessageTemplates
    include ::Iterator(::AWS::QConnect::SearchMessageTemplatesResponse)

    @input : ::AWS::QConnect::SearchMessageTemplatesRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::SearchMessageTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_message_templates(@input)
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
    include ::Iterator(::AWS::QConnect::SearchQuickResponsesResponse)

    @input : ::AWS::QConnect::SearchQuickResponsesRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::SearchQuickResponsesRequest)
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
    include ::Iterator(::AWS::QConnect::ListContentsResponse)

    @input : ::AWS::QConnect::ListContentsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListContentsRequest)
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

  class ListContentAssociations
    include ::Iterator(::AWS::QConnect::ListContentAssociationsResponse)

    @input : ::AWS::QConnect::ListContentAssociationsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListContentAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_content_associations(@input)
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

  class ListMessageTemplates
    include ::Iterator(::AWS::QConnect::ListMessageTemplatesResponse)

    @input : ::AWS::QConnect::ListMessageTemplatesRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListMessageTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_message_templates(@input)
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

  class ListMessageTemplateVersions
    include ::Iterator(::AWS::QConnect::ListMessageTemplateVersionsResponse)

    @input : ::AWS::QConnect::ListMessageTemplateVersionsRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListMessageTemplateVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_message_template_versions(@input)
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
    include ::Iterator(::AWS::QConnect::ListQuickResponsesResponse)

    @input : ::AWS::QConnect::ListQuickResponsesRequest

    def initialize(@client : ::AWS::QConnect::Client, input : ::AWS::QConnect::ListQuickResponsesRequest)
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

class AWS::QConnect::ListAssistantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListModelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::QueryAssistantRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::SearchSessionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListAIAgentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListAIAgentVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListAIGuardrailsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListAIGuardrailVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListAIPromptsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListAIPromptVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListAssistantAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListMessagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListSpansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListKnowledgeBasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListImportJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::SearchContentRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::SearchMessageTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::SearchQuickResponsesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListContentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListContentAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListMessageTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListMessageTemplateVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::QConnect::ListQuickResponsesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
