module AWS::LambdaMicrovms::Paginators
  class ListManagedMicrovmImages
    include ::Iterator(::AWS::LambdaMicrovms::ListManagedMicrovmImagesResponse)

    @input : ::AWS::LambdaMicrovms::ListManagedMicrovmImagesRequest

    def initialize(@client : ::AWS::LambdaMicrovms::Client, input : ::AWS::LambdaMicrovms::ListManagedMicrovmImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_microvm_images(@input)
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

  class ListMicrovms
    include ::Iterator(::AWS::LambdaMicrovms::ListMicrovmsResponse)

    @input : ::AWS::LambdaMicrovms::ListMicrovmsRequest

    def initialize(@client : ::AWS::LambdaMicrovms::Client, input : ::AWS::LambdaMicrovms::ListMicrovmsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_microvms(@input)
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

  class ListMicrovmImages
    include ::Iterator(::AWS::LambdaMicrovms::ListMicrovmImagesResponse)

    @input : ::AWS::LambdaMicrovms::ListMicrovmImagesRequest

    def initialize(@client : ::AWS::LambdaMicrovms::Client, input : ::AWS::LambdaMicrovms::ListMicrovmImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_microvm_images(@input)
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

  class ListManagedMicrovmImageVersions
    include ::Iterator(::AWS::LambdaMicrovms::ListManagedMicrovmImageVersionsResponse)

    @input : ::AWS::LambdaMicrovms::ListManagedMicrovmImageVersionsRequest

    def initialize(@client : ::AWS::LambdaMicrovms::Client, input : ::AWS::LambdaMicrovms::ListManagedMicrovmImageVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_managed_microvm_image_versions(@input)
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

  class ListMicrovmImageBuilds
    include ::Iterator(::AWS::LambdaMicrovms::ListMicrovmImageBuildsResponse)

    @input : ::AWS::LambdaMicrovms::ListMicrovmImageBuildsRequest

    def initialize(@client : ::AWS::LambdaMicrovms::Client, input : ::AWS::LambdaMicrovms::ListMicrovmImageBuildsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_microvm_image_builds(@input)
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

  class ListMicrovmImageVersions
    include ::Iterator(::AWS::LambdaMicrovms::ListMicrovmImageVersionsResponse)

    @input : ::AWS::LambdaMicrovms::ListMicrovmImageVersionsRequest

    def initialize(@client : ::AWS::LambdaMicrovms::Client, input : ::AWS::LambdaMicrovms::ListMicrovmImageVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_microvm_image_versions(@input)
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

class AWS::LambdaMicrovms::ListManagedMicrovmImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LambdaMicrovms::ListMicrovmsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LambdaMicrovms::ListMicrovmImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LambdaMicrovms::ListManagedMicrovmImageVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LambdaMicrovms::ListMicrovmImageBuildsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::LambdaMicrovms::ListMicrovmImageVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
