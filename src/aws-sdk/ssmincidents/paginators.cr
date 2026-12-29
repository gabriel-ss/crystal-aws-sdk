module AWS::SSMIncidents::Paginators
  class GetResourcePolicies
    include ::Iterator(::AWS::SSMIncidents::GetResourcePoliciesResponse)

    @input : ::AWS::SSMIncidents::GetResourcePoliciesRequest

    def initialize(@client : ::AWS::SSMIncidents::Client, input : ::AWS::SSMIncidents::GetResourcePoliciesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_resource_policies(@input)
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

  class ListIncidentFindings
    include ::Iterator(::AWS::SSMIncidents::ListIncidentFindingsResponse)

    @input : ::AWS::SSMIncidents::ListIncidentFindingsRequest

    def initialize(@client : ::AWS::SSMIncidents::Client, input : ::AWS::SSMIncidents::ListIncidentFindingsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_incident_findings(@input)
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

  class ListIncidentRecords
    include ::Iterator(::AWS::SSMIncidents::ListIncidentRecordsResponse)

    @input : ::AWS::SSMIncidents::ListIncidentRecordsRequest

    def initialize(@client : ::AWS::SSMIncidents::Client, input : ::AWS::SSMIncidents::ListIncidentRecordsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_incident_records(@input)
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

  class ListRelatedItems
    include ::Iterator(::AWS::SSMIncidents::ListRelatedItemsResponse)

    @input : ::AWS::SSMIncidents::ListRelatedItemsRequest

    def initialize(@client : ::AWS::SSMIncidents::Client, input : ::AWS::SSMIncidents::ListRelatedItemsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_related_items(@input)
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

  class ListReplicationSets
    include ::Iterator(::AWS::SSMIncidents::ListReplicationSetsResponse)

    @input : ::AWS::SSMIncidents::ListReplicationSetsRequest

    def initialize(@client : ::AWS::SSMIncidents::Client, input : ::AWS::SSMIncidents::ListReplicationSetsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_replication_sets(@input)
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

  class ListResponsePlans
    include ::Iterator(::AWS::SSMIncidents::ListResponsePlansResponse)

    @input : ::AWS::SSMIncidents::ListResponsePlansRequest

    def initialize(@client : ::AWS::SSMIncidents::Client, input : ::AWS::SSMIncidents::ListResponsePlansRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_response_plans(@input)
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

  class ListTimelineEvents
    include ::Iterator(::AWS::SSMIncidents::ListTimelineEventsResponse)

    @input : ::AWS::SSMIncidents::ListTimelineEventsRequest

    def initialize(@client : ::AWS::SSMIncidents::Client, input : ::AWS::SSMIncidents::ListTimelineEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_timeline_events(@input)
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

class AWS::SSMIncidents::GetResourcePoliciesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMIncidents::ListIncidentFindingsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMIncidents::ListIncidentRecordsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMIncidents::ListRelatedItemsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMIncidents::ListReplicationSetsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMIncidents::ListResponsePlansRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::SSMIncidents::ListTimelineEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
