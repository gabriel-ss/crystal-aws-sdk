module AWS::CloudTrail::Paginators
  class GetQueryResults
    include ::Iterator(::AWS::CloudTrail::GetQueryResultsResponse)

    @input : ::AWS::CloudTrail::GetQueryResultsRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::GetQueryResultsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_query_results(@input)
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

  class ListChannels
    include ::Iterator(::AWS::CloudTrail::ListChannelsResponse)

    @input : ::AWS::CloudTrail::ListChannelsRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::ListChannelsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_channels(@input)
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

  class ListEventDataStores
    include ::Iterator(::AWS::CloudTrail::ListEventDataStoresResponse)

    @input : ::AWS::CloudTrail::ListEventDataStoresRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::ListEventDataStoresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_data_stores(@input)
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

  class ListImportFailures
    include ::Iterator(::AWS::CloudTrail::ListImportFailuresResponse)

    @input : ::AWS::CloudTrail::ListImportFailuresRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::ListImportFailuresRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_import_failures(@input)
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

  class ListImports
    include ::Iterator(::AWS::CloudTrail::ListImportsResponse)

    @input : ::AWS::CloudTrail::ListImportsRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::ListImportsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_imports(@input)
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

  class ListInsightsData
    include ::Iterator(::AWS::CloudTrail::ListInsightsDataResponse)

    @input : ::AWS::CloudTrail::ListInsightsDataRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::ListInsightsDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_insights_data(@input)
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

  class ListInsightsMetricData
    include ::Iterator(::AWS::CloudTrail::ListInsightsMetricDataResponse)

    @input : ::AWS::CloudTrail::ListInsightsMetricDataRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::ListInsightsMetricDataRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_insights_metric_data(@input)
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

  class ListPublicKeys
    include ::Iterator(::AWS::CloudTrail::ListPublicKeysResponse)

    @input : ::AWS::CloudTrail::ListPublicKeysRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::ListPublicKeysRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_public_keys(@input)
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

  class ListQueries
    include ::Iterator(::AWS::CloudTrail::ListQueriesResponse)

    @input : ::AWS::CloudTrail::ListQueriesRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::ListQueriesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_queries(@input)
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
    include ::Iterator(::AWS::CloudTrail::ListTagsResponse)

    @input : ::AWS::CloudTrail::ListTagsRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::ListTagsRequest)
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

  class ListTrails
    include ::Iterator(::AWS::CloudTrail::ListTrailsResponse)

    @input : ::AWS::CloudTrail::ListTrailsRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::ListTrailsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_trails(@input)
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

  class LookupEvents
    include ::Iterator(::AWS::CloudTrail::LookupEventsResponse)

    @input : ::AWS::CloudTrail::LookupEventsRequest

    def initialize(@client : ::AWS::CloudTrail::Client, input : ::AWS::CloudTrail::LookupEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.lookup_events(@input)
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

class AWS::CloudTrail::GetQueryResultsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::ListChannelsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::ListEventDataStoresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::ListImportFailuresRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::ListImportsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::ListInsightsDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::ListInsightsMetricDataRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::ListPublicKeysRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::ListQueriesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::ListTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::ListTrailsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CloudTrail::LookupEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
