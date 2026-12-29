module AWS::Payments::Paginators
  class GetAccountBalance
    include ::Iterator(::AWS::Payments::GetAccountBalanceResponse)

    @input : ::AWS::Payments::GetAccountBalanceRequest

    def initialize(@client : ::AWS::Payments::Client, input : ::AWS::Payments::GetAccountBalanceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_account_balance(@input)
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

  class ListFinancialRecords
    include ::Iterator(::AWS::Payments::ListFinancialRecordsResponse)

    @input : ::AWS::Payments::ListFinancialRecordsRequest

    def initialize(@client : ::AWS::Payments::Client, input : ::AWS::Payments::ListFinancialRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_financial_records(@input)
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

  class ListPaymentInstruments
    include ::Iterator(::AWS::Payments::ListPaymentInstrumentsResponse)

    @input : ::AWS::Payments::ListPaymentInstrumentsRequest

    def initialize(@client : ::AWS::Payments::Client, input : ::AWS::Payments::ListPaymentInstrumentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_payment_instruments(@input)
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

class AWS::Payments::GetAccountBalanceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Payments::ListFinancialRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Payments::ListPaymentInstrumentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
