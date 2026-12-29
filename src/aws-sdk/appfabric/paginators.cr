module AWS::AppFabric::Paginators
  class ListAppAuthorizations
    include ::Iterator(::AWS::AppFabric::ListAppAuthorizationsResponse)

    @input : ::AWS::AppFabric::ListAppAuthorizationsRequest

    def initialize(@client : ::AWS::AppFabric::Client, input : ::AWS::AppFabric::ListAppAuthorizationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_authorizations(@input)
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

  class ListAppBundles
    include ::Iterator(::AWS::AppFabric::ListAppBundlesResponse)

    @input : ::AWS::AppFabric::ListAppBundlesRequest

    def initialize(@client : ::AWS::AppFabric::Client, input : ::AWS::AppFabric::ListAppBundlesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_app_bundles(@input)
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

  class ListIngestionDestinations
    include ::Iterator(::AWS::AppFabric::ListIngestionDestinationsResponse)

    @input : ::AWS::AppFabric::ListIngestionDestinationsRequest

    def initialize(@client : ::AWS::AppFabric::Client, input : ::AWS::AppFabric::ListIngestionDestinationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ingestion_destinations(@input)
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

  class ListIngestions
    include ::Iterator(::AWS::AppFabric::ListIngestionsResponse)

    @input : ::AWS::AppFabric::ListIngestionsRequest

    def initialize(@client : ::AWS::AppFabric::Client, input : ::AWS::AppFabric::ListIngestionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ingestions(@input)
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

class AWS::AppFabric::ListAppAuthorizationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppFabric::ListAppBundlesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppFabric::ListIngestionDestinationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::AppFabric::ListIngestionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
