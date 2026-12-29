module AWS::EFS::Paginators
  class DescribeAccessPoints
    include ::Iterator(::AWS::EFS::DescribeAccessPointsResponse)

    @input : ::AWS::EFS::DescribeAccessPointsRequest

    def initialize(@client : ::AWS::EFS::Client, input : ::AWS::EFS::DescribeAccessPointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_access_points(@input)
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

  class DescribeFileSystems
    include ::Iterator(::AWS::EFS::DescribeFileSystemsResponse)

    @input : ::AWS::EFS::DescribeFileSystemsRequest

    def initialize(@client : ::AWS::EFS::Client, input : ::AWS::EFS::DescribeFileSystemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_file_systems(@input)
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

  class DescribeMountTargets
    include ::Iterator(::AWS::EFS::DescribeMountTargetsResponse)

    @input : ::AWS::EFS::DescribeMountTargetsRequest

    def initialize(@client : ::AWS::EFS::Client, input : ::AWS::EFS::DescribeMountTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_mount_targets(@input)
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

  class DescribeReplicationConfigurations
    include ::Iterator(::AWS::EFS::DescribeReplicationConfigurationsResponse)

    @input : ::AWS::EFS::DescribeReplicationConfigurationsRequest

    def initialize(@client : ::AWS::EFS::Client, input : ::AWS::EFS::DescribeReplicationConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_replication_configurations(@input)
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

  class DescribeTags
    include ::Iterator(::AWS::EFS::DescribeTagsResponse)

    @input : ::AWS::EFS::DescribeTagsRequest

    def initialize(@client : ::AWS::EFS::Client, input : ::AWS::EFS::DescribeTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.describe_tags(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::EFS::ListTagsForResourceResponse)

    @input : ::AWS::EFS::ListTagsForResourceRequest

    def initialize(@client : ::AWS::EFS::Client, input : ::AWS::EFS::ListTagsForResourceRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags_for_resource(@input)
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

class AWS::EFS::DescribeAccessPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EFS::DescribeFileSystemsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EFS::DescribeMountTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EFS::DescribeReplicationConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::EFS::DescribeTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::EFS::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
