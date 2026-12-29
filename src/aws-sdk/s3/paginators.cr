module AWS::S3::Paginators
  class ListBuckets
    include ::Iterator(::AWS::S3::ListBucketsResponse)

    @input : ::AWS::S3::ListBucketsRequest

    def initialize(@client : ::AWS::S3::Client, input : ::AWS::S3::ListBucketsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.continuation_token
      output = @client.list_buckets(@input)
      next_token = output.continuation_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.continuation_token = next_token
      end
      output
    end
  end

  class ListDirectoryBuckets
    include ::Iterator(::AWS::S3::ListDirectoryBucketsResponse)

    @input : ::AWS::S3::ListDirectoryBucketsRequest

    def initialize(@client : ::AWS::S3::Client, input : ::AWS::S3::ListDirectoryBucketsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.continuation_token
      output = @client.list_directory_buckets(@input)
      next_token = output.continuation_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.continuation_token = next_token
      end
      output
    end
  end

  class ListObjectAnnotations
    include ::Iterator(::AWS::S3::ListObjectAnnotationsResponse)

    @input : ::AWS::S3::ListObjectAnnotationsRequest

    def initialize(@client : ::AWS::S3::Client, input : ::AWS::S3::ListObjectAnnotationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.continuation_token
      output = @client.list_object_annotations(@input)
      next_token = output.next_continuation_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.continuation_token = next_token
      end
      output
    end
  end

  class ListObjectsV2
    include ::Iterator(::AWS::S3::ListObjectsV2Response)

    @input : ::AWS::S3::ListObjectsV2Request

    def initialize(@client : ::AWS::S3::Client, input : ::AWS::S3::ListObjectsV2Request)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.continuation_token
      output = @client.list_objects_v2(@input)
      next_token = output.next_continuation_token
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.continuation_token = next_token
      end
      output
    end
  end

  class ListParts
    include ::Iterator(::AWS::S3::ListPartsResponse)

    @input : ::AWS::S3::ListPartsRequest

    def initialize(@client : ::AWS::S3::Client, input : ::AWS::S3::ListPartsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.part_number_marker
      output = @client.list_parts(@input)
      next_token = output.next_part_number_marker
      if output.responds_to?(:is_truncated) && output.is_truncated == false
        @done = true
      elsif next_token.nil? || (next_token.responds_to?(:empty?) && next_token.empty?) || next_token == previous_token
        @done = true
      else
        @input.part_number_marker = next_token
      end
      output
    end
  end
end

class AWS::S3::ListBucketsRequest
  # Paginator-only setter for the `inputToken` field.
  def continuation_token=(value : ::String?)
    @continuation_token = value
  end
end

class AWS::S3::ListDirectoryBucketsRequest
  # Paginator-only setter for the `inputToken` field.
  def continuation_token=(value : ::String?)
    @continuation_token = value
  end
end

class AWS::S3::ListObjectAnnotationsRequest
  # Paginator-only setter for the `inputToken` field.
  def continuation_token=(value : ::String?)
    @continuation_token = value
  end
end

class AWS::S3::ListObjectsV2Request
  # Paginator-only setter for the `inputToken` field.
  def continuation_token=(value : ::String?)
    @continuation_token = value
  end
end

class AWS::S3::ListPartsRequest
  # Paginator-only setter for the `inputToken` field.
  def part_number_marker=(value : ::String?)
    @part_number_marker = value
  end
end
