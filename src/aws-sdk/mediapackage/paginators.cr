module AWS::MediaPackage::Paginators
  class ListChannels
    include ::Iterator(::AWS::MediaPackage::ListChannelsResponse)

    @input : ::AWS::MediaPackage::ListChannelsRequest

    def initialize(@client : ::AWS::MediaPackage::Client, input : ::AWS::MediaPackage::ListChannelsRequest)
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

  class ListHarvestJobs
    include ::Iterator(::AWS::MediaPackage::ListHarvestJobsResponse)

    @input : ::AWS::MediaPackage::ListHarvestJobsRequest

    def initialize(@client : ::AWS::MediaPackage::Client, input : ::AWS::MediaPackage::ListHarvestJobsRequest)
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

  class ListOriginEndpoints
    include ::Iterator(::AWS::MediaPackage::ListOriginEndpointsResponse)

    @input : ::AWS::MediaPackage::ListOriginEndpointsRequest

    def initialize(@client : ::AWS::MediaPackage::Client, input : ::AWS::MediaPackage::ListOriginEndpointsRequest)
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
end

class AWS::MediaPackage::ListChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaPackage::ListHarvestJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaPackage::ListOriginEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
