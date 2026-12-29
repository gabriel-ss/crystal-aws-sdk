module AWS::Kendra::Paginators
  class GetSnapshots
    include ::Iterator(::AWS::Kendra::GetSnapshotsResponse)

    @input : ::AWS::Kendra::GetSnapshotsRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::GetSnapshotsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.get_snapshots(@input)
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

  class ListAccessControlConfigurations
    include ::Iterator(::AWS::Kendra::ListAccessControlConfigurationsResponse)

    @input : ::AWS::Kendra::ListAccessControlConfigurationsRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListAccessControlConfigurationsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_access_control_configurations(@input)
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

  class ListDataSources
    include ::Iterator(::AWS::Kendra::ListDataSourcesResponse)

    @input : ::AWS::Kendra::ListDataSourcesRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListDataSourcesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_sources(@input)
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

  class ListDataSourceSyncJobs
    include ::Iterator(::AWS::Kendra::ListDataSourceSyncJobsResponse)

    @input : ::AWS::Kendra::ListDataSourceSyncJobsRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListDataSourceSyncJobsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_data_source_sync_jobs(@input)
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

  class ListEntityPersonas
    include ::Iterator(::AWS::Kendra::ListEntityPersonasResponse)

    @input : ::AWS::Kendra::ListEntityPersonasRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListEntityPersonasRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_entity_personas(@input)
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

  class ListExperienceEntities
    include ::Iterator(::AWS::Kendra::ListExperienceEntitiesResponse)

    @input : ::AWS::Kendra::ListExperienceEntitiesRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListExperienceEntitiesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experience_entities(@input)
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

  class ListExperiences
    include ::Iterator(::AWS::Kendra::ListExperiencesResponse)

    @input : ::AWS::Kendra::ListExperiencesRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListExperiencesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_experiences(@input)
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

  class ListFaqs
    include ::Iterator(::AWS::Kendra::ListFaqsResponse)

    @input : ::AWS::Kendra::ListFaqsRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListFaqsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_faqs(@input)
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

  class ListGroupsOlderThanOrderingId
    include ::Iterator(::AWS::Kendra::ListGroupsOlderThanOrderingIdResponse)

    @input : ::AWS::Kendra::ListGroupsOlderThanOrderingIdRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListGroupsOlderThanOrderingIdRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_groups_older_than_ordering_id(@input)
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

  class ListIndices
    include ::Iterator(::AWS::Kendra::ListIndicesResponse)

    @input : ::AWS::Kendra::ListIndicesRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListIndicesRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_indices(@input)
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

  class ListQuerySuggestionsBlockLists
    include ::Iterator(::AWS::Kendra::ListQuerySuggestionsBlockListsResponse)

    @input : ::AWS::Kendra::ListQuerySuggestionsBlockListsRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListQuerySuggestionsBlockListsRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_query_suggestions_block_lists(@input)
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

  class ListThesauri
    include ::Iterator(::AWS::Kendra::ListThesauriResponse)

    @input : ::AWS::Kendra::ListThesauriRequest

    def initialize(@client : ::AWS::Kendra::Client, input : ::AWS::Kendra::ListThesauriRequest)
      @input = input.dup
      @done = false
    end

    def next
      return stop if @done
      previous_token = @input.next_token
      output = @client.list_thesauri(@input)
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

class AWS::Kendra::GetSnapshotsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListAccessControlConfigurationsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListDataSourcesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListDataSourceSyncJobsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListEntityPersonasRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListExperienceEntitiesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListExperiencesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListFaqsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListGroupsOlderThanOrderingIdRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListIndicesRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListQuerySuggestionsBlockListsRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end

class AWS::Kendra::ListThesauriRequest
  # Paginator-only setter for the `inputToken` field.
  def next_token=(value : ::String?)
    @next_token = value
  end
end
