module AWS::S3Control::Paginators
  class ListAccessGrants
    include ::Iterator(::AWS::S3Control::ListAccessGrantsResponse)

    @input : ::AWS::S3Control::ListAccessGrantsRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListAccessGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_grants(@input)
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

  class ListAccessGrantsInstances
    include ::Iterator(::AWS::S3Control::ListAccessGrantsInstancesResponse)

    @input : ::AWS::S3Control::ListAccessGrantsInstancesRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListAccessGrantsInstancesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_grants_instances(@input)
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

  class ListAccessGrantsLocations
    include ::Iterator(::AWS::S3Control::ListAccessGrantsLocationsResponse)

    @input : ::AWS::S3Control::ListAccessGrantsLocationsRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListAccessGrantsLocationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_grants_locations(@input)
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

  class ListAccessPoints
    include ::Iterator(::AWS::S3Control::ListAccessPointsResponse)

    @input : ::AWS::S3Control::ListAccessPointsRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListAccessPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_points(@input)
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

  class ListAccessPointsForDirectoryBuckets
    include ::Iterator(::AWS::S3Control::ListAccessPointsForDirectoryBucketsResponse)

    @input : ::AWS::S3Control::ListAccessPointsForDirectoryBucketsRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListAccessPointsForDirectoryBucketsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_points_for_directory_buckets(@input)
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

  class ListAccessPointsForObjectLambda
    include ::Iterator(::AWS::S3Control::ListAccessPointsForObjectLambdaResponse)

    @input : ::AWS::S3Control::ListAccessPointsForObjectLambdaRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListAccessPointsForObjectLambdaRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_points_for_object_lambda(@input)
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

  class ListCallerAccessGrants
    include ::Iterator(::AWS::S3Control::ListCallerAccessGrantsResponse)

    @input : ::AWS::S3Control::ListCallerAccessGrantsRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListCallerAccessGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_caller_access_grants(@input)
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
    include ::Iterator(::AWS::S3Control::ListJobsResponse)

    @input : ::AWS::S3Control::ListJobsRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListJobsRequest)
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

  class ListMultiRegionAccessPoints
    include ::Iterator(::AWS::S3Control::ListMultiRegionAccessPointsResponse)

    @input : ::AWS::S3Control::ListMultiRegionAccessPointsRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListMultiRegionAccessPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_multi_region_access_points(@input)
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

  class ListRegionalBuckets
    include ::Iterator(::AWS::S3Control::ListRegionalBucketsResponse)

    @input : ::AWS::S3Control::ListRegionalBucketsRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListRegionalBucketsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_regional_buckets(@input)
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

  class ListStorageLensConfigurations
    include ::Iterator(::AWS::S3Control::ListStorageLensConfigurationsResponse)

    @input : ::AWS::S3Control::ListStorageLensConfigurationsRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListStorageLensConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_storage_lens_configurations(@input)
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

  class ListStorageLensGroups
    include ::Iterator(::AWS::S3Control::ListStorageLensGroupsResponse)

    @input : ::AWS::S3Control::ListStorageLensGroupsRequest

    def initialize(@client : ::AWS::S3Control::Client, input : ::AWS::S3Control::ListStorageLensGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_storage_lens_groups(@input)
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

class AWS::S3Control::ListAccessGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListAccessGrantsInstancesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListAccessGrantsLocationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListAccessPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListAccessPointsForDirectoryBucketsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListAccessPointsForObjectLambdaRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListCallerAccessGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListMultiRegionAccessPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListRegionalBucketsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListStorageLensConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Control::ListStorageLensGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
