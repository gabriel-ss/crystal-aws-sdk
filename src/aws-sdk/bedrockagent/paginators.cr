module AWS::BedrockAgent::Paginators
  class ListVpcConfigurations
    include ::Iterator(::AWS::BedrockAgent::ListVpcConfigurationsResponse)

    @input : ::AWS::BedrockAgent::ListVpcConfigurationsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListVpcConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vpc_configurations(@input)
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

  class ListAgentActionGroups
    include ::Iterator(::AWS::BedrockAgent::ListAgentActionGroupsResponse)

    @input : ::AWS::BedrockAgent::ListAgentActionGroupsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListAgentActionGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_action_groups(@input)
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

  class ListAgentCollaborators
    include ::Iterator(::AWS::BedrockAgent::ListAgentCollaboratorsResponse)

    @input : ::AWS::BedrockAgent::ListAgentCollaboratorsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListAgentCollaboratorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_collaborators(@input)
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

  class ListAgents
    include ::Iterator(::AWS::BedrockAgent::ListAgentsResponse)

    @input : ::AWS::BedrockAgent::ListAgentsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListAgentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agents(@input)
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

  class ListAgentAliases
    include ::Iterator(::AWS::BedrockAgent::ListAgentAliasesResponse)

    @input : ::AWS::BedrockAgent::ListAgentAliasesRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListAgentAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_aliases(@input)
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

  class ListDataSources
    include ::Iterator(::AWS::BedrockAgent::ListDataSourcesResponse)

    @input : ::AWS::BedrockAgent::ListDataSourcesRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListDataSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_sources(@input)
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

  class ListFlows
    include ::Iterator(::AWS::BedrockAgent::ListFlowsResponse)

    @input : ::AWS::BedrockAgent::ListFlowsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListFlowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flows(@input)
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

  class ListFlowAliases
    include ::Iterator(::AWS::BedrockAgent::ListFlowAliasesResponse)

    @input : ::AWS::BedrockAgent::ListFlowAliasesRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListFlowAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flow_aliases(@input)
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

  class ListFlowVersions
    include ::Iterator(::AWS::BedrockAgent::ListFlowVersionsResponse)

    @input : ::AWS::BedrockAgent::ListFlowVersionsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListFlowVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flow_versions(@input)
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

  class ListIngestionJobs
    include ::Iterator(::AWS::BedrockAgent::ListIngestionJobsResponse)

    @input : ::AWS::BedrockAgent::ListIngestionJobsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListIngestionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ingestion_jobs(@input)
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

  class ListKnowledgeBaseDocuments
    include ::Iterator(::AWS::BedrockAgent::ListKnowledgeBaseDocumentsResponse)

    @input : ::AWS::BedrockAgent::ListKnowledgeBaseDocumentsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListKnowledgeBaseDocumentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_knowledge_base_documents(@input)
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

  class ListAgentKnowledgeBases
    include ::Iterator(::AWS::BedrockAgent::ListAgentKnowledgeBasesResponse)

    @input : ::AWS::BedrockAgent::ListAgentKnowledgeBasesRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListAgentKnowledgeBasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_knowledge_bases(@input)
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
    include ::Iterator(::AWS::BedrockAgent::ListKnowledgeBasesResponse)

    @input : ::AWS::BedrockAgent::ListKnowledgeBasesRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListKnowledgeBasesRequest)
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

  class ListPrompts
    include ::Iterator(::AWS::BedrockAgent::ListPromptsResponse)

    @input : ::AWS::BedrockAgent::ListPromptsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListPromptsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_prompts(@input)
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

  class ListRetrievalInstructions
    include ::Iterator(::AWS::BedrockAgent::ListRetrievalInstructionsResponse)

    @input : ::AWS::BedrockAgent::ListRetrievalInstructionsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListRetrievalInstructionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_retrieval_instructions(@input)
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

  class ListRetrievalInstructionVersions
    include ::Iterator(::AWS::BedrockAgent::ListRetrievalInstructionVersionsResponse)

    @input : ::AWS::BedrockAgent::ListRetrievalInstructionVersionsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListRetrievalInstructionVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_retrieval_instruction_versions(@input)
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

  class ListAgentVersions
    include ::Iterator(::AWS::BedrockAgent::ListAgentVersionsResponse)

    @input : ::AWS::BedrockAgent::ListAgentVersionsRequest

    def initialize(@client : ::AWS::BedrockAgent::Client, input : ::AWS::BedrockAgent::ListAgentVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_versions(@input)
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

class AWS::BedrockAgent::ListVpcConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListAgentActionGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListAgentCollaboratorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListAgentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListAgentAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListDataSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListFlowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListFlowAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListFlowVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListIngestionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListKnowledgeBaseDocumentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListAgentKnowledgeBasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListKnowledgeBasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListPromptsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListRetrievalInstructionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListRetrievalInstructionVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::BedrockAgent::ListAgentVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
