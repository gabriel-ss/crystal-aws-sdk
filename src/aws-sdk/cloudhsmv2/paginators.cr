module AWS::CloudHSMV2::Paginators
  class DescribeBackups
    include ::Iterator(::AWS::CloudHSMV2::DescribeBackupsResponse)

    @input : ::AWS::CloudHSMV2::DescribeBackupsRequest

    def initialize(@client : ::AWS::CloudHSMV2::Client, input : ::AWS::CloudHSMV2::DescribeBackupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_backups(@input)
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

  class DescribeClusters
    include ::Iterator(::AWS::CloudHSMV2::DescribeClustersResponse)

    @input : ::AWS::CloudHSMV2::DescribeClustersRequest

    def initialize(@client : ::AWS::CloudHSMV2::Client, input : ::AWS::CloudHSMV2::DescribeClustersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_clusters(@input)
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

  class ListTags
    include ::Iterator(::AWS::CloudHSMV2::ListTagsResponse)

    @input : ::AWS::CloudHSMV2::ListTagsRequest

    def initialize(@client : ::AWS::CloudHSMV2::Client, input : ::AWS::CloudHSMV2::ListTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_tags(@input)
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

class AWS::CloudHSMV2::DescribeBackupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudHSMV2::DescribeClustersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudHSMV2::ListTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
