module AWS::Route53RecoveryReadiness::Paginators
  class GetCellReadinessSummary
    include ::Iterator(::AWS::Route53RecoveryReadiness::GetCellReadinessSummaryResponse)

    @input : ::AWS::Route53RecoveryReadiness::GetCellReadinessSummaryRequest

    def initialize(@client : ::AWS::Route53RecoveryReadiness::Client, input : ::AWS::Route53RecoveryReadiness::GetCellReadinessSummaryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_cell_readiness_summary(@input)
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

  class GetReadinessCheckResourceStatus
    include ::Iterator(::AWS::Route53RecoveryReadiness::GetReadinessCheckResourceStatusResponse)

    @input : ::AWS::Route53RecoveryReadiness::GetReadinessCheckResourceStatusRequest

    def initialize(@client : ::AWS::Route53RecoveryReadiness::Client, input : ::AWS::Route53RecoveryReadiness::GetReadinessCheckResourceStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_readiness_check_resource_status(@input)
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

  class GetReadinessCheckStatus
    include ::Iterator(::AWS::Route53RecoveryReadiness::GetReadinessCheckStatusResponse)

    @input : ::AWS::Route53RecoveryReadiness::GetReadinessCheckStatusRequest

    def initialize(@client : ::AWS::Route53RecoveryReadiness::Client, input : ::AWS::Route53RecoveryReadiness::GetReadinessCheckStatusRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_readiness_check_status(@input)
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

  class GetRecoveryGroupReadinessSummary
    include ::Iterator(::AWS::Route53RecoveryReadiness::GetRecoveryGroupReadinessSummaryResponse)

    @input : ::AWS::Route53RecoveryReadiness::GetRecoveryGroupReadinessSummaryRequest

    def initialize(@client : ::AWS::Route53RecoveryReadiness::Client, input : ::AWS::Route53RecoveryReadiness::GetRecoveryGroupReadinessSummaryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_recovery_group_readiness_summary(@input)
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

  class ListCells
    include ::Iterator(::AWS::Route53RecoveryReadiness::ListCellsResponse)

    @input : ::AWS::Route53RecoveryReadiness::ListCellsRequest

    def initialize(@client : ::AWS::Route53RecoveryReadiness::Client, input : ::AWS::Route53RecoveryReadiness::ListCellsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cells(@input)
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

  class ListCrossAccountAuthorizations
    include ::Iterator(::AWS::Route53RecoveryReadiness::ListCrossAccountAuthorizationsResponse)

    @input : ::AWS::Route53RecoveryReadiness::ListCrossAccountAuthorizationsRequest

    def initialize(@client : ::AWS::Route53RecoveryReadiness::Client, input : ::AWS::Route53RecoveryReadiness::ListCrossAccountAuthorizationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cross_account_authorizations(@input)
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

  class ListReadinessChecks
    include ::Iterator(::AWS::Route53RecoveryReadiness::ListReadinessChecksResponse)

    @input : ::AWS::Route53RecoveryReadiness::ListReadinessChecksRequest

    def initialize(@client : ::AWS::Route53RecoveryReadiness::Client, input : ::AWS::Route53RecoveryReadiness::ListReadinessChecksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_readiness_checks(@input)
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

  class ListRecoveryGroups
    include ::Iterator(::AWS::Route53RecoveryReadiness::ListRecoveryGroupsResponse)

    @input : ::AWS::Route53RecoveryReadiness::ListRecoveryGroupsRequest

    def initialize(@client : ::AWS::Route53RecoveryReadiness::Client, input : ::AWS::Route53RecoveryReadiness::ListRecoveryGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recovery_groups(@input)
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

  class ListResourceSets
    include ::Iterator(::AWS::Route53RecoveryReadiness::ListResourceSetsResponse)

    @input : ::AWS::Route53RecoveryReadiness::ListResourceSetsRequest

    def initialize(@client : ::AWS::Route53RecoveryReadiness::Client, input : ::AWS::Route53RecoveryReadiness::ListResourceSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_resource_sets(@input)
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

  class ListRules
    include ::Iterator(::AWS::Route53RecoveryReadiness::ListRulesResponse)

    @input : ::AWS::Route53RecoveryReadiness::ListRulesRequest

    def initialize(@client : ::AWS::Route53RecoveryReadiness::Client, input : ::AWS::Route53RecoveryReadiness::ListRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rules(@input)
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

class AWS::Route53RecoveryReadiness::GetCellReadinessSummaryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryReadiness::GetReadinessCheckResourceStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryReadiness::GetReadinessCheckStatusRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryReadiness::GetRecoveryGroupReadinessSummaryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryReadiness::ListCellsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryReadiness::ListCrossAccountAuthorizationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryReadiness::ListReadinessChecksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryReadiness::ListRecoveryGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryReadiness::ListResourceSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Route53RecoveryReadiness::ListRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
