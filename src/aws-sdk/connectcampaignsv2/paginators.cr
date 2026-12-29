module AWS::ConnectCampaignsV2::Paginators
  class ListCampaigns
    include ::Iterator(::AWS::ConnectCampaignsV2::ListCampaignsResponse)

    @input : ::AWS::ConnectCampaignsV2::ListCampaignsRequest

    def initialize(@client : ::AWS::ConnectCampaignsV2::Client, input : ::AWS::ConnectCampaignsV2::ListCampaignsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_campaigns(@input)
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

  class ListConnectInstanceIntegrations
    include ::Iterator(::AWS::ConnectCampaignsV2::ListConnectInstanceIntegrationsResponse)

    @input : ::AWS::ConnectCampaignsV2::ListConnectInstanceIntegrationsRequest

    def initialize(@client : ::AWS::ConnectCampaignsV2::Client, input : ::AWS::ConnectCampaignsV2::ListConnectInstanceIntegrationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_connect_instance_integrations(@input)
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

class AWS::ConnectCampaignsV2::ListCampaignsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ConnectCampaignsV2::ListConnectInstanceIntegrationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
