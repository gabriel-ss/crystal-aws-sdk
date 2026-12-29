module AWS::Snowball::Paginators
  class DescribeAddresses
    include ::Iterator(::AWS::Snowball::DescribeAddressesResponse)

    @input : ::AWS::Snowball::DescribeAddressesRequest

    def initialize(@client : ::AWS::Snowball::Client, input : ::AWS::Snowball::DescribeAddressesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_addresses(@input)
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

  class ListClusterJobs
    include ::Iterator(::AWS::Snowball::ListClusterJobsResponse)

    @input : ::AWS::Snowball::ListClusterJobsRequest

    def initialize(@client : ::AWS::Snowball::Client, input : ::AWS::Snowball::ListClusterJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_cluster_jobs(@input)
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

  class ListClusters
    include ::Iterator(::AWS::Snowball::ListClustersResponse)

    @input : ::AWS::Snowball::ListClustersRequest

    def initialize(@client : ::AWS::Snowball::Client, input : ::AWS::Snowball::ListClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_clusters(@input)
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

  class ListCompatibleImages
    include ::Iterator(::AWS::Snowball::ListCompatibleImagesResponse)

    @input : ::AWS::Snowball::ListCompatibleImagesRequest

    def initialize(@client : ::AWS::Snowball::Client, input : ::AWS::Snowball::ListCompatibleImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_compatible_images(@input)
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

  class ListJobs
    include ::Iterator(::AWS::Snowball::ListJobsResponse)

    @input : ::AWS::Snowball::ListJobsRequest

    def initialize(@client : ::AWS::Snowball::Client, input : ::AWS::Snowball::ListJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_jobs(@input)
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

  class ListLongTermPricing
    include ::Iterator(::AWS::Snowball::ListLongTermPricingResponse)

    @input : ::AWS::Snowball::ListLongTermPricingRequest

    def initialize(@client : ::AWS::Snowball::Client, input : ::AWS::Snowball::ListLongTermPricingRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_long_term_pricing(@input)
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

  class ListPickupLocations
    include ::Iterator(::AWS::Snowball::ListPickupLocationsResponse)

    @input : ::AWS::Snowball::ListPickupLocationsRequest

    def initialize(@client : ::AWS::Snowball::Client, input : ::AWS::Snowball::ListPickupLocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_pickup_locations(@input)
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

class AWS::Snowball::DescribeAddressesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Snowball::ListClusterJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Snowball::ListClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Snowball::ListCompatibleImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Snowball::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Snowball::ListLongTermPricingRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Snowball::ListPickupLocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
