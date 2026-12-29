module AWS::ServiceQuotas::Paginators
  class ListAWSDefaultServiceQuotas
    include ::Iterator(::AWS::ServiceQuotas::ListAWSDefaultServiceQuotasResponse)

    @input : ::AWS::ServiceQuotas::ListAWSDefaultServiceQuotasRequest

    def initialize(@client : ::AWS::ServiceQuotas::Client, input : ::AWS::ServiceQuotas::ListAWSDefaultServiceQuotasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aws_default_service_quotas(@input)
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

  class ListRequestedServiceQuotaChangeHistory
    include ::Iterator(::AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryResponse)

    @input : ::AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryRequest

    def initialize(@client : ::AWS::ServiceQuotas::Client, input : ::AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_requested_service_quota_change_history(@input)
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

  class ListRequestedServiceQuotaChangeHistoryByQuota
    include ::Iterator(::AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryByQuotaResponse)

    @input : ::AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryByQuotaRequest

    def initialize(@client : ::AWS::ServiceQuotas::Client, input : ::AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryByQuotaRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_requested_service_quota_change_history_by_quota(@input)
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

  class ListServiceQuotaIncreaseRequestsInTemplate
    include ::Iterator(::AWS::ServiceQuotas::ListServiceQuotaIncreaseRequestsInTemplateResponse)

    @input : ::AWS::ServiceQuotas::ListServiceQuotaIncreaseRequestsInTemplateRequest

    def initialize(@client : ::AWS::ServiceQuotas::Client, input : ::AWS::ServiceQuotas::ListServiceQuotaIncreaseRequestsInTemplateRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_quota_increase_requests_in_template(@input)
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

  class ListServiceQuotas
    include ::Iterator(::AWS::ServiceQuotas::ListServiceQuotasResponse)

    @input : ::AWS::ServiceQuotas::ListServiceQuotasRequest

    def initialize(@client : ::AWS::ServiceQuotas::Client, input : ::AWS::ServiceQuotas::ListServiceQuotasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_service_quotas(@input)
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

  class ListServices
    include ::Iterator(::AWS::ServiceQuotas::ListServicesResponse)

    @input : ::AWS::ServiceQuotas::ListServicesRequest

    def initialize(@client : ::AWS::ServiceQuotas::Client, input : ::AWS::ServiceQuotas::ListServicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_services(@input)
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

class AWS::ServiceQuotas::ListAWSDefaultServiceQuotasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryByQuotaRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceQuotas::ListServiceQuotaIncreaseRequestsInTemplateRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceQuotas::ListServiceQuotasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ServiceQuotas::ListServicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
