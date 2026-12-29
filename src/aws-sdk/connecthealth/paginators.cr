module AWS::ConnectHealth::Paginators
  class ListDatasets
    include ::Iterator(::AWS::ConnectHealth::ListDatasetsResponse)

    @input : ::AWS::ConnectHealth::ListDatasetsRequest

    def initialize(@client : ::AWS::ConnectHealth::Client, input : ::AWS::ConnectHealth::ListDatasetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_datasets(@input)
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

  class ListDomains
    include ::Iterator(::AWS::ConnectHealth::ListDomainsResponse)

    @input : ::AWS::ConnectHealth::ListDomainsRequest

    def initialize(@client : ::AWS::ConnectHealth::Client, input : ::AWS::ConnectHealth::ListDomainsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domains(@input)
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

  class ListSubscriptions
    include ::Iterator(::AWS::ConnectHealth::ListSubscriptionsResponse)

    @input : ::AWS::ConnectHealth::ListSubscriptionsRequest

    def initialize(@client : ::AWS::ConnectHealth::Client, input : ::AWS::ConnectHealth::ListSubscriptionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_subscriptions(@input)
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

class AWS::ConnectHealth::ListDatasetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectHealth::ListDomainsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectHealth::ListSubscriptionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
