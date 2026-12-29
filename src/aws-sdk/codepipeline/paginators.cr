module AWS::CodePipeline::Paginators
  class ListActionExecutions
    include ::Iterator(::AWS::CodePipeline::ListActionExecutionsResponse)

    @input : ::AWS::CodePipeline::ListActionExecutionsRequest

    def initialize(@client : ::AWS::CodePipeline::Client, input : ::AWS::CodePipeline::ListActionExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_action_executions(@input)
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

  class ListActionTypes
    include ::Iterator(::AWS::CodePipeline::ListActionTypesResponse)

    @input : ::AWS::CodePipeline::ListActionTypesRequest

    def initialize(@client : ::AWS::CodePipeline::Client, input : ::AWS::CodePipeline::ListActionTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_action_types(@input)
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

  class ListDeployActionExecutionTargets
    include ::Iterator(::AWS::CodePipeline::ListDeployActionExecutionTargetsResponse)

    @input : ::AWS::CodePipeline::ListDeployActionExecutionTargetsRequest

    def initialize(@client : ::AWS::CodePipeline::Client, input : ::AWS::CodePipeline::ListDeployActionExecutionTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_deploy_action_execution_targets(@input)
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

  class ListPipelineExecutions
    include ::Iterator(::AWS::CodePipeline::ListPipelineExecutionsResponse)

    @input : ::AWS::CodePipeline::ListPipelineExecutionsRequest

    def initialize(@client : ::AWS::CodePipeline::Client, input : ::AWS::CodePipeline::ListPipelineExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pipeline_executions(@input)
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

  class ListPipelines
    include ::Iterator(::AWS::CodePipeline::ListPipelinesResponse)

    @input : ::AWS::CodePipeline::ListPipelinesRequest

    def initialize(@client : ::AWS::CodePipeline::Client, input : ::AWS::CodePipeline::ListPipelinesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pipelines(@input)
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

  class ListRuleExecutions
    include ::Iterator(::AWS::CodePipeline::ListRuleExecutionsResponse)

    @input : ::AWS::CodePipeline::ListRuleExecutionsRequest

    def initialize(@client : ::AWS::CodePipeline::Client, input : ::AWS::CodePipeline::ListRuleExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rule_executions(@input)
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
    include ::Iterator(::AWS::CodePipeline::ListTagsForResourceResponse)

    @input : ::AWS::CodePipeline::ListTagsForResourceRequest

    def initialize(@client : ::AWS::CodePipeline::Client, input : ::AWS::CodePipeline::ListTagsForResourceRequest)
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

  class ListWebhooks
    include ::Iterator(::AWS::CodePipeline::ListWebhooksResponse)

    @input : ::AWS::CodePipeline::ListWebhooksRequest

    def initialize(@client : ::AWS::CodePipeline::Client, input : ::AWS::CodePipeline::ListWebhooksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_webhooks(@input)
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

class AWS::CodePipeline::ListActionExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodePipeline::ListActionTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodePipeline::ListDeployActionExecutionTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodePipeline::ListPipelineExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodePipeline::ListPipelinesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodePipeline::ListRuleExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodePipeline::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CodePipeline::ListWebhooksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
