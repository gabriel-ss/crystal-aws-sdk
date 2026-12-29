module AWS::PartnerCentralChannel::Paginators
  class ListChannelContracts
    include ::Iterator(::AWS::PartnerCentralChannel::ListChannelContractsResponse)

    @input : ::AWS::PartnerCentralChannel::ListChannelContractsRequest

    def initialize(@client : ::AWS::PartnerCentralChannel::Client, input : ::AWS::PartnerCentralChannel::ListChannelContractsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_contracts(@input)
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

  class ListChannelHandshakes
    include ::Iterator(::AWS::PartnerCentralChannel::ListChannelHandshakesResponse)

    @input : ::AWS::PartnerCentralChannel::ListChannelHandshakesRequest

    def initialize(@client : ::AWS::PartnerCentralChannel::Client, input : ::AWS::PartnerCentralChannel::ListChannelHandshakesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_handshakes(@input)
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

  class ListProgramManagementAccounts
    include ::Iterator(::AWS::PartnerCentralChannel::ListProgramManagementAccountsResponse)

    @input : ::AWS::PartnerCentralChannel::ListProgramManagementAccountsRequest

    def initialize(@client : ::AWS::PartnerCentralChannel::Client, input : ::AWS::PartnerCentralChannel::ListProgramManagementAccountsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_program_management_accounts(@input)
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

  class ListRelationships
    include ::Iterator(::AWS::PartnerCentralChannel::ListRelationshipsResponse)

    @input : ::AWS::PartnerCentralChannel::ListRelationshipsRequest

    def initialize(@client : ::AWS::PartnerCentralChannel::Client, input : ::AWS::PartnerCentralChannel::ListRelationshipsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_relationships(@input)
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

class AWS::PartnerCentralChannel::ListChannelContractsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralChannel::ListChannelHandshakesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralChannel::ListProgramManagementAccountsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralChannel::ListRelationshipsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
