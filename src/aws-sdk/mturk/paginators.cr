module AWS::MTurk::Paginators
  class ListAssignmentsForHIT
    include ::Iterator(::AWS::MTurk::ListAssignmentsForHITResponse)

    @input : ::AWS::MTurk::ListAssignmentsForHITRequest

    def initialize(@client : ::AWS::MTurk::Client, input : ::AWS::MTurk::ListAssignmentsForHITRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assignments_for_hit(@input)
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

  class ListBonusPayments
    include ::Iterator(::AWS::MTurk::ListBonusPaymentsResponse)

    @input : ::AWS::MTurk::ListBonusPaymentsRequest

    def initialize(@client : ::AWS::MTurk::Client, input : ::AWS::MTurk::ListBonusPaymentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_bonus_payments(@input)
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

  class ListHITs
    include ::Iterator(::AWS::MTurk::ListHITsResponse)

    @input : ::AWS::MTurk::ListHITsRequest

    def initialize(@client : ::AWS::MTurk::Client, input : ::AWS::MTurk::ListHITsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hi_ts(@input)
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

  class ListHITsForQualificationType
    include ::Iterator(::AWS::MTurk::ListHITsForQualificationTypeResponse)

    @input : ::AWS::MTurk::ListHITsForQualificationTypeRequest

    def initialize(@client : ::AWS::MTurk::Client, input : ::AWS::MTurk::ListHITsForQualificationTypeRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_hi_ts_for_qualification_type(@input)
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

  class ListQualificationRequests
    include ::Iterator(::AWS::MTurk::ListQualificationRequestsResponse)

    @input : ::AWS::MTurk::ListQualificationRequestsRequest

    def initialize(@client : ::AWS::MTurk::Client, input : ::AWS::MTurk::ListQualificationRequestsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_qualification_requests(@input)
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

  class ListQualificationTypes
    include ::Iterator(::AWS::MTurk::ListQualificationTypesResponse)

    @input : ::AWS::MTurk::ListQualificationTypesRequest

    def initialize(@client : ::AWS::MTurk::Client, input : ::AWS::MTurk::ListQualificationTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_qualification_types(@input)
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

  class ListReviewableHITs
    include ::Iterator(::AWS::MTurk::ListReviewableHITsResponse)

    @input : ::AWS::MTurk::ListReviewableHITsRequest

    def initialize(@client : ::AWS::MTurk::Client, input : ::AWS::MTurk::ListReviewableHITsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_reviewable_hi_ts(@input)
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

  class ListReviewPolicyResultsForHIT
    include ::Iterator(::AWS::MTurk::ListReviewPolicyResultsForHITResponse)

    @input : ::AWS::MTurk::ListReviewPolicyResultsForHITRequest

    def initialize(@client : ::AWS::MTurk::Client, input : ::AWS::MTurk::ListReviewPolicyResultsForHITRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_review_policy_results_for_hit(@input)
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

  class ListWorkerBlocks
    include ::Iterator(::AWS::MTurk::ListWorkerBlocksResponse)

    @input : ::AWS::MTurk::ListWorkerBlocksRequest

    def initialize(@client : ::AWS::MTurk::Client, input : ::AWS::MTurk::ListWorkerBlocksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_worker_blocks(@input)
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

  class ListWorkersWithQualificationType
    include ::Iterator(::AWS::MTurk::ListWorkersWithQualificationTypeResponse)

    @input : ::AWS::MTurk::ListWorkersWithQualificationTypeRequest

    def initialize(@client : ::AWS::MTurk::Client, input : ::AWS::MTurk::ListWorkersWithQualificationTypeRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_workers_with_qualification_type(@input)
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

class AWS::MTurk::ListAssignmentsForHITRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MTurk::ListBonusPaymentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MTurk::ListHITsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MTurk::ListHITsForQualificationTypeRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MTurk::ListQualificationRequestsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MTurk::ListQualificationTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MTurk::ListReviewableHITsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MTurk::ListReviewPolicyResultsForHITRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MTurk::ListWorkerBlocksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MTurk::ListWorkersWithQualificationTypeRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
