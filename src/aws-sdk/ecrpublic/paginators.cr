module AWS::ECRPublic::Paginators
  class DescribeEntitledImages
    include ::Iterator(::AWS::ECRPublic::DescribeEntitledImagesResponse)

    @input : ::AWS::ECRPublic::DescribeEntitledImagesRequest

    def initialize(@client : ::AWS::ECRPublic::Client, input : ::AWS::ECRPublic::DescribeEntitledImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_entitled_images(@input)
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

  class DescribeEntitledImageTags
    include ::Iterator(::AWS::ECRPublic::DescribeEntitledImageTagsResponse)

    @input : ::AWS::ECRPublic::DescribeEntitledImageTagsRequest

    def initialize(@client : ::AWS::ECRPublic::Client, input : ::AWS::ECRPublic::DescribeEntitledImageTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_entitled_image_tags(@input)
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

  class DescribeEntitledRepositories
    include ::Iterator(::AWS::ECRPublic::DescribeEntitledRepositoriesResponse)

    @input : ::AWS::ECRPublic::DescribeEntitledRepositoriesRequest

    def initialize(@client : ::AWS::ECRPublic::Client, input : ::AWS::ECRPublic::DescribeEntitledRepositoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_entitled_repositories(@input)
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
    include ::Iterator(::AWS::ECRPublic::DescribeImagesResponse)

    @input : ::AWS::ECRPublic::DescribeImagesRequest

    def initialize(@client : ::AWS::ECRPublic::Client, input : ::AWS::ECRPublic::DescribeImagesRequest)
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

  class DescribeImageScanFindings
    include ::Iterator(::AWS::ECRPublic::DescribeImageScanFindingsResponse)

    @input : ::AWS::ECRPublic::DescribeImageScanFindingsRequest

    def initialize(@client : ::AWS::ECRPublic::Client, input : ::AWS::ECRPublic::DescribeImageScanFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_image_scan_findings(@input)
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

  class DescribeImageTags
    include ::Iterator(::AWS::ECRPublic::DescribeImageTagsResponse)

    @input : ::AWS::ECRPublic::DescribeImageTagsRequest

    def initialize(@client : ::AWS::ECRPublic::Client, input : ::AWS::ECRPublic::DescribeImageTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_image_tags(@input)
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

  class DescribePremiumRepositories
    include ::Iterator(::AWS::ECRPublic::DescribePremiumRepositoriesResponse)

    @input : ::AWS::ECRPublic::DescribePremiumRepositoriesRequest

    def initialize(@client : ::AWS::ECRPublic::Client, input : ::AWS::ECRPublic::DescribePremiumRepositoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_premium_repositories(@input)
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

  class DescribeRegistries
    include ::Iterator(::AWS::ECRPublic::DescribeRegistriesResponse)

    @input : ::AWS::ECRPublic::DescribeRegistriesRequest

    def initialize(@client : ::AWS::ECRPublic::Client, input : ::AWS::ECRPublic::DescribeRegistriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_registries(@input)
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

  class DescribeRepositories
    include ::Iterator(::AWS::ECRPublic::DescribeRepositoriesResponse)

    @input : ::AWS::ECRPublic::DescribeRepositoriesRequest

    def initialize(@client : ::AWS::ECRPublic::Client, input : ::AWS::ECRPublic::DescribeRepositoriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_repositories(@input)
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

  class ListPublisherReports
    include ::Iterator(::AWS::ECRPublic::ListPublisherReportsResponse)

    @input : ::AWS::ECRPublic::ListPublisherReportsRequest

    def initialize(@client : ::AWS::ECRPublic::Client, input : ::AWS::ECRPublic::ListPublisherReportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_publisher_reports(@input)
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

class AWS::ECRPublic::DescribeEntitledImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECRPublic::DescribeEntitledImageTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECRPublic::DescribeEntitledRepositoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECRPublic::DescribeImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECRPublic::DescribeImageScanFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECRPublic::DescribeImageTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECRPublic::DescribePremiumRepositoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECRPublic::DescribeRegistriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECRPublic::DescribeRepositoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECRPublic::ListPublisherReportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
