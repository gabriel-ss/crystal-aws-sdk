module AWS::ResourceGroupsTaggingAPI::Paginators
  class GetComplianceSummary
    include ::Iterator(::AWS::ResourceGroupsTaggingAPI::GetComplianceSummaryResponse)

    @input : ::AWS::ResourceGroupsTaggingAPI::GetComplianceSummaryRequest

    def initialize(@client : ::AWS::ResourceGroupsTaggingAPI::Client, input : ::AWS::ResourceGroupsTaggingAPI::GetComplianceSummaryRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.pagination_token
      output = @client.get_compliance_summary(@input)
      next_token = output.pagination_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.pagination_token = next_token
      end
      output
    end
  end

  class GetResources
    include ::Iterator(::AWS::ResourceGroupsTaggingAPI::GetResourcesResponse)

    @input : ::AWS::ResourceGroupsTaggingAPI::GetResourcesRequest

    def initialize(@client : ::AWS::ResourceGroupsTaggingAPI::Client, input : ::AWS::ResourceGroupsTaggingAPI::GetResourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.pagination_token
      output = @client.get_resources(@input)
      next_token = output.pagination_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.pagination_token = next_token
      end
      output
    end
  end

  class GetTagKeys
    include ::Iterator(::AWS::ResourceGroupsTaggingAPI::GetTagKeysResponse)

    @input : ::AWS::ResourceGroupsTaggingAPI::GetTagKeysRequest

    def initialize(@client : ::AWS::ResourceGroupsTaggingAPI::Client, input : ::AWS::ResourceGroupsTaggingAPI::GetTagKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.pagination_token
      output = @client.get_tag_keys(@input)
      next_token = output.pagination_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.pagination_token = next_token
      end
      output
    end
  end

  class GetTagValues
    include ::Iterator(::AWS::ResourceGroupsTaggingAPI::GetTagValuesResponse)

    @input : ::AWS::ResourceGroupsTaggingAPI::GetTagValuesRequest

    def initialize(@client : ::AWS::ResourceGroupsTaggingAPI::Client, input : ::AWS::ResourceGroupsTaggingAPI::GetTagValuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.pagination_token
      output = @client.get_tag_values(@input)
      next_token = output.pagination_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.pagination_token = next_token
      end
      output
    end
  end

  class ListRequiredTags
    include ::Iterator(::AWS::ResourceGroupsTaggingAPI::ListRequiredTagsResponse)

    @input : ::AWS::ResourceGroupsTaggingAPI::ListRequiredTagsRequest

    def initialize(@client : ::AWS::ResourceGroupsTaggingAPI::Client, input : ::AWS::ResourceGroupsTaggingAPI::ListRequiredTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_required_tags(@input)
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

class AWS::ResourceGroupsTaggingAPI::GetComplianceSummaryRequest
  # Paginator-only setter for the `inputToken` field.
  def pagination_token=(value : ::String?)
    @pagination_token = value
  end
end

class AWS::ResourceGroupsTaggingAPI::GetResourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def pagination_token=(value : ::String?)
    @pagination_token = value
  end
end

class AWS::ResourceGroupsTaggingAPI::GetTagKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def pagination_token=(value : ::String?)
    @pagination_token = value
  end
end

class AWS::ResourceGroupsTaggingAPI::GetTagValuesRequest
  # Paginator-only setter for the `inputToken` field.
  def pagination_token=(value : ::String?)
    @pagination_token = value
  end
end

class AWS::ResourceGroupsTaggingAPI::ListRequiredTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
