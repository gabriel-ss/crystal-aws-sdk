module AWS::ManagedBlockchain::Paginators
  class ListAccessors
    include ::Iterator(::AWS::ManagedBlockchain::ListAccessorsResponse)

    @input : ::AWS::ManagedBlockchain::ListAccessorsRequest

    def initialize(@client : ::AWS::ManagedBlockchain::Client, input : ::AWS::ManagedBlockchain::ListAccessorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_accessors(@input)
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

  class ListInvitations
    include ::Iterator(::AWS::ManagedBlockchain::ListInvitationsResponse)

    @input : ::AWS::ManagedBlockchain::ListInvitationsRequest

    def initialize(@client : ::AWS::ManagedBlockchain::Client, input : ::AWS::ManagedBlockchain::ListInvitationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_invitations(@input)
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

  class ListMembers
    include ::Iterator(::AWS::ManagedBlockchain::ListMembersResponse)

    @input : ::AWS::ManagedBlockchain::ListMembersRequest

    def initialize(@client : ::AWS::ManagedBlockchain::Client, input : ::AWS::ManagedBlockchain::ListMembersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_members(@input)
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

  class ListNetworks
    include ::Iterator(::AWS::ManagedBlockchain::ListNetworksResponse)

    @input : ::AWS::ManagedBlockchain::ListNetworksRequest

    def initialize(@client : ::AWS::ManagedBlockchain::Client, input : ::AWS::ManagedBlockchain::ListNetworksRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_networks(@input)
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

  class ListNodes
    include ::Iterator(::AWS::ManagedBlockchain::ListNodesResponse)

    @input : ::AWS::ManagedBlockchain::ListNodesRequest

    def initialize(@client : ::AWS::ManagedBlockchain::Client, input : ::AWS::ManagedBlockchain::ListNodesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_nodes(@input)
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

  class ListProposals
    include ::Iterator(::AWS::ManagedBlockchain::ListProposalsResponse)

    @input : ::AWS::ManagedBlockchain::ListProposalsRequest

    def initialize(@client : ::AWS::ManagedBlockchain::Client, input : ::AWS::ManagedBlockchain::ListProposalsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_proposals(@input)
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

  class ListProposalVotes
    include ::Iterator(::AWS::ManagedBlockchain::ListProposalVotesResponse)

    @input : ::AWS::ManagedBlockchain::ListProposalVotesRequest

    def initialize(@client : ::AWS::ManagedBlockchain::Client, input : ::AWS::ManagedBlockchain::ListProposalVotesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_proposal_votes(@input)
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

class AWS::ManagedBlockchain::ListAccessorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ManagedBlockchain::ListInvitationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ManagedBlockchain::ListMembersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ManagedBlockchain::ListNetworksRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ManagedBlockchain::ListNodesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ManagedBlockchain::ListProposalsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ManagedBlockchain::ListProposalVotesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
