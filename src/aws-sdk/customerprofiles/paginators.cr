module AWS::CustomerProfiles::Paginators
  class GetSimilarProfiles
    include ::Iterator(::AWS::CustomerProfiles::GetSimilarProfilesResponse)

    @input : ::AWS::CustomerProfiles::GetSimilarProfilesRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::GetSimilarProfilesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_similar_profiles(@input)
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

  class ListDomainLayouts
    include ::Iterator(::AWS::CustomerProfiles::ListDomainLayoutsResponse)

    @input : ::AWS::CustomerProfiles::ListDomainLayoutsRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListDomainLayoutsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_layouts(@input)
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

  class ListDomainObjectTypes
    include ::Iterator(::AWS::CustomerProfiles::ListDomainObjectTypesResponse)

    @input : ::AWS::CustomerProfiles::ListDomainObjectTypesRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListDomainObjectTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_object_types(@input)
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

  class ListDomainReplicaDefinitions
    include ::Iterator(::AWS::CustomerProfiles::ListDomainReplicaDefinitionsResponse)

    @input : ::AWS::CustomerProfiles::ListDomainReplicaDefinitionsRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListDomainReplicaDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_domain_replica_definitions(@input)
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

  class ListEventStreams
    include ::Iterator(::AWS::CustomerProfiles::ListEventStreamsResponse)

    @input : ::AWS::CustomerProfiles::ListEventStreamsRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListEventStreamsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_streams(@input)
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

  class ListEventTriggers
    include ::Iterator(::AWS::CustomerProfiles::ListEventTriggersResponse)

    @input : ::AWS::CustomerProfiles::ListEventTriggersRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListEventTriggersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_event_triggers(@input)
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

  class ListIntentTypes
    include ::Iterator(::AWS::CustomerProfiles::ListIntentTypesResponse)

    @input : ::AWS::CustomerProfiles::ListIntentTypesRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListIntentTypesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_intent_types(@input)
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

  class ListObjectTypeAttributes
    include ::Iterator(::AWS::CustomerProfiles::ListObjectTypeAttributesResponse)

    @input : ::AWS::CustomerProfiles::ListObjectTypeAttributesRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListObjectTypeAttributesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_object_type_attributes(@input)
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

  class ListRecommenderFilters
    include ::Iterator(::AWS::CustomerProfiles::ListRecommenderFiltersResponse)

    @input : ::AWS::CustomerProfiles::ListRecommenderFiltersRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListRecommenderFiltersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommender_filters(@input)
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

  class ListRecommenderRecipes
    include ::Iterator(::AWS::CustomerProfiles::ListRecommenderRecipesResponse)

    @input : ::AWS::CustomerProfiles::ListRecommenderRecipesRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListRecommenderRecipesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommender_recipes(@input)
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

  class ListRecommenders
    include ::Iterator(::AWS::CustomerProfiles::ListRecommendersResponse)

    @input : ::AWS::CustomerProfiles::ListRecommendersRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListRecommendersRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommenders(@input)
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

  class ListRecommenderSchemas
    include ::Iterator(::AWS::CustomerProfiles::ListRecommenderSchemasResponse)

    @input : ::AWS::CustomerProfiles::ListRecommenderSchemasRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListRecommenderSchemasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_recommender_schemas(@input)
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

  class ListRuleBasedMatches
    include ::Iterator(::AWS::CustomerProfiles::ListRuleBasedMatchesResponse)

    @input : ::AWS::CustomerProfiles::ListRuleBasedMatchesRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListRuleBasedMatchesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_rule_based_matches(@input)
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

  class ListSegmentDefinitions
    include ::Iterator(::AWS::CustomerProfiles::ListSegmentDefinitionsResponse)

    @input : ::AWS::CustomerProfiles::ListSegmentDefinitionsRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListSegmentDefinitionsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_segment_definitions(@input)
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

  class ListSegmentSubscriptionEvents
    include ::Iterator(::AWS::CustomerProfiles::ListSegmentSubscriptionEventsResponse)

    @input : ::AWS::CustomerProfiles::ListSegmentSubscriptionEventsRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListSegmentSubscriptionEventsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_segment_subscription_events(@input)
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

  class ListUploadJobs
    include ::Iterator(::AWS::CustomerProfiles::ListUploadJobsResponse)

    @input : ::AWS::CustomerProfiles::ListUploadJobsRequest

    def initialize(@client : ::AWS::CustomerProfiles::Client, input : ::AWS::CustomerProfiles::ListUploadJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_upload_jobs(@input)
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

class AWS::CustomerProfiles::GetSimilarProfilesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListDomainLayoutsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListDomainObjectTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListDomainReplicaDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListEventStreamsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListEventTriggersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListIntentTypesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListObjectTypeAttributesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListRecommenderFiltersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListRecommenderRecipesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListRecommendersRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListRecommenderSchemasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListRuleBasedMatchesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListSegmentDefinitionsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListSegmentSubscriptionEventsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::CustomerProfiles::ListUploadJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
