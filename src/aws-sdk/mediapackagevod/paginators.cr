module AWS::MediaPackageVod::Paginators
  class ListAssets
    include ::Iterator(::AWS::MediaPackageVod::ListAssetsResponse)

    @input : ::AWS::MediaPackageVod::ListAssetsRequest

    def initialize(@client : ::AWS::MediaPackageVod::Client, input : ::AWS::MediaPackageVod::ListAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_assets(@input)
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

  class ListPackagingConfigurations
    include ::Iterator(::AWS::MediaPackageVod::ListPackagingConfigurationsResponse)

    @input : ::AWS::MediaPackageVod::ListPackagingConfigurationsRequest

    def initialize(@client : ::AWS::MediaPackageVod::Client, input : ::AWS::MediaPackageVod::ListPackagingConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_packaging_configurations(@input)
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

  class ListPackagingGroups
    include ::Iterator(::AWS::MediaPackageVod::ListPackagingGroupsResponse)

    @input : ::AWS::MediaPackageVod::ListPackagingGroupsRequest

    def initialize(@client : ::AWS::MediaPackageVod::Client, input : ::AWS::MediaPackageVod::ListPackagingGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_packaging_groups(@input)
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

class AWS::MediaPackageVod::ListAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaPackageVod::ListPackagingConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaPackageVod::ListPackagingGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
