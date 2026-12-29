module AWS::ECR::Paginators
  class DescribeImages
    include ::Iterator(::AWS::ECR::DescribeImagesResponse)

    @input : ::AWS::ECR::DescribeImagesRequest

    def initialize(@client : ::AWS::ECR::Client, input : ::AWS::ECR::DescribeImagesRequest)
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
    include ::Iterator(::AWS::ECR::DescribeImageScanFindingsResponse)

    @input : ::AWS::ECR::DescribeImageScanFindingsRequest

    def initialize(@client : ::AWS::ECR::Client, input : ::AWS::ECR::DescribeImageScanFindingsRequest)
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

  class DescribePullThroughCacheRules
    include ::Iterator(::AWS::ECR::DescribePullThroughCacheRulesResponse)

    @input : ::AWS::ECR::DescribePullThroughCacheRulesRequest

    def initialize(@client : ::AWS::ECR::Client, input : ::AWS::ECR::DescribePullThroughCacheRulesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_pull_through_cache_rules(@input)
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

  class DescribeReplicationBackfillResults
    include ::Iterator(::AWS::ECR::DescribeReplicationBackfillResultsResponse)

    @input : ::AWS::ECR::DescribeReplicationBackfillResultsRequest

    def initialize(@client : ::AWS::ECR::Client, input : ::AWS::ECR::DescribeReplicationBackfillResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_replication_backfill_results(@input)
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
    include ::Iterator(::AWS::ECR::DescribeRepositoriesResponse)

    @input : ::AWS::ECR::DescribeRepositoriesRequest

    def initialize(@client : ::AWS::ECR::Client, input : ::AWS::ECR::DescribeRepositoriesRequest)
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

  class DescribeRepositoryCreationTemplates
    include ::Iterator(::AWS::ECR::DescribeRepositoryCreationTemplatesResponse)

    @input : ::AWS::ECR::DescribeRepositoryCreationTemplatesRequest

    def initialize(@client : ::AWS::ECR::Client, input : ::AWS::ECR::DescribeRepositoryCreationTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_repository_creation_templates(@input)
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

  class GetLifecyclePolicyPreview
    include ::Iterator(::AWS::ECR::GetLifecyclePolicyPreviewResponse)

    @input : ::AWS::ECR::GetLifecyclePolicyPreviewRequest

    def initialize(@client : ::AWS::ECR::Client, input : ::AWS::ECR::GetLifecyclePolicyPreviewRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_lifecycle_policy_preview(@input)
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

  class ListImages
    include ::Iterator(::AWS::ECR::ListImagesResponse)

    @input : ::AWS::ECR::ListImagesRequest

    def initialize(@client : ::AWS::ECR::Client, input : ::AWS::ECR::ListImagesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_images(@input)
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

  class ListReplicationBackfills
    include ::Iterator(::AWS::ECR::ListReplicationBackfillsResponse)

    @input : ::AWS::ECR::ListReplicationBackfillsRequest

    def initialize(@client : ::AWS::ECR::Client, input : ::AWS::ECR::ListReplicationBackfillsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_replication_backfills(@input)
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

class AWS::ECR::DescribeImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECR::DescribeImageScanFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECR::DescribePullThroughCacheRulesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECR::DescribeReplicationBackfillResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECR::DescribeRepositoriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECR::DescribeRepositoryCreationTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECR::GetLifecyclePolicyPreviewRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECR::ListImagesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::ECR::ListReplicationBackfillsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
