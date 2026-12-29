module AWS::FIS::Paginators
  class ListActions
    include ::Iterator(::AWS::FIS::ListActionsResponse)

    @input : ::AWS::FIS::ListActionsRequest

    def initialize(@client : ::AWS::FIS::Client, input : ::AWS::FIS::ListActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_actions(@input)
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

  class ListExperimentResolvedTargets
    include ::Iterator(::AWS::FIS::ListExperimentResolvedTargetsResponse)

    @input : ::AWS::FIS::ListExperimentResolvedTargetsRequest

    def initialize(@client : ::AWS::FIS::Client, input : ::AWS::FIS::ListExperimentResolvedTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experiment_resolved_targets(@input)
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

  class ListExperiments
    include ::Iterator(::AWS::FIS::ListExperimentsResponse)

    @input : ::AWS::FIS::ListExperimentsRequest

    def initialize(@client : ::AWS::FIS::Client, input : ::AWS::FIS::ListExperimentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experiments(@input)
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

  class ListExperimentTemplates
    include ::Iterator(::AWS::FIS::ListExperimentTemplatesResponse)

    @input : ::AWS::FIS::ListExperimentTemplatesRequest

    def initialize(@client : ::AWS::FIS::Client, input : ::AWS::FIS::ListExperimentTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experiment_templates(@input)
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

  class ListTargetAccountConfigurations
    include ::Iterator(::AWS::FIS::ListTargetAccountConfigurationsResponse)

    @input : ::AWS::FIS::ListTargetAccountConfigurationsRequest

    def initialize(@client : ::AWS::FIS::Client, input : ::AWS::FIS::ListTargetAccountConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_target_account_configurations(@input)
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

  class ListTargetResourceTypes
    include ::Iterator(::AWS::FIS::ListTargetResourceTypesResponse)

    @input : ::AWS::FIS::ListTargetResourceTypesRequest

    def initialize(@client : ::AWS::FIS::Client, input : ::AWS::FIS::ListTargetResourceTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_target_resource_types(@input)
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

class AWS::FIS::ListActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FIS::ListExperimentResolvedTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FIS::ListExperimentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FIS::ListExperimentTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FIS::ListTargetAccountConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::FIS::ListTargetResourceTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
