module AWS::DataExchange::Paginators
  class ListDataGrants
    include ::Iterator(::AWS::DataExchange::ListDataGrantsResponse)

    @input : ::AWS::DataExchange::ListDataGrantsRequest

    def initialize(@client : ::AWS::DataExchange::Client, input : ::AWS::DataExchange::ListDataGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_grants(@input)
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

  class ListDataSetRevisions
    include ::Iterator(::AWS::DataExchange::ListDataSetRevisionsResponse)

    @input : ::AWS::DataExchange::ListDataSetRevisionsRequest

    def initialize(@client : ::AWS::DataExchange::Client, input : ::AWS::DataExchange::ListDataSetRevisionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_set_revisions(@input)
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

  class ListDataSets
    include ::Iterator(::AWS::DataExchange::ListDataSetsResponse)

    @input : ::AWS::DataExchange::ListDataSetsRequest

    def initialize(@client : ::AWS::DataExchange::Client, input : ::AWS::DataExchange::ListDataSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_sets(@input)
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

  class ListEventActions
    include ::Iterator(::AWS::DataExchange::ListEventActionsResponse)

    @input : ::AWS::DataExchange::ListEventActionsRequest

    def initialize(@client : ::AWS::DataExchange::Client, input : ::AWS::DataExchange::ListEventActionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_actions(@input)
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
    include ::Iterator(::AWS::DataExchange::ListJobsResponse)

    @input : ::AWS::DataExchange::ListJobsRequest

    def initialize(@client : ::AWS::DataExchange::Client, input : ::AWS::DataExchange::ListJobsRequest)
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

  class ListReceivedDataGrants
    include ::Iterator(::AWS::DataExchange::ListReceivedDataGrantsResponse)

    @input : ::AWS::DataExchange::ListReceivedDataGrantsRequest

    def initialize(@client : ::AWS::DataExchange::Client, input : ::AWS::DataExchange::ListReceivedDataGrantsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_received_data_grants(@input)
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

  class ListRevisionAssets
    include ::Iterator(::AWS::DataExchange::ListRevisionAssetsResponse)

    @input : ::AWS::DataExchange::ListRevisionAssetsRequest

    def initialize(@client : ::AWS::DataExchange::Client, input : ::AWS::DataExchange::ListRevisionAssetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_revision_assets(@input)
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

class AWS::DataExchange::ListDataGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataExchange::ListDataSetRevisionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataExchange::ListDataSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataExchange::ListEventActionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataExchange::ListJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataExchange::ListReceivedDataGrantsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::DataExchange::ListRevisionAssetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
