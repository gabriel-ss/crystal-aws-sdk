module AWS::MigrationHubOrchestrator::Paginators
  class ListWorkflows
    include ::Iterator(::AWS::MigrationHubOrchestrator::ListMigrationWorkflowsResponse)

    @input : ::AWS::MigrationHubOrchestrator::ListMigrationWorkflowsRequest

    def initialize(@client : ::AWS::MigrationHubOrchestrator::Client, input : ::AWS::MigrationHubOrchestrator::ListMigrationWorkflowsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflows(@input)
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

  class ListTemplates
    include ::Iterator(::AWS::MigrationHubOrchestrator::ListMigrationWorkflowTemplatesResponse)

    @input : ::AWS::MigrationHubOrchestrator::ListMigrationWorkflowTemplatesRequest

    def initialize(@client : ::AWS::MigrationHubOrchestrator::Client, input : ::AWS::MigrationHubOrchestrator::ListMigrationWorkflowTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_templates(@input)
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

  class ListPlugins
    include ::Iterator(::AWS::MigrationHubOrchestrator::ListPluginsResponse)

    @input : ::AWS::MigrationHubOrchestrator::ListPluginsRequest

    def initialize(@client : ::AWS::MigrationHubOrchestrator::Client, input : ::AWS::MigrationHubOrchestrator::ListPluginsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plugins(@input)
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

  class ListTemplateSteps
    include ::Iterator(::AWS::MigrationHubOrchestrator::ListTemplateStepsResponse)

    @input : ::AWS::MigrationHubOrchestrator::ListTemplateStepsRequest

    def initialize(@client : ::AWS::MigrationHubOrchestrator::Client, input : ::AWS::MigrationHubOrchestrator::ListTemplateStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_template_steps(@input)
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

  class ListTemplateStepGroups
    include ::Iterator(::AWS::MigrationHubOrchestrator::ListTemplateStepGroupsResponse)

    @input : ::AWS::MigrationHubOrchestrator::ListTemplateStepGroupsRequest

    def initialize(@client : ::AWS::MigrationHubOrchestrator::Client, input : ::AWS::MigrationHubOrchestrator::ListTemplateStepGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_template_step_groups(@input)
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

  class ListWorkflowSteps
    include ::Iterator(::AWS::MigrationHubOrchestrator::ListWorkflowStepsResponse)

    @input : ::AWS::MigrationHubOrchestrator::ListWorkflowStepsRequest

    def initialize(@client : ::AWS::MigrationHubOrchestrator::Client, input : ::AWS::MigrationHubOrchestrator::ListWorkflowStepsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflow_steps(@input)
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

  class ListWorkflowStepGroups
    include ::Iterator(::AWS::MigrationHubOrchestrator::ListWorkflowStepGroupsResponse)

    @input : ::AWS::MigrationHubOrchestrator::ListWorkflowStepGroupsRequest

    def initialize(@client : ::AWS::MigrationHubOrchestrator::Client, input : ::AWS::MigrationHubOrchestrator::ListWorkflowStepGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workflow_step_groups(@input)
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

class AWS::MigrationHubOrchestrator::ListMigrationWorkflowsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubOrchestrator::ListMigrationWorkflowTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubOrchestrator::ListPluginsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubOrchestrator::ListTemplateStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubOrchestrator::ListTemplateStepGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubOrchestrator::ListWorkflowStepsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MigrationHubOrchestrator::ListWorkflowStepGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
