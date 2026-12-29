module AWS::Amp::Paginators
  class ListScrapers
    include ::Iterator(::AWS::Amp::ListScrapersResponse)

    @input : ::AWS::Amp::ListScrapersRequest

    def initialize(@client : ::AWS::Amp::Client, input : ::AWS::Amp::ListScrapersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_scrapers(@input)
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

  class ListWorkspaces
    include ::Iterator(::AWS::Amp::ListWorkspacesResponse)

    @input : ::AWS::Amp::ListWorkspacesRequest

    def initialize(@client : ::AWS::Amp::Client, input : ::AWS::Amp::ListWorkspacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workspaces(@input)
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

  class ListAnomalyDetectors
    include ::Iterator(::AWS::Amp::ListAnomalyDetectorsResponse)

    @input : ::AWS::Amp::ListAnomalyDetectorsRequest

    def initialize(@client : ::AWS::Amp::Client, input : ::AWS::Amp::ListAnomalyDetectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_anomaly_detectors(@input)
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

  class ListRuleGroupsNamespaces
    include ::Iterator(::AWS::Amp::ListRuleGroupsNamespacesResponse)

    @input : ::AWS::Amp::ListRuleGroupsNamespacesRequest

    def initialize(@client : ::AWS::Amp::Client, input : ::AWS::Amp::ListRuleGroupsNamespacesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rule_groups_namespaces(@input)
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

class AWS::Amp::ListScrapersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Amp::ListWorkspacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Amp::ListAnomalyDetectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Amp::ListRuleGroupsNamespacesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
