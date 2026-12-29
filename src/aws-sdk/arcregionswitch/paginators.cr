module AWS::ARCRegionswitch::Paginators
  class GetPlanEvaluationStatus
    include ::Iterator(::AWS::ARCRegionswitch::GetPlanEvaluationStatusResponse)

    @input : ::AWS::ARCRegionswitch::GetPlanEvaluationStatusRequest

    def initialize(@client : ::AWS::ARCRegionswitch::Client, input : ::AWS::ARCRegionswitch::GetPlanEvaluationStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_plan_evaluation_status(@input)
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

  class GetPlanExecution
    include ::Iterator(::AWS::ARCRegionswitch::GetPlanExecutionResponse)

    @input : ::AWS::ARCRegionswitch::GetPlanExecutionRequest

    def initialize(@client : ::AWS::ARCRegionswitch::Client, input : ::AWS::ARCRegionswitch::GetPlanExecutionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_plan_execution(@input)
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

  class ListPlanExecutionEvents
    include ::Iterator(::AWS::ARCRegionswitch::ListPlanExecutionEventsResponse)

    @input : ::AWS::ARCRegionswitch::ListPlanExecutionEventsRequest

    def initialize(@client : ::AWS::ARCRegionswitch::Client, input : ::AWS::ARCRegionswitch::ListPlanExecutionEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plan_execution_events(@input)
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

  class ListPlanExecutions
    include ::Iterator(::AWS::ARCRegionswitch::ListPlanExecutionsResponse)

    @input : ::AWS::ARCRegionswitch::ListPlanExecutionsRequest

    def initialize(@client : ::AWS::ARCRegionswitch::Client, input : ::AWS::ARCRegionswitch::ListPlanExecutionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plan_executions(@input)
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

  class ListPlansInRegion
    include ::Iterator(::AWS::ARCRegionswitch::ListPlansInRegionResponse)

    @input : ::AWS::ARCRegionswitch::ListPlansInRegionRequest

    def initialize(@client : ::AWS::ARCRegionswitch::Client, input : ::AWS::ARCRegionswitch::ListPlansInRegionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plans_in_region(@input)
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

  class ListRoute53HealthChecks
    include ::Iterator(::AWS::ARCRegionswitch::ListRoute53HealthChecksResponse)

    @input : ::AWS::ARCRegionswitch::ListRoute53HealthChecksRequest

    def initialize(@client : ::AWS::ARCRegionswitch::Client, input : ::AWS::ARCRegionswitch::ListRoute53HealthChecksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_route53_health_checks(@input)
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

  class ListRoute53HealthChecksInRegion
    include ::Iterator(::AWS::ARCRegionswitch::ListRoute53HealthChecksInRegionResponse)

    @input : ::AWS::ARCRegionswitch::ListRoute53HealthChecksInRegionRequest

    def initialize(@client : ::AWS::ARCRegionswitch::Client, input : ::AWS::ARCRegionswitch::ListRoute53HealthChecksInRegionRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_route53_health_checks_in_region(@input)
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

  class ListServiceQuotaWarnings
    include ::Iterator(::AWS::ARCRegionswitch::ListServiceQuotaWarningsResponse)

    @input : ::AWS::ARCRegionswitch::ListServiceQuotaWarningsRequest

    def initialize(@client : ::AWS::ARCRegionswitch::Client, input : ::AWS::ARCRegionswitch::ListServiceQuotaWarningsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_quota_warnings(@input)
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

  class ListPlans
    include ::Iterator(::AWS::ARCRegionswitch::ListPlansResponse)

    @input : ::AWS::ARCRegionswitch::ListPlansRequest

    def initialize(@client : ::AWS::ARCRegionswitch::Client, input : ::AWS::ARCRegionswitch::ListPlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_plans(@input)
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

class AWS::ARCRegionswitch::GetPlanEvaluationStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ARCRegionswitch::GetPlanExecutionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ARCRegionswitch::ListPlanExecutionEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ARCRegionswitch::ListPlanExecutionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ARCRegionswitch::ListPlansInRegionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ARCRegionswitch::ListRoute53HealthChecksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ARCRegionswitch::ListRoute53HealthChecksInRegionRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ARCRegionswitch::ListServiceQuotaWarningsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ARCRegionswitch::ListPlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
