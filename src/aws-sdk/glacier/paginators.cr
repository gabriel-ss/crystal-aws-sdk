module AWS::Glacier::Paginators
  class ListJobs
    include ::Iterator(::AWS::Glacier::ListJobsResponse)

    @input : ::AWS::Glacier::ListJobsRequest

    def initialize(@client : ::AWS::Glacier::Client, input : ::AWS::Glacier::ListJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_jobs(@input)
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

  class ListMultipartUploads
    include ::Iterator(::AWS::Glacier::ListMultipartUploadsResponse)

    @input : ::AWS::Glacier::ListMultipartUploadsRequest

    def initialize(@client : ::AWS::Glacier::Client, input : ::AWS::Glacier::ListMultipartUploadsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_multipart_uploads(@input)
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

  class ListParts
    include ::Iterator(::AWS::Glacier::ListPartsResponse)

    @input : ::AWS::Glacier::ListPartsRequest

    def initialize(@client : ::AWS::Glacier::Client, input : ::AWS::Glacier::ListPartsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_parts(@input)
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

  class ListVaults
    include ::Iterator(::AWS::Glacier::ListVaultsResponse)

    @input : ::AWS::Glacier::ListVaultsRequest

    def initialize(@client : ::AWS::Glacier::Client, input : ::AWS::Glacier::ListVaultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.marker
      output = @client.list_vaults(@input)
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

class AWS::Glacier::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Glacier::ListMultipartUploadsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Glacier::ListPartsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end

class AWS::Glacier::ListVaultsRequest
  # Paginator-only setter for the `inputToken` field.
  def marker=(value : ::String?)
    @marker = value
  end
end
