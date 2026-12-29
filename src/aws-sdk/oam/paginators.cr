module AWS::OAM::Paginators
  class ListAttachedLinks
    include ::Iterator(::AWS::OAM::ListAttachedLinksResponse)

    @input : ::AWS::OAM::ListAttachedLinksRequest

    def initialize(@client : ::AWS::OAM::Client, input : ::AWS::OAM::ListAttachedLinksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attached_links(@input)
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

  class ListLinks
    include ::Iterator(::AWS::OAM::ListLinksResponse)

    @input : ::AWS::OAM::ListLinksRequest

    def initialize(@client : ::AWS::OAM::Client, input : ::AWS::OAM::ListLinksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_links(@input)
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

  class ListSinks
    include ::Iterator(::AWS::OAM::ListSinksResponse)

    @input : ::AWS::OAM::ListSinksRequest

    def initialize(@client : ::AWS::OAM::Client, input : ::AWS::OAM::ListSinksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_sinks(@input)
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

class AWS::OAM::ListAttachedLinksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OAM::ListLinksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OAM::ListSinksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
