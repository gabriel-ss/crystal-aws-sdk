module AWS::AppStream::Paginators
  class DescribeAppBlockBuilderAppBlockAssociations
    include ::Iterator(::AWS::AppStream::DescribeAppBlockBuilderAppBlockAssociationsResponse)

    @input : ::AWS::AppStream::DescribeAppBlockBuilderAppBlockAssociationsRequest

    def initialize(@client : ::AWS::AppStream::Client, input : ::AWS::AppStream::DescribeAppBlockBuilderAppBlockAssociationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_app_block_builder_app_block_associations(@input)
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

  class DescribeAppBlockBuilders
    include ::Iterator(::AWS::AppStream::DescribeAppBlockBuildersResponse)

    @input : ::AWS::AppStream::DescribeAppBlockBuildersRequest

    def initialize(@client : ::AWS::AppStream::Client, input : ::AWS::AppStream::DescribeAppBlockBuildersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_app_block_builders(@input)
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

  class DescribeImagePermissions
    include ::Iterator(::AWS::AppStream::DescribeImagePermissionsResponse)

    @input : ::AWS::AppStream::DescribeImagePermissionsRequest

    def initialize(@client : ::AWS::AppStream::Client, input : ::AWS::AppStream::DescribeImagePermissionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_image_permissions(@input)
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

  class DescribeImages
    include ::Iterator(::AWS::AppStream::DescribeImagesResponse)

    @input : ::AWS::AppStream::DescribeImagesRequest

    def initialize(@client : ::AWS::AppStream::Client, input : ::AWS::AppStream::DescribeImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_images(@input)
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

class AWS::AppStream::DescribeAppBlockBuilderAppBlockAssociationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppStream::DescribeAppBlockBuildersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppStream::DescribeImagePermissionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppStream::DescribeImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
