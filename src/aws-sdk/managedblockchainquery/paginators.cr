module AWS::ManagedBlockchainQuery::Paginators
  class ListAssetContracts
    include ::Iterator(::AWS::ManagedBlockchainQuery::ListAssetContractsResponse)

    @input : ::AWS::ManagedBlockchainQuery::ListAssetContractsRequest

    def initialize(@client : ::AWS::ManagedBlockchainQuery::Client, input : ::AWS::ManagedBlockchainQuery::ListAssetContractsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_asset_contracts(@input)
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

  class ListFilteredTransactionEvents
    include ::Iterator(::AWS::ManagedBlockchainQuery::ListFilteredTransactionEventsResponse)

    @input : ::AWS::ManagedBlockchainQuery::ListFilteredTransactionEventsRequest

    def initialize(@client : ::AWS::ManagedBlockchainQuery::Client, input : ::AWS::ManagedBlockchainQuery::ListFilteredTransactionEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_filtered_transaction_events(@input)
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

  class ListTokenBalances
    include ::Iterator(::AWS::ManagedBlockchainQuery::ListTokenBalancesResponse)

    @input : ::AWS::ManagedBlockchainQuery::ListTokenBalancesRequest

    def initialize(@client : ::AWS::ManagedBlockchainQuery::Client, input : ::AWS::ManagedBlockchainQuery::ListTokenBalancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_token_balances(@input)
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

  class ListTransactionEvents
    include ::Iterator(::AWS::ManagedBlockchainQuery::ListTransactionEventsResponse)

    @input : ::AWS::ManagedBlockchainQuery::ListTransactionEventsRequest

    def initialize(@client : ::AWS::ManagedBlockchainQuery::Client, input : ::AWS::ManagedBlockchainQuery::ListTransactionEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_transaction_events(@input)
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

  class ListTransactions
    include ::Iterator(::AWS::ManagedBlockchainQuery::ListTransactionsResponse)

    @input : ::AWS::ManagedBlockchainQuery::ListTransactionsRequest

    def initialize(@client : ::AWS::ManagedBlockchainQuery::Client, input : ::AWS::ManagedBlockchainQuery::ListTransactionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_transactions(@input)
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

class AWS::ManagedBlockchainQuery::ListAssetContractsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ManagedBlockchainQuery::ListFilteredTransactionEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ManagedBlockchainQuery::ListTokenBalancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ManagedBlockchainQuery::ListTransactionEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ManagedBlockchainQuery::ListTransactionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
