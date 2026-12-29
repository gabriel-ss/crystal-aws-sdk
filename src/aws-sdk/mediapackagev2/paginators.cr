module AWS::MediaPackageV2::Paginators
  class ListChannelGroups
    include ::Iterator(::AWS::MediaPackageV2::ListChannelGroupsResponse)

    @input : ::AWS::MediaPackageV2::ListChannelGroupsRequest

    def initialize(@client : ::AWS::MediaPackageV2::Client, input : ::AWS::MediaPackageV2::ListChannelGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channel_groups(@input)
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

  class ListChannels
    include ::Iterator(::AWS::MediaPackageV2::ListChannelsResponse)

    @input : ::AWS::MediaPackageV2::ListChannelsRequest

    def initialize(@client : ::AWS::MediaPackageV2::Client, input : ::AWS::MediaPackageV2::ListChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channels(@input)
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

  class ListOriginEndpoints
    include ::Iterator(::AWS::MediaPackageV2::ListOriginEndpointsResponse)

    @input : ::AWS::MediaPackageV2::ListOriginEndpointsRequest

    def initialize(@client : ::AWS::MediaPackageV2::Client, input : ::AWS::MediaPackageV2::ListOriginEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_origin_endpoints(@input)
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

  class ListHarvestJobs
    include ::Iterator(::AWS::MediaPackageV2::ListHarvestJobsResponse)

    @input : ::AWS::MediaPackageV2::ListHarvestJobsRequest

    def initialize(@client : ::AWS::MediaPackageV2::Client, input : ::AWS::MediaPackageV2::ListHarvestJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_harvest_jobs(@input)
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

class AWS::MediaPackageV2::ListChannelGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaPackageV2::ListChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaPackageV2::ListOriginEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaPackageV2::ListHarvestJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
