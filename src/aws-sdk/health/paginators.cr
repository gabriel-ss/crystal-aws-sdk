module AWS::Health::Paginators
  class DescribeAffectedAccountsForOrganization
    include ::Iterator(::AWS::Health::DescribeAffectedAccountsForOrganizationResponse)

    @input : ::AWS::Health::DescribeAffectedAccountsForOrganizationRequest

    def initialize(@client : ::AWS::Health::Client, input : ::AWS::Health::DescribeAffectedAccountsForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_affected_accounts_for_organization(@input)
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

  class DescribeAffectedEntities
    include ::Iterator(::AWS::Health::DescribeAffectedEntitiesResponse)

    @input : ::AWS::Health::DescribeAffectedEntitiesRequest

    def initialize(@client : ::AWS::Health::Client, input : ::AWS::Health::DescribeAffectedEntitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_affected_entities(@input)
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

  class DescribeAffectedEntitiesForOrganization
    include ::Iterator(::AWS::Health::DescribeAffectedEntitiesForOrganizationResponse)

    @input : ::AWS::Health::DescribeAffectedEntitiesForOrganizationRequest

    def initialize(@client : ::AWS::Health::Client, input : ::AWS::Health::DescribeAffectedEntitiesForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_affected_entities_for_organization(@input)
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

  class DescribeEventAggregates
    include ::Iterator(::AWS::Health::DescribeEventAggregatesResponse)

    @input : ::AWS::Health::DescribeEventAggregatesRequest

    def initialize(@client : ::AWS::Health::Client, input : ::AWS::Health::DescribeEventAggregatesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_event_aggregates(@input)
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

  class DescribeEvents
    include ::Iterator(::AWS::Health::DescribeEventsResponse)

    @input : ::AWS::Health::DescribeEventsRequest

    def initialize(@client : ::AWS::Health::Client, input : ::AWS::Health::DescribeEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_events(@input)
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

  class DescribeEventsForOrganization
    include ::Iterator(::AWS::Health::DescribeEventsForOrganizationResponse)

    @input : ::AWS::Health::DescribeEventsForOrganizationRequest

    def initialize(@client : ::AWS::Health::Client, input : ::AWS::Health::DescribeEventsForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_events_for_organization(@input)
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

  class DescribeEventTypes
    include ::Iterator(::AWS::Health::DescribeEventTypesResponse)

    @input : ::AWS::Health::DescribeEventTypesRequest

    def initialize(@client : ::AWS::Health::Client, input : ::AWS::Health::DescribeEventTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_event_types(@input)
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

  class DescribeServiceLifecycle
    include ::Iterator(::AWS::Health::DescribeServiceLifecycleResponse)

    @input : ::AWS::Health::DescribeServiceLifecycleRequest

    def initialize(@client : ::AWS::Health::Client, input : ::AWS::Health::DescribeServiceLifecycleRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_service_lifecycle(@input)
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

  class DescribeTags
    include ::Iterator(::AWS::Health::DescribeTagsResponse)

    @input : ::AWS::Health::DescribeTagsRequest

    def initialize(@client : ::AWS::Health::Client, input : ::AWS::Health::DescribeTagsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_tags(@input)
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

  class DescribeTagsForOrganization
    include ::Iterator(::AWS::Health::DescribeTagsForOrganizationResponse)

    @input : ::AWS::Health::DescribeTagsForOrganizationRequest

    def initialize(@client : ::AWS::Health::Client, input : ::AWS::Health::DescribeTagsForOrganizationRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.describe_tags_for_organization(@input)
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

class AWS::Health::DescribeAffectedAccountsForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Health::DescribeAffectedEntitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Health::DescribeAffectedEntitiesForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Health::DescribeEventAggregatesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Health::DescribeEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Health::DescribeEventsForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Health::DescribeEventTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Health::DescribeServiceLifecycleRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Health::DescribeTagsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Health::DescribeTagsForOrganizationRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
