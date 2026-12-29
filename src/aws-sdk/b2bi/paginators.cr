module AWS::B2bi::Paginators
  class ListCapabilities
    include ::Iterator(::AWS::B2bi::ListCapabilitiesResponse)

    @input : ::AWS::B2bi::ListCapabilitiesRequest

    def initialize(@client : ::AWS::B2bi::Client, input : ::AWS::B2bi::ListCapabilitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_capabilities(@input)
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

  class ListPartnerships
    include ::Iterator(::AWS::B2bi::ListPartnershipsResponse)

    @input : ::AWS::B2bi::ListPartnershipsRequest

    def initialize(@client : ::AWS::B2bi::Client, input : ::AWS::B2bi::ListPartnershipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_partnerships(@input)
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

  class ListProfiles
    include ::Iterator(::AWS::B2bi::ListProfilesResponse)

    @input : ::AWS::B2bi::ListProfilesRequest

    def initialize(@client : ::AWS::B2bi::Client, input : ::AWS::B2bi::ListProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_profiles(@input)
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

  class ListTransformers
    include ::Iterator(::AWS::B2bi::ListTransformersResponse)

    @input : ::AWS::B2bi::ListTransformersRequest

    def initialize(@client : ::AWS::B2bi::Client, input : ::AWS::B2bi::ListTransformersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_transformers(@input)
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

class AWS::B2bi::ListCapabilitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::B2bi::ListPartnershipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::B2bi::ListProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::B2bi::ListTransformersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
