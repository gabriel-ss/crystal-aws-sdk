module AWS::StorageGateway::Paginators
  class DescribeTapeArchives
    include ::Iterator(::AWS::StorageGateway::DescribeTapeArchivesResponse)

    @input : ::AWS::StorageGateway::DescribeTapeArchivesRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::DescribeTapeArchivesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_tape_archives(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeTapeRecoveryPoints
    include ::Iterator(::AWS::StorageGateway::DescribeTapeRecoveryPointsResponse)

    @input : ::AWS::StorageGateway::DescribeTapeRecoveryPointsRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::DescribeTapeRecoveryPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_tape_recovery_points(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeTapes
    include ::Iterator(::AWS::StorageGateway::DescribeTapesResponse)

    @input : ::AWS::StorageGateway::DescribeTapesRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::DescribeTapesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_tapes(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class DescribeVTLDevices
    include ::Iterator(::AWS::StorageGateway::DescribeVTLDevicesResponse)

    @input : ::AWS::StorageGateway::DescribeVTLDevicesRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::DescribeVTLDevicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_vtl_devices(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListCacheReports
    include ::Iterator(::AWS::StorageGateway::ListCacheReportsResponse)

    @input : ::AWS::StorageGateway::ListCacheReportsRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::ListCacheReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_cache_reports(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListFileShares
    include ::Iterator(::AWS::StorageGateway::ListFileSharesResponse)

    @input : ::AWS::StorageGateway::ListFileSharesRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::ListFileSharesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_file_shares(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListFileSystemAssociations
    include ::Iterator(::AWS::StorageGateway::ListFileSystemAssociationsResponse)

    @input : ::AWS::StorageGateway::ListFileSystemAssociationsRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::ListFileSystemAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_file_system_associations(@input)
      next_token = output.next_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListGateways
    include ::Iterator(::AWS::StorageGateway::ListGatewaysResponse)

    @input : ::AWS::StorageGateway::ListGatewaysRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::ListGatewaysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_gateways(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListTagsForResource
    include ::Iterator(::AWS::StorageGateway::ListTagsForResourceResponse)

    @input : ::AWS::StorageGateway::ListTagsForResourceRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_tags_for_resource(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListTapePools
    include ::Iterator(::AWS::StorageGateway::ListTapePoolsResponse)

    @input : ::AWS::StorageGateway::ListTapePoolsRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::ListTapePoolsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_tape_pools(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListTapes
    include ::Iterator(::AWS::StorageGateway::ListTapesResponse)

    @input : ::AWS::StorageGateway::ListTapesRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::ListTapesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_tapes(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end

  class ListVolumes
    include ::Iterator(::AWS::StorageGateway::ListVolumesResponse)

    @input : ::AWS::StorageGateway::ListVolumesRequest

    def initialize(@client : ::AWS::StorageGateway::Client, input : ::AWS::StorageGateway::ListVolumesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_volumes(@input)
      next_token = output.marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.marker = next_token
      end
      output
    end
  end
end

class AWS::StorageGateway::DescribeTapeArchivesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::DescribeTapeRecoveryPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::DescribeTapesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::DescribeVTLDevicesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::ListCacheReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::ListFileSharesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::ListFileSystemAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::ListGatewaysRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::ListTapePoolsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::ListTapesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::StorageGateway::ListVolumesRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
