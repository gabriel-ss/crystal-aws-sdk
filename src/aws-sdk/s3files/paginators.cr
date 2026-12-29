module AWS::S3Files::Paginators
  class ListAccessPoints
    include ::Iterator(::AWS::S3Files::ListAccessPointsResponse)

    @input : ::AWS::S3Files::ListAccessPointsRequest

    def initialize(@client : ::AWS::S3Files::Client, input : ::AWS::S3Files::ListAccessPointsRequest)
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

  class ListFileSystems
    include ::Iterator(::AWS::S3Files::ListFileSystemsResponse)

    @input : ::AWS::S3Files::ListFileSystemsRequest

    def initialize(@client : ::AWS::S3Files::Client, input : ::AWS::S3Files::ListFileSystemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_file_systems(@input)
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

  class ListMountTargets
    include ::Iterator(::AWS::S3Files::ListMountTargetsResponse)

    @input : ::AWS::S3Files::ListMountTargetsRequest

    def initialize(@client : ::AWS::S3Files::Client, input : ::AWS::S3Files::ListMountTargetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_mount_targets(@input)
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

  class ListTagsForResource
    include ::Iterator(::AWS::S3Files::ListTagsForResourceResponse)

    @input : ::AWS::S3Files::ListTagsForResourceRequest

    def initialize(@client : ::AWS::S3Files::Client, input : ::AWS::S3Files::ListTagsForResourceRequest)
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

class AWS::S3Files::ListAccessPointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Files::ListFileSystemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Files::ListMountTargetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::S3Files::ListTagsForResourceRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
