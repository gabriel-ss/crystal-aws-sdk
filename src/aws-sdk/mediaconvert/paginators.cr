module AWS::MediaConvert::Paginators
  class DescribeEndpoints
    include ::Iterator(::AWS::MediaConvert::DescribeEndpointsResponse)

    @input : ::AWS::MediaConvert::DescribeEndpointsRequest

    def initialize(@client : ::AWS::MediaConvert::Client, input : ::AWS::MediaConvert::DescribeEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_endpoints(@input)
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
    include ::Iterator(::AWS::MediaConvert::ListJobsResponse)

    @input : ::AWS::MediaConvert::ListJobsRequest

    def initialize(@client : ::AWS::MediaConvert::Client, input : ::AWS::MediaConvert::ListJobsRequest)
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

  class ListJobTemplates
    include ::Iterator(::AWS::MediaConvert::ListJobTemplatesResponse)

    @input : ::AWS::MediaConvert::ListJobTemplatesRequest

    def initialize(@client : ::AWS::MediaConvert::Client, input : ::AWS::MediaConvert::ListJobTemplatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_job_templates(@input)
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

  class ListPresets
    include ::Iterator(::AWS::MediaConvert::ListPresetsResponse)

    @input : ::AWS::MediaConvert::ListPresetsRequest

    def initialize(@client : ::AWS::MediaConvert::Client, input : ::AWS::MediaConvert::ListPresetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_presets(@input)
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

  class ListQueues
    include ::Iterator(::AWS::MediaConvert::ListQueuesResponse)

    @input : ::AWS::MediaConvert::ListQueuesRequest

    def initialize(@client : ::AWS::MediaConvert::Client, input : ::AWS::MediaConvert::ListQueuesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queues(@input)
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

  class ListVersions
    include ::Iterator(::AWS::MediaConvert::ListVersionsResponse)

    @input : ::AWS::MediaConvert::ListVersionsRequest

    def initialize(@client : ::AWS::MediaConvert::Client, input : ::AWS::MediaConvert::ListVersionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_versions(@input)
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

  class SearchJobs
    include ::Iterator(::AWS::MediaConvert::SearchJobsResponse)

    @input : ::AWS::MediaConvert::SearchJobsRequest

    def initialize(@client : ::AWS::MediaConvert::Client, input : ::AWS::MediaConvert::SearchJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.search_jobs(@input)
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

class AWS::MediaConvert::DescribeEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConvert::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConvert::ListJobTemplatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConvert::ListPresetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConvert::ListQueuesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConvert::ListVersionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::MediaConvert::SearchJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
