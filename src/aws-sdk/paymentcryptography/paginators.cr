module AWS::PaymentCryptography::Paginators
  class ListTagsForResource
    include ::Iterator(::AWS::PaymentCryptography::ListTagsForResourceResponse)

    @input : ::AWS::PaymentCryptography::ListTagsForResourceRequest

    def initialize(@client : ::AWS::PaymentCryptography::Client, input : ::AWS::PaymentCryptography::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

  class ListAliases
    include ::Iterator(::AWS::PaymentCryptography::ListAliasesResponse)

    @input : ::AWS::PaymentCryptography::ListAliasesRequest

    def initialize(@client : ::AWS::PaymentCryptography::Client, input : ::AWS::PaymentCryptography::ListAliasesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_aliases(@input)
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

  class ListKeys
    include ::Iterator(::AWS::PaymentCryptography::ListKeysResponse)

    @input : ::AWS::PaymentCryptography::ListKeysRequest

    def initialize(@client : ::AWS::PaymentCryptography::Client, input : ::AWS::PaymentCryptography::ListKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_keys(@input)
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

class AWS::PaymentCryptography::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PaymentCryptography::ListAliasesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PaymentCryptography::ListKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
