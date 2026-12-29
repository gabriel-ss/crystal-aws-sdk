module AWS::Inspector::Paginators
  class GetExclusionsPreview
    include ::Iterator(::AWS::Inspector::GetExclusionsPreviewResponse)

    @input : ::AWS::Inspector::GetExclusionsPreviewRequest

    def initialize(@client : ::AWS::Inspector::Client, input : ::AWS::Inspector::GetExclusionsPreviewRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_exclusions_preview(@input)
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

  class ListAssessmentRunAgents
    include ::Iterator(::AWS::Inspector::ListAssessmentRunAgentsResponse)

    @input : ::AWS::Inspector::ListAssessmentRunAgentsRequest

    def initialize(@client : ::AWS::Inspector::Client, input : ::AWS::Inspector::ListAssessmentRunAgentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_run_agents(@input)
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

  class ListAssessmentRuns
    include ::Iterator(::AWS::Inspector::ListAssessmentRunsResponse)

    @input : ::AWS::Inspector::ListAssessmentRunsRequest

    def initialize(@client : ::AWS::Inspector::Client, input : ::AWS::Inspector::ListAssessmentRunsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_runs(@input)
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

  class ListAssessmentTargets
    include ::Iterator(::AWS::Inspector::ListAssessmentTargetsResponse)

    @input : ::AWS::Inspector::ListAssessmentTargetsRequest

    def initialize(@client : ::AWS::Inspector::Client, input : ::AWS::Inspector::ListAssessmentTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_targets(@input)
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

  class ListAssessmentTemplates
    include ::Iterator(::AWS::Inspector::ListAssessmentTemplatesResponse)

    @input : ::AWS::Inspector::ListAssessmentTemplatesRequest

    def initialize(@client : ::AWS::Inspector::Client, input : ::AWS::Inspector::ListAssessmentTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assessment_templates(@input)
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

  class ListEventSubscriptions
    include ::Iterator(::AWS::Inspector::ListEventSubscriptionsResponse)

    @input : ::AWS::Inspector::ListEventSubscriptionsRequest

    def initialize(@client : ::AWS::Inspector::Client, input : ::AWS::Inspector::ListEventSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_subscriptions(@input)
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

  class ListExclusions
    include ::Iterator(::AWS::Inspector::ListExclusionsResponse)

    @input : ::AWS::Inspector::ListExclusionsRequest

    def initialize(@client : ::AWS::Inspector::Client, input : ::AWS::Inspector::ListExclusionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_exclusions(@input)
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

  class ListFindings
    include ::Iterator(::AWS::Inspector::ListFindingsResponse)

    @input : ::AWS::Inspector::ListFindingsRequest

    def initialize(@client : ::AWS::Inspector::Client, input : ::AWS::Inspector::ListFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_findings(@input)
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

  class ListRulesPackages
    include ::Iterator(::AWS::Inspector::ListRulesPackagesResponse)

    @input : ::AWS::Inspector::ListRulesPackagesRequest

    def initialize(@client : ::AWS::Inspector::Client, input : ::AWS::Inspector::ListRulesPackagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rules_packages(@input)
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

  class PreviewAgents
    include ::Iterator(::AWS::Inspector::PreviewAgentsResponse)

    @input : ::AWS::Inspector::PreviewAgentsRequest

    def initialize(@client : ::AWS::Inspector::Client, input : ::AWS::Inspector::PreviewAgentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.preview_agents(@input)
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

class AWS::Inspector::GetExclusionsPreviewRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector::ListAssessmentRunAgentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector::ListAssessmentRunsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector::ListAssessmentTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector::ListAssessmentTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector::ListEventSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector::ListExclusionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector::ListFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector::ListRulesPackagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Inspector::PreviewAgentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
