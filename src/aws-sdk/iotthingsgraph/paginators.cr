module AWS::IoTThingsGraph::Paginators
  class GetFlowTemplateRevisions
    include ::Iterator(::AWS::IoTThingsGraph::GetFlowTemplateRevisionsResponse)

    @input : ::AWS::IoTThingsGraph::GetFlowTemplateRevisionsRequest

    def initialize(@client : ::AWS::IoTThingsGraph::Client, input : ::AWS::IoTThingsGraph::GetFlowTemplateRevisionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_flow_template_revisions(@input)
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

  class GetSystemTemplateRevisions
    include ::Iterator(::AWS::IoTThingsGraph::GetSystemTemplateRevisionsResponse)

    @input : ::AWS::IoTThingsGraph::GetSystemTemplateRevisionsRequest

    def initialize(@client : ::AWS::IoTThingsGraph::Client, input : ::AWS::IoTThingsGraph::GetSystemTemplateRevisionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_system_template_revisions(@input)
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

  class ListFlowExecutionMessages
    include ::Iterator(::AWS::IoTThingsGraph::ListFlowExecutionMessagesResponse)

    @input : ::AWS::IoTThingsGraph::ListFlowExecutionMessagesRequest

    def initialize(@client : ::AWS::IoTThingsGraph::Client, input : ::AWS::IoTThingsGraph::ListFlowExecutionMessagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_flow_execution_messages(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::IoTThingsGraph::ListTagsForResourceResponse)

    @input : ::AWS::IoTThingsGraph::ListTagsForResourceRequest

    def initialize(@client : ::AWS::IoTThingsGraph::Client, input : ::AWS::IoTThingsGraph::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

  class SearchEntities
    include ::Iterator(::AWS::IoTThingsGraph::SearchEntitiesResponse)

    @input : ::AWS::IoTThingsGraph::SearchEntitiesRequest

    def initialize(@client : ::AWS::IoTThingsGraph::Client, input : ::AWS::IoTThingsGraph::SearchEntitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_entities(@input)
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

  class SearchFlowExecutions
    include ::Iterator(::AWS::IoTThingsGraph::SearchFlowExecutionsResponse)

    @input : ::AWS::IoTThingsGraph::SearchFlowExecutionsRequest

    def initialize(@client : ::AWS::IoTThingsGraph::Client, input : ::AWS::IoTThingsGraph::SearchFlowExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_flow_executions(@input)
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

  class SearchFlowTemplates
    include ::Iterator(::AWS::IoTThingsGraph::SearchFlowTemplatesResponse)

    @input : ::AWS::IoTThingsGraph::SearchFlowTemplatesRequest

    def initialize(@client : ::AWS::IoTThingsGraph::Client, input : ::AWS::IoTThingsGraph::SearchFlowTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_flow_templates(@input)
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

  class SearchSystemInstances
    include ::Iterator(::AWS::IoTThingsGraph::SearchSystemInstancesResponse)

    @input : ::AWS::IoTThingsGraph::SearchSystemInstancesRequest

    def initialize(@client : ::AWS::IoTThingsGraph::Client, input : ::AWS::IoTThingsGraph::SearchSystemInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_system_instances(@input)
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

  class SearchSystemTemplates
    include ::Iterator(::AWS::IoTThingsGraph::SearchSystemTemplatesResponse)

    @input : ::AWS::IoTThingsGraph::SearchSystemTemplatesRequest

    def initialize(@client : ::AWS::IoTThingsGraph::Client, input : ::AWS::IoTThingsGraph::SearchSystemTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_system_templates(@input)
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

  class SearchThings
    include ::Iterator(::AWS::IoTThingsGraph::SearchThingsResponse)

    @input : ::AWS::IoTThingsGraph::SearchThingsRequest

    def initialize(@client : ::AWS::IoTThingsGraph::Client, input : ::AWS::IoTThingsGraph::SearchThingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_things(@input)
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

class AWS::IoTThingsGraph::GetFlowTemplateRevisionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTThingsGraph::GetSystemTemplateRevisionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTThingsGraph::ListFlowExecutionMessagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTThingsGraph::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTThingsGraph::SearchEntitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTThingsGraph::SearchFlowExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTThingsGraph::SearchFlowTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTThingsGraph::SearchSystemInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTThingsGraph::SearchSystemTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::IoTThingsGraph::SearchThingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
