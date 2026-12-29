module AWS::MigrationHubConfig::Paginators
  class DescribeHomeRegionControls
    include ::Iterator(::AWS::MigrationHubConfig::DescribeHomeRegionControlsResponse)

    @input : ::AWS::MigrationHubConfig::DescribeHomeRegionControlsRequest

    def initialize(@client : ::AWS::MigrationHubConfig::Client, input : ::AWS::MigrationHubConfig::DescribeHomeRegionControlsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_home_region_controls(@input)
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

class AWS::MigrationHubConfig::DescribeHomeRegionControlsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
