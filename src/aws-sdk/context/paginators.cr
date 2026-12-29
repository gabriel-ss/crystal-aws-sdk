module AWS::Context::Paginators
  class ListAgentContexts
    include ::Iterator(::AWS::Context::ListAgentContextsResponse)

    @input : ::AWS::Context::ListAgentContextsRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::ListAgentContextsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_agent_contexts(@input)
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

  class ListChangeSetOperations
    include ::Iterator(::AWS::Context::ListChangeSetOperationsResponse)

    @input : ::AWS::Context::ListChangeSetOperationsRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::ListChangeSetOperationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_change_set_operations(@input)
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

  class ListChangeSets
    include ::Iterator(::AWS::Context::ListChangeSetsResponse)

    @input : ::AWS::Context::ListChangeSetsRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::ListChangeSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_change_sets(@input)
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

  class ListConnections
    include ::Iterator(::AWS::Context::ListConnectionsResponse)

    @input : ::AWS::Context::ListConnectionsRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::ListConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connections(@input)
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

  class ListCurationPolicies
    include ::Iterator(::AWS::Context::ListCurationPoliciesResponse)

    @input : ::AWS::Context::ListCurationPoliciesRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::ListCurationPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_curation_policies(@input)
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

  class ListCurationProposals
    include ::Iterator(::AWS::Context::ListCurationProposalsResponse)

    @input : ::AWS::Context::ListCurationProposalsRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::ListCurationProposalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_curation_proposals(@input)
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

  class ListOntologies
    include ::Iterator(::AWS::Context::ListOntologiesResponse)

    @input : ::AWS::Context::ListOntologiesRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::ListOntologiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ontologies(@input)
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

  class ListOntologyInductions
    include ::Iterator(::AWS::Context::ListOntologyInductionsResponse)

    @input : ::AWS::Context::ListOntologyInductionsRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::ListOntologyInductionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ontology_inductions(@input)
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

  class ListTasks
    include ::Iterator(::AWS::Context::ListTasksResponse)

    @input : ::AWS::Context::ListTasksRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::ListTasksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tasks(@input)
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

  class SearchAgentContext
    include ::Iterator(::AWS::Context::SearchAgentContextResponse)

    @input : ::AWS::Context::SearchAgentContextRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::SearchAgentContextRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_agent_context(@input)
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

  class TraverseAgentContext
    include ::Iterator(::AWS::Context::TraverseAgentContextResponse)

    @input : ::AWS::Context::TraverseAgentContextRequest

    def initialize(@client : ::AWS::Context::Client, input : ::AWS::Context::TraverseAgentContextRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.traverse_agent_context(@input)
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

class AWS::Context::ListAgentContextsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Context::ListChangeSetOperationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Context::ListChangeSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Context::ListConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Context::ListCurationPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Context::ListCurationProposalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Context::ListOntologiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Context::ListOntologyInductionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Context::ListTasksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Context::SearchAgentContextRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Context::TraverseAgentContextRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
