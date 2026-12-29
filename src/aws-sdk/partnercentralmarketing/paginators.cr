module AWS::PartnerCentralMarketing::Paginators
  class ListSocialConnections
    include ::Iterator(::AWS::PartnerCentralMarketing::ListSocialConnectionsResponse)

    @input : ::AWS::PartnerCentralMarketing::ListSocialConnectionsRequest

    def initialize(@client : ::AWS::PartnerCentralMarketing::Client, input : ::AWS::PartnerCentralMarketing::ListSocialConnectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_social_connections(@input)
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

  class SearchCampaignTemplates
    include ::Iterator(::AWS::PartnerCentralMarketing::SearchCampaignTemplatesResponse)

    @input : ::AWS::PartnerCentralMarketing::SearchCampaignTemplatesRequest

    def initialize(@client : ::AWS::PartnerCentralMarketing::Client, input : ::AWS::PartnerCentralMarketing::SearchCampaignTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_campaign_templates(@input)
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

  class ListCampaigns
    include ::Iterator(::AWS::PartnerCentralMarketing::ListCampaignsResponse)

    @input : ::AWS::PartnerCentralMarketing::ListCampaignsRequest

    def initialize(@client : ::AWS::PartnerCentralMarketing::Client, input : ::AWS::PartnerCentralMarketing::ListCampaignsRequest)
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

  class ListCampaignAssets
    include ::Iterator(::AWS::PartnerCentralMarketing::ListCampaignAssetsResponse)

    @input : ::AWS::PartnerCentralMarketing::ListCampaignAssetsRequest

    def initialize(@client : ::AWS::PartnerCentralMarketing::Client, input : ::AWS::PartnerCentralMarketing::ListCampaignAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_campaign_assets(@input)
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

class AWS::PartnerCentralMarketing::ListSocialConnectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralMarketing::SearchCampaignTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralMarketing::ListCampaignsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::PartnerCentralMarketing::ListCampaignAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
