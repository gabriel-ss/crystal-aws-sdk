module AWS::PcaConnectorScep::Paginators
  class ListChallengeMetadata
    include ::Iterator(::AWS::PcaConnectorScep::ListChallengeMetadataResponse)

    @input : ::AWS::PcaConnectorScep::ListChallengeMetadataRequest

    def initialize(@client : ::AWS::PcaConnectorScep::Client, input : ::AWS::PcaConnectorScep::ListChallengeMetadataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_challenge_metadata(@input)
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

  class ListConnectors
    include ::Iterator(::AWS::PcaConnectorScep::ListConnectorsResponse)

    @input : ::AWS::PcaConnectorScep::ListConnectorsRequest

    def initialize(@client : ::AWS::PcaConnectorScep::Client, input : ::AWS::PcaConnectorScep::ListConnectorsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connectors(@input)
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

class AWS::PcaConnectorScep::ListChallengeMetadataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PcaConnectorScep::ListConnectorsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
