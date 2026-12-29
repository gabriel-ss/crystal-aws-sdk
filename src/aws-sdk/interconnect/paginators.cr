module AWS::Interconnect::Paginators
  class ListAttachPoints
    include ::Iterator(::AWS::Interconnect::ListAttachPointsResponse)

    @input : ::AWS::Interconnect::ListAttachPointsRequest

    def initialize(@client : ::AWS::Interconnect::Client, input : ::AWS::Interconnect::ListAttachPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_attach_points(@input)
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

  class ListConnections
    include ::Iterator(::AWS::Interconnect::ListConnectionsResponse)

    @input : ::AWS::Interconnect::ListConnectionsRequest

    def initialize(@client : ::AWS::Interconnect::Client, input : ::AWS::Interconnect::ListConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connections(@input)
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

  class ListEnvironments
    include ::Iterator(::AWS::Interconnect::ListEnvironmentsResponse)

    @input : ::AWS::Interconnect::ListEnvironmentsRequest

    def initialize(@client : ::AWS::Interconnect::Client, input : ::AWS::Interconnect::ListEnvironmentsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_environments(@input)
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

  class ListPartnerAvailabilitySearches
    include ::Iterator(::AWS::Interconnect::ListPartnerAvailabilitySearchesResponse)

    @input : ::AWS::Interconnect::ListPartnerAvailabilitySearchesRequest

    def initialize(@client : ::AWS::Interconnect::Client, input : ::AWS::Interconnect::ListPartnerAvailabilitySearchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_partner_availability_searches(@input)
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

class AWS::Interconnect::ListAttachPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Interconnect::ListConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Interconnect::ListEnvironmentsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Interconnect::ListPartnerAvailabilitySearchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
