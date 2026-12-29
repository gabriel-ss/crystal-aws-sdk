module AWS::OpenSearchServerless::Paginators
  class ListAccessPolicies
    include ::Iterator(::AWS::OpenSearchServerless::ListAccessPoliciesResponse)

    @input : ::AWS::OpenSearchServerless::ListAccessPoliciesRequest

    def initialize(@client : ::AWS::OpenSearchServerless::Client, input : ::AWS::OpenSearchServerless::ListAccessPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_policies(@input)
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

  class ListCollections
    include ::Iterator(::AWS::OpenSearchServerless::ListCollectionsResponse)

    @input : ::AWS::OpenSearchServerless::ListCollectionsRequest

    def initialize(@client : ::AWS::OpenSearchServerless::Client, input : ::AWS::OpenSearchServerless::ListCollectionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collections(@input)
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

  class ListCollectionGroups
    include ::Iterator(::AWS::OpenSearchServerless::ListCollectionGroupsResponse)

    @input : ::AWS::OpenSearchServerless::ListCollectionGroupsRequest

    def initialize(@client : ::AWS::OpenSearchServerless::Client, input : ::AWS::OpenSearchServerless::ListCollectionGroupsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_collection_groups(@input)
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

  class ListIngestionJobs
    include ::Iterator(::AWS::OpenSearchServerless::ListIngestionJobsResponse)

    @input : ::AWS::OpenSearchServerless::ListIngestionJobsRequest

    def initialize(@client : ::AWS::OpenSearchServerless::Client, input : ::AWS::OpenSearchServerless::ListIngestionJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ingestion_jobs(@input)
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

  class ListIngestionStreams
    include ::Iterator(::AWS::OpenSearchServerless::ListIngestionStreamsResponse)

    @input : ::AWS::OpenSearchServerless::ListIngestionStreamsRequest

    def initialize(@client : ::AWS::OpenSearchServerless::Client, input : ::AWS::OpenSearchServerless::ListIngestionStreamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_ingestion_streams(@input)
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

  class ListLifecyclePolicies
    include ::Iterator(::AWS::OpenSearchServerless::ListLifecyclePoliciesResponse)

    @input : ::AWS::OpenSearchServerless::ListLifecyclePoliciesRequest

    def initialize(@client : ::AWS::OpenSearchServerless::Client, input : ::AWS::OpenSearchServerless::ListLifecyclePoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_lifecycle_policies(@input)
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

  class ListSecurityConfigs
    include ::Iterator(::AWS::OpenSearchServerless::ListSecurityConfigsResponse)

    @input : ::AWS::OpenSearchServerless::ListSecurityConfigsRequest

    def initialize(@client : ::AWS::OpenSearchServerless::Client, input : ::AWS::OpenSearchServerless::ListSecurityConfigsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_configs(@input)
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

  class ListSecurityPolicies
    include ::Iterator(::AWS::OpenSearchServerless::ListSecurityPoliciesResponse)

    @input : ::AWS::OpenSearchServerless::ListSecurityPoliciesRequest

    def initialize(@client : ::AWS::OpenSearchServerless::Client, input : ::AWS::OpenSearchServerless::ListSecurityPoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_security_policies(@input)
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

  class ListVpcEndpoints
    include ::Iterator(::AWS::OpenSearchServerless::ListVpcEndpointsResponse)

    @input : ::AWS::OpenSearchServerless::ListVpcEndpointsRequest

    def initialize(@client : ::AWS::OpenSearchServerless::Client, input : ::AWS::OpenSearchServerless::ListVpcEndpointsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_vpc_endpoints(@input)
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

class AWS::OpenSearchServerless::ListAccessPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchServerless::ListCollectionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchServerless::ListCollectionGroupsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchServerless::ListIngestionJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchServerless::ListIngestionStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchServerless::ListLifecyclePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchServerless::ListSecurityConfigsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchServerless::ListSecurityPoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::OpenSearchServerless::ListVpcEndpointsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
